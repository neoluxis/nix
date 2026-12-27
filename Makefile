HOST := airm4
HM := nix run .\#home-manager --
.PHONY: help check build switch airm4 home update fmt generations doctor

help:
	@printf '%s\n' 'check       检查配置' 'build       构建系统与用户环境' \
	  'switch      构建并按顺序启用用户与系统配置' 'airm4       切换 Mac 系统' \
	  'home        切换用户环境' 'update      更新锁文件' 'fmt         格式化 Nix' \
	  'generations 查看系统和用户历史版本' 'doctor      在新的 Zsh 中检查环境'

check:
	nix flake check --no-build --no-write-lock-file

build:
	nix build --no-link --print-out-paths --no-write-lock-file \
	  .#darwinConfigurations.$(HOST).system .#homeConfigurations.$(HOST).activationPackage

switch: check
	$(MAKE) build
	$(MAKE) home
	$(MAKE) airm4

airm4:
	darwin-rebuild switch --sudo --flake .#$(HOST)

home:
	$(HM) switch --flake .#$(HOST)

update:
	nix flake update

fmt:
	nix fmt -- flake.nix $$(find darwin home hosts packages shared shells -name '*.nix' -type f)

generations:
	ls -ld /nix/var/nix/profiles/system /nix/var/nix/profiles/system-*-link
	$(HM) generations

doctor:
	/bin/zsh -lic 'source scripts/doctor.zsh'
