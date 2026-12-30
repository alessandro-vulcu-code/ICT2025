from __future__ import annotations
import json
from pathlib import Path
import pandas as pd
from beacon import config

CONFIG_COLUMNS = ["processor", "ram_gb", "monitor_width", "monitor_height", "keyboards", "mice"]

def _device_names(io_devices: dict, kind:str) -> str:
    devices = io_devices.get(kind, []) # list of {"Name": ..., "Status": ...}; missing -> empty list
    return " | ".join(sorted(d.get("Name", "") for d in devices))

def _ram_gb(text: str | None) -> float | None:
    if text is None:
        return None
    try:
        return float(str(text).split()[0])
    except ValueError:
        return None
    
def load_hardware(root: Path = config.HARDWARE_DIR) -> pd.DataFrame:
    paths = sorted(Path(root).glob("participant_*/session_*/hardware_info_*.json"))
    if not paths:
        raise FileNotFoundError(f"no hardware JSON found under {root}")
    rows = []
    for path in paths:
        info = json.loads(path.read_text())
        monitors = info.get("Monitors") or []
        main_monitor = monitors[0] if monitors else {}
        io_devices = info.get("Target_I/O_Devices", {})
        rows.append(
            {
                "participant": info["participant_id"],
                "session": info["session_id"],
                "os": f'{info.get("OS", "")} {info.get("OS_Release", "")}'.strip(),  # e.g. "Windows 11"
                "os_version": info.get("OS_Version"),
                "processor": info.get("Processor"),
                "ram_gb": _ram_gb(info.get("RAM")),
                "n_monitors": len(monitors),
                "monitor_width": main_monitor.get("Width"),
                "monitor_height": main_monitor.get("Height"),
                "keyboards": _device_names(io_devices, "Keyboard"),
                "mice": _device_names(io_devices, "Mouse"),
            }
        )
    df = pd.DataFrame(rows)
    df["config_id"] = df.groupby(CONFIG_COLUMNS, sort=True, dropna=False).ngroup()
    return df

def config_table(hw: pd.DataFrame) -> pd.DataFrame:
    g = hw.groupby("config_id")
    table = pd.DataFrame(
        {
            "n_sessions": g.size(),  # rows (sessions) in the group
            "n_participants": g["participant"].nunique(),  # distinct people in the group
            "participants": g["participant"].agg(lambda s: ",".join(sorted(set(s)))),  # who they are
            "processor": g["processor"].first(),  # all rows of a group share these values
            "ram_gb": g["ram_gb"].first(),
            "monitor": g["monitor_width"].first().astype(str) + "x" + g["monitor_height"].first().astype(str),
        }
    )
    return table.sort_values("n_sessions", ascending=False)

def participant_hardware(hw: pd.DataFrame) -> pd.DataFrame:
    people_per_config = hw.groupby("config_id")["participant"].nunique()  # config -> number of people
    hw = hw.assign(config_shared=hw["config_id"].map(people_per_config) > 1)  # True if someone else used it too
    g = hw.groupby("participant")
    return pd.DataFrame(
        {
            "n_sessions": g.size(),
            "n_configs": g["config_id"].nunique(),
            "exclusive_hardware": ~g["config_shared"].any(),  # no shared config at all
        }
    )
    
def attach_hardware(keyboard: pd.DataFrame, hw: pd.DataFrame) -> pd.DataFrame:
    out = keyboard.merge(hw, on=["participant", "session"], how="left", validate="many_to_one")
    is_part = out["segment"].str.contains("_part", regex=False)  # True for later recordings
    hw_cols = [c for c in hw.columns if c not in ("participant", "session")]  # hardware columns only
    out.loc[is_part, hw_cols] = pd.NA  # unknown hardware for those segments
    return out

def main(out_dir: Path = config.RESULTS_DIR) -> None:
    """Build the tables, save them as CSV and print a short summary."""
    hw = load_hardware()
    configs = config_table(hw)
    people = participant_hardware(hw)

    out_dir.mkdir(parents=True, exist_ok=True)  # create results/ if it does not exist
    hw.to_csv(out_dir / "hardware_sessions.csv", index=False)
    configs.to_csv(out_dir / "hardware_configs.csv")

    print(f"sessions: {len(hw)}   distinct configurations: {hw['config_id'].nunique()}")
    print(configs.head(5).to_string())  # the most used configurations
    print(f"\nparticipants with exclusive hardware: {int(people['exclusive_hardware'].sum())} / {len(people)}")
    print(people[people["exclusive_hardware"]].to_string())
    
if __name__ == "__main__": 
    main()