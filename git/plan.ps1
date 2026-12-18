$pkg_name = "git"
$pkg_origin = "core"
$pkg_version = "2.56.1"
$pkg_description = "Git is a free and open source distributed version control
  system designed to handle everything from small to very large projects with
  speed and efficiency."
$pkg_upstream_url = "https://git-scm.com/"
$pkg_maintainer = "The Habitat Maintainers <humans@habitat.sh>"
$pkg_license = @("GPL-2.0")
$pkg_source = "https://github.com/git-for-windows/git/releases/download/v$pkg_version.windows.2/Git-$pkg_version.2-64-bit.tar.bz2"
$pkg_shasum = "72af905d9b890c0d3f9d5107dad790cc9a6218d9fd66514556cb790e5ea91875"
$pkg_bin_dirs = @("bin")
$pkg_build_deps = @("core/7zip")

function Invoke-Unpack {
    Push-Location (Resolve-Path $HAB_CACHE_SRC_PATH).Path
    Try {
        $tar = $pkg_filename.Substring(0, $pkg_filename.LastIndexOf('.'))
        7z x -y (Resolve-Path $HAB_CACHE_SRC_PATH/$pkg_filename).Path
        7z x -y -o"$pkg_dirname" (Resolve-Path $HAB_CACHE_SRC_PATH/$tar).Path
    } finally { Pop-Location }
}

function Invoke-Install {
    mkdir "$pkg_prefix/usr/bin" -Force
    Copy-Item "$HAB_CACHE_SRC_PATH/$pkg_dirname/bin/*" "$pkg_prefix/bin"
    Copy-Item "$HAB_CACHE_SRC_PATH/$pkg_dirname/usr/bin/*" "$pkg_prefix/usr/bin"
    Copy-Item "$HAB_CACHE_SRC_PATH/$pkg_dirname/ucrt64" "$pkg_prefix/" -Recurse

    # Strip unrelated bundled LLVM/Rust/Ruby build-toolchain artifacts
    # (~230MB) that are new to this build and used by nothing in it.
    # libSkiaSharp.dll/av_libglesv2.dll and git-credential-manager.exe are
    # kept, since they were already present in the previous mingw64-based
    # package too; packages install onto bare machines with nothing else
    # to fall back on for credential helpers.
    $unusedBinaries = @(
        "libLLVM-23.dll",
        "libLTO.dll",
        "rustc_driver-*.dll",
        "x64-ucrt-ruby400.dll"
    )
    Get-ChildItem -Path "$pkg_prefix/ucrt64" -Recurse -Include $unusedBinaries -File |
        Remove-Item -Force
}
