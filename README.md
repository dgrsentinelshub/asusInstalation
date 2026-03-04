# ASUS TUF FX506LH - Freeze Recovery Toolkit

Local toolkit to stabilize ASUS TUF F15 FX506LH systems with random freezes, `dxgkrnl` crashes, fan spikes, and hybrid GPU instability.

## Scope

- Model focus: ASUS TUF FX506LH (Intel iGPU + NVIDIA GTX 1650 hybrid graphics)
- OS focus: Windows 11 x64
- Goal: reproducible recovery workflow + diagnostics

## Repository layout

- `scripts/00_check_status.ps1` - quick health and config audit
- `scripts/01_set_stable_power.cmd` - conservative power profile
- `scripts/02_disable_hypervisor_vbs.cmd` - disable Hyper-V/VBS/HVCI
- `scripts/03_enable_hypervisor_vbs.cmd` - revert Hyper-V/VBS/HVCI
- `scripts/04_enable_vanguard_autostart.cmd` - ensure Riot Vanguard auto-starts
- `scripts/05_install_intel_igpu.cmd` - force Intel UHD installation from local package
- `scripts/06_verify_gpu_stack.ps1` - verify active GPU stack and key events
- `scripts/07_collect_freeze_bundle.ps1` - export freeze-focused diagnostics

## Prerequisites

Run all scripts as **Administrator**.

Expected local driver files:

- Intel iGPU package extracted to: `C:\Drivers\Intel2115\Graphics\`
- NVIDIA notebook package downloaded to: `C:\Drivers\NVIDIA\595.71-notebook-win10-win11-64bit-international-dch-whql.exe`

## Recommended workflow

1. Run `scripts/00_check_status.ps1`.
2. Apply baseline stability:
   - `scripts/01_set_stable_power.cmd`
   - `scripts/02_disable_hypervisor_vbs.cmd`
3. Run DDU manually (safe mode preferred):
   - Clean NVIDIA, reboot
   - Clean Intel, reboot
4. Install Intel first:
   - `scripts/05_install_intel_igpu.cmd`
   - reboot
5. Install NVIDIA notebook driver with clean install option from NVIDIA installer.
6. Ensure anti-cheat startup if needed:
   - `scripts/04_enable_vanguard_autostart.cmd`
7. Validate with:
   - `scripts/06_verify_gpu_stack.ps1`

## Hardware IDs expected (FX506LH)

- NVIDIA GTX 1650: `PCI\VEN_10DE&DEV_1F99&SUBSYS_177F1043`
- Intel UHD Graphics: `PCI\VEN_8086&DEV_9BC4&SUBSYS_177F1043`

## Notes

- DDU is intentionally manual; full automation is unreliable because safe mode + UI interaction can break remote sessions.
- `00_check_status.ps1` and `06_verify_gpu_stack.ps1` are safe to run repeatedly.
- `07_collect_freeze_bundle.ps1` writes artifacts under `C:\Windows\Temp\asus-freeze-bundle`.

## Git

Initialize and commit:

```bash
git init
git add .
git commit -m "Add ASUS FX506LH freeze recovery toolkit"
```

Push (after setting remote):

```bash
git remote add origin <YOUR_REMOTE_URL>
git branch -M main
git push -u origin main
```
