# Code signing policy

Free code signing provided by [SignPath.io](https://about.signpath.io), certificate by [SignPath Foundation](https://signpath.org).

## What is signed

Only the Windows release files built by the public GitHub Actions workflow
[`.github/workflows/palace-windows.yml`](.github/workflows/palace-windows.yml) from the source code in this repository:

- `PalaceRemote-x64.exe`
- `PalaceRemote-x64.msi`

Release files are published on the [Releases page](https://github.com/IsaacBLozano/palace-remote/releases).
Nothing built outside that workflow is signed.

## Team roles

- Committers and reviewers: [IsaacBLozano](https://github.com/IsaacBLozano)
- Approvers: [IsaacBLozano](https://github.com/IsaacBLozano)

Every signing request is approved manually by an approver. All team members use multi-factor
authentication on GitHub and on SignPath.

## Privacy policy

See [PRIVACY.md](PRIVACY.md).
