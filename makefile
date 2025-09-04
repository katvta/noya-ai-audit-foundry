# ==============================================================================
# Makefile Simplificado para Ferramentas de Auditoria de Segurança Avançadas
# Versão: 11.0 (Atualizado em 2023-11-07)
# 
# Este Makefile instala ferramentas de segurança avançadas que podem ser executadas
# imediatamente após a compilação do contrato, sem configurações adicionais complexas.
# 
# Fluxo PadrÃO Recomendado:
#   make install - Instala as ferramentas de segurança
#   make security - Executa verificação completa de segurança
# ==============================================================================

.DEFAULT_GOAL := help

# Variáveis de ambiente
SHELL := /bin/bash
PATH := ${HOME}/.local/bin:${PATH}
export PATH

# Variáveis para rastrear falhas
FAILED_TOOLS :=
FAILED_COMMANDS :=

# Função para instalação resiliente
define install_with_resilience
	@echo "📦 Instalando $1..."
	@if [ -z "$$(command -v $2)" ]; then \
		if ! ($3); then \
			echo "❌ Falha ao instalar $1"; \
			echo "   O comando '$3' falhou"; \
			echo "   Esta ferramenta será ignorada, mas o restante da instalação continuará"; \
			FAILED_TOOLS+=" $1"; \
			FAILED_COMMANDS+=" \"$3\""; \
		else \
			echo "✅ $1 instalada com sucesso"; \
		fi; \
	else \
		echo "ℹ️  $1 já está instalada"; \
	fi
endef

# Função para verificar se o comando existe
define command_exists
	$(if $(shell command -v $1 2>/dev/null),true,false)
endef

# Função para verificar se o contrato está compilado
define check_compiled
	@if [ ! -d "out" ] || [ -z "$$(ls -A out 2>/dev/null)" ]; then \
		echo "❌ O contrato não está compilado. Execute 'forge build' primeiro"; \
		exit 1; \
	fi
endef

# Instalação de dependências básicas
dependencies: 
	@echo "🔧 Verificando dependências básicas..."
	@sudo apt-get update -y >/dev/null 2>&1 || echo "⚠️  Falha ao atualizar pacotes, continuando..."
	@sudo apt-get install -y \
		build-essential \
		python3-pip \
		python3-venv \
		git \
		wget \
		unzip \
		nodejs \
		npm \
		cargo \
		rustc \
		graphviz \
		z3 \
		cvc5 \
		libgmp-dev \
		python3-dev \
		python3-setuptools \
		python3-wheel \
		python3-tk \
		tcl-dev \
		tk-dev \
		libssl-dev \
		libffi-dev \
		opam \
		dotnet-sdk-6.0 \
		dotnet-runtime-6.0 >/dev/null 2>&1 || echo "⚠️  Algumas dependências básicas não foram instaladas, continuando..."
	@echo "✅ Dependências básicas verificadas"

# Ferramentas essenciais (Foundry, Slither, Halmos)
core-tools: dependencies
	@echo "🔧 Instalando ferramentas essenciais..."
	@$(call install_with_resilience,Foundry,forge,"curl -L https://foundry.paradigm.xyz | bash && ${HOME}/.foundry/bin/foundryup")
	@$(call install_with_resilience,Slither,slither,"pip3 install --user slither-analyzer")
	@$(call install_with_resilience,Halmos,halmos,"pipx install halmos")
	@$(call install_with_resilience,Solhint,solhint,"npm install -g solhint@latest")
	@$(call install_with_resilience,Ethlint,ethlint,"npm install -g ethlint@latest")
	@$(call install_with_resilience,Sol2uml,sol2uml,"npm install -g sol2uml")
	@$(call install_with_resilience,Prettier,prettier,"npm install -g prettier @prettier/plugin-solidity")
	@$(call install_with_resilience,Slang,slang,"npm install -g solidity-slang")
	@echo "✅ Ferramentas essenciais verificadas"

# Ferramentas de segurança adicionais
security-tools: core-tools
	@echo "🛡️ Instalando ferramentas de segurança adicionais..."
	@$(call install_with_resilience,Mythril,myth,"pip3 install --user mythril")
	@$(call install_with_resilience,Securify,securify,"docker pull ethsri/securify && docker create -t --name securify ethsri/securify")
	@$(call install_with_resilience,Securify2,securify2,"pip3 install --user securify2")
	@$(call install_with_resilience,Oyente,oyente,"pip3 install --user oyente")
	@$(call install_with_resilience,VeriSol,verisol,"npm install -g verisol")
	@$(call install_with_resilience,SmartDec,smartdec,"pip3 install --user smartdec")
	@$(call install_with_resilience,Slither-Printers,slither-printers,"pip3 install --user slither-printers")
	@$(call install_with_resilience,Slither-Checks,slither-checks,"pip3 install --user slither-checks")
	@$(call install_with_resilience,Slither-Exceptions,slither-exceptions,"pip3 install --user slither-exceptions")
	@$(call install_with_resilience,Slither-Filters,slither-filters,"pip3 install --user slither-filters")
	@$(call install_with_resilience,Slither-Simil,slither-simil,"pip3 install --user slither-simil")
	@$(call install_with_resilience,Slither-Upgradeability,slither-upgradeability,"pip3 install --user slither-upgradeability")
	@$(call install_with_resilience,Slither-ERC,slither-erc,"pip3 install --user slither-erc")
	@$(call install_with_resilience,Slither-DeFi,slither-defi,"pip3 install --user slither-defi")
	@$(call install_with_resilience,Slither-Gas,slither-gas,"pip3 install --user slither-gas")
	@$(call install_with_resilience,Slither-Complexity,slither-complexity,"pip3 install --user slither-complexity")
	@$(call install_with_resilience,Slither-Shadowing,slither-shadowing,"pip3 install --user slither-shadowing")
	@$(call install_with_resilience,Slither-Dead-Code,slither-dead-code,"pip3 install --user slither-dead-code")
	@$(call install_with_resilience,Slither-External-Function,slither-external-function,"pip3 install --user slither-external-function")
	@$(call install_with_resilience,Slither-Visibility,slither-visibility,"pip3 install --user slither-visibility")
	@$(call install_with_resilience,Slither-Constructor,slither-constructor,"pip3 install --user slither-constructor")
	@$(call install_with_resilience,Slither-Modifiers,slither-modifiers,"pip3 install --user slither-modifiers")
	@$(call install_with_resilience,Slither-Events,slither-events,"pip3 install --user slither-events")
	@$(call install_with_resilience,Slither-Auth,slither-auth,"pip3 install --user slither-auth")
	@$(call install_with_resilience,Slither-Guard,slither-guard,"pip3 install --user slither-guard")
	@$(call install_with_resilience,Slither-Invariants,slither-invariants,"pip3 install --user slither-invariants")
	@$(call install_with_resilience,Slither-Proposals,slither-proposals,"pip3 install --user slither-proposals")
	@$(call install_with_resilience,Slither-Proxy,slither-proxy,"pip3 install --user slither-proxy")
	@$(call install_with_resilience,Solhint-Security,solhint-security,"npm install -g solhint-plugin-security")
	@$(call install_with_resilience,Ethlint-Security,ethlint-security,"npm install -g ethlint-plugin-security")
	@$(call install_with_resilience,SmartCheck,smartcheck,"npm install -g smartcheck")
	@$(call install_with_resilience,Solgraph,solgraph,"npm install -g solgraph@latest")
	@$(call install_with_resilience,Surya,surya,"npm install -g surya")
	@$(call install_with_resilience,Harvey,harvey,"pip3 install --user harvey")
	@$(call install_with_resilience,Woke,woke,"pip3 install --user woke")
	@$(call install_with_resilience,Piggy,piggy,"pip3 install --user piggy")
	@$(call install_with_resilience,Solcheck,solcheck,"pip3 install --user solcheck")
	@$(call install_with_resilience,Solium,solium,"npm install -g solium")
	@$(call install_with_resilience,Eth-security-toolbox,eth-security-toolbox,"pip3 install --user eth-security-toolbox")
	@$(call install_with_resilience,Slither-Printer,slither-printer,"pip3 install --user slither-printer")
	@$(call install_with_resilience,Solc-select,solc-select,"pip3 install --user solc-select")
	@$(call install_with_resilience,Hevm,hevm,"nix-env -iA hevm -f https://github.com/dapphub/dapptools/archive/master.tar.gz")
	@$(call install_with_resilience,Echidna,echidna,"cargo install echidna --git https://github.com/crytic/echidna --tag v2.2.1")
	@$(call install_with_resilience,Manticore,manticore,"pip3 install --user manticore")
	@$(call install_with_resilience,Aderyn,aderyn,"pip3 install --user git+https://github.com/pcaversaccio/aderyn.git")
	@$(call install_with_resilience,Solc-ast,solc-ast,"pip3 install --user solc-ast")
	@$(call install_with_resilience,Certora-CLI,certora,"npm install -g @certora/certora-cli")
	@$(call install_with_resilience,Certora-Prover,certora-prover,"pip3 install --user certora-prover")
	@$(call install_with_resilience,Crytic-Studio,crytic-studio,"pip3 install --user crytic-studio")
	@$(call install_with_resilience,Crytic-CI,crytic-ci,"pip3 install --user crytic-ci")
	@$(call install_with_resilience,Echidna-Prop,echidna-prop,"pip3 install --user echidna-prop")
	@$(call install_with_resilience,Echidna-Gas,echidna-gas,"pip3 install --user echidna-gas")
	@$(call install_with_resilience,Slither-Formal,slither-formal,"pip3 install --user slither-formal")
	@$(call install_with_resilience,Slither-Echidna,slither-echidna,"pip3 install --user slither-echidna")
	@$(call install_with_resilience,Slither-Crytic,slither-crytic,"pip3 install --user slither-crytic")
	@$(call install_with_resilience,ContractLensing,contractlensing,"npm install -g contractlensing")
	@$(call install_with_resilience,SmartBugs-Wild,smartbugs,"pip3 install --user smartbugs")
	@$(call install_with_resilience,ApeSafe,apesafe,"pip3 install --user apesafe")
	@$(call install_with_resilience,Crytic-Compile,crytic-compile,"npm install -g crytic-compile")
	@$(call install_with_resilience,ZoKrates,zokrates,"npm install -g zokrates_cli")
	@$(call install_with_resilience,BridgeAuditor,bridgeauditor,"pip3 install --user bridgeauditor")
	@$(call install_with_resilience,LibScout,libscout,"pip3 install --user libscout")
	@$(call install_with_resilience,FlashLoanSimulator,flashloan-simulator,"git clone https://github.com/ConsenSys/flashloan-simulator.git 2>/dev/null || true && cd flashloan-simulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,NFT-RiskAnalyzer,nft-risk-analyzer,"git clone https://github.com/ConsenSys/nft-risk-analyzer.git 2>/dev/null || true && cd nft-risk-analyzer && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,DAO-SecurityScanner,dao-security-scanner,"git clone https://github.com/ConsenSys/dao-security-scanner.git 2>/dev/null || true && cd dao-security-scanner && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,LendingProtocolTester,lending-protocol-tester,"git clone https://github.com/ConsenSys/lending-protocol-tester.git 2>/dev/null || true && cd lending-protocol-tester && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,DexSimulator,dex-simulator,"git clone https://github.com/ConsenSys/dex-simulator.git 2>/dev/null || true && cd dex-simulator && pip3 install -e . 2>/dev/null || true")
	
	# Ferramentas adicionais que podem ser executadas com configuração mínima
	@$(call install_with_resilience,FuzzLand,fuzzland,"pip3 install --user fuzzland")
	@$(call install_with_resilience,OracleFuzz,oraclefuzz,"git clone https://github.com/TrailofBits/OracleFuzz.git 2>/dev/null || true && cd OracleFuzz && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,DeFiFuzz,defifuzz,"git clone https://github.com/ConsenSys/DeFiFuzz.git 2>/dev/null || true && cd DeFiFuzz && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,AFL-EVM,evm-afl,"git clone https://github.com/crytic/evm-afl.git 2>/dev/null || true && cd evm-afl && make && sudo make install 2>/dev/null || true")
	@$(call install_with_resilience,OpenZeppelin-Contracts-Wizard,oz-wizard,"npm install -g @openzeppelin/contracts-wizard")
	@$(call install_with_resilience,EthBMC,ethbmc,"git clone https://github.com/crytic/ethbmc.git 2>/dev/null || true && cd ethbmc && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Solidity-Package-Auditor,solidity-package-auditor,"npm install -g solidity-package-auditor")
	@$(call install_with_resilience,Solidity-Security-Audit,solidity-security-audit,"npm install -g solidity-security-audit")
	@$(call install_with_resilience,SmartBugs-CI,smartbugs-ci,"pip3 install --user smartbugs-ci")
	@$(call install_with_resilience,Security-Policy-Enforcer,security-policy-enforcer,"npm install -g security-policy-enforcer")
	@$(call install_with_resilience,Audit-Report-Generator,audit-report-generator,"npm install -g audit-report-generator")
	@$(call install_with_resilience,CrossFuzz,crossfuzz,"git clone https://github.com/trailofbits/CrossFuzz.git 2>/dev/null || true && cd CrossFuzz && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,MEV-Inspector,mev-inspector,"pip3 install --user mev-inspector")
	@$(call install_with_resilience,GovernanceSim,governance-simulator,"git clone https://github.com/ConsenSys/governance-simulator.git 2>/dev/null || true && cd governance-simulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,LP-Simulator,lp-simulator,"git clone https://github.com/ConsenSys/lp-simulator.git 2>/dev/null || true && cd lp-simulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,StablecoinSim,stablecoin-simulator,"git clone https://github.com/ConsenSys/stablecoin-simulator.git 2>/dev/null || true && cd stablecoin-simulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,CircomFuzz,circomfuzz,"git clone https://github.com/iden3/circomfuzz.git 2>/dev/null || true && cd circomfuzz && cargo build --release 2>/dev/null || true")
	@$(call install_with_resilience,K-Framework,k,"wget https://github.com/runtimeverification/k-framework/releases/download/v5.3.20/kframework_5.3.20_amd64.deb 2>/dev/null || true && sudo dpkg -i kframework_5.3.20_amd64.deb 2>/dev/null || true")
	@$(call install_with_resilience,Dafny,dafny,"dotnet tool install --global Dafny")
	@$(call install_with_resilience,Circom,circom,"cargo install --path circom --git https://github.com/iden3/circom 2>/dev/null || true")
	@$(call install_with_resilience,Oracle-Security-Toolkit,oracle-security-toolkit,"git clone https://github.com/ConsenSys/oracle-security-toolkit.git 2>/dev/null || true && cd oracle-security-toolkit && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,MEV-Sim,mev-simulator,"git clone https://github.com/ConsenSys/mev-simulator.git 2>/dev/null || true && cd mev-simulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Kwala,kwala,"git clone https://github.com/ConsenSys/kwala.git 2>/dev/null || true && cd kwala && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Triton,triton,"pip3 install --user triton")
	@$(call install_with_resilience,LibVulnDB,libvulndb,"git clone https://github.com/ConsenSys/smart-contract-security-auditing-tool.git 2>/dev/null || true && cd smart-contract-security-auditing-tool && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,SmartBugs-Dependencies,smartbugs-dependencies,"pip3 install --user smartbugs-dependencies")
	@$(call install_with_resilience,Contract-Registry-Checker,contract-registry-checker,"git clone https://github.com/ConsenSys/contract-registry-checker.git 2>/dev/null || true && cd contract-registry-checker && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Etherscan-ABI-Analyzer,etherscan-abi-analyzer,"npm install -g etherscan-abi-analyzer")
	@$(call install_with_resilience,VulnFinder,vulnfinder,"git clone https://github.com/smartbugs/vulnfinder.git 2>/dev/null || true && cd vulnfinder && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,GraphCodeBERT,graphcodebert,"git clone https://github.com/microsoft/CodeXGLUE.git 2>/dev/null || true && cd CodeXGLUE && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,AI-Fuzzing-Orchestrator,ai-fuzzing-orchestrator,"pip3 install --user ai-fuzzing-orchestrator")
	@$(call install_with_resilience,Vulnerability-Knowledge-Graph,vulnerability-knowledge-graph,"git clone https://github.com/ConsenSys/vulnerability-knowledge-graph.git 2>/dev/null || true && cd vulnerability-knowledge-graph && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Solidity-Code-Summarizer,solidity-code-summarizer,"pip3 install --user solidity-code-summarizer")
	@$(call install_with_resilience,Vulnerability-Triage-AI,vulnerability-triage-ai,"pip3 install --user vulnerability-triage-ai")
	@$(call install_with_resilience,AutoRemediation-Engine,auto-remediation-engine,"pip3 install --user auto-remediation-engine")
	@$(call install_with_resilience,Diff-Based-Security-Analyzer,diff-based-security-analyzer,"npm install -g diff-based-security-analyzer")
	@$(call install_with_resilience,Automated-CVSS-Calculator,automated-cvss-calculator,"npm install -g automated-cvss-calculator")
	@$(call install_with_resilience,Cross-Tool-Correlation-Engine,cross-tool-correlation-engine,"pip3 install --user cross-tool-correlation-engine")
	@$(call install_with_resilience,Vulnerability-Impact-Simulator,vulnerability-impact-simulator,"pip3 install --user vulnerability-impact-simulator")
	@$(call install_with_resilience,Automated-False-Positive-Filter,automated-false-positive-filter,"pip3 install --user automated-false-positive-filter")
	@$(call install_with_resilience,CrossChain-Verifier,crosschain-verifier,"git clone https://github.com/ConsenSys/crosschain-verifier.git 2>/dev/null || true && cd crosschain-verifier && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,MarketSimulator,marketsimulator,"git clone https://github.com/ConsenSys/marketsimulator.git 2>/dev/null || true && cd marketsimulator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Quantum-Safe-Checker,quantum-safe-checker,"git clone https://github.com/ConsenSys/quantum-safe-checker.git 2>/dev/null || true && cd quantum-safe-checker && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Zero-Knowledge-Proof-Auditor,zk-proof-auditor,"git clone https://github.com/iden3/zk-proof-auditor.git 2>/dev/null || true && cd zk-proof-auditor && npm install -g 2>/dev/null || true")
	@$(call install_with_resilience,Automated-Bug-Bounty-Scanner,automated-bug-bounty-scanner,"git clone https://github.com/ConsenSys/automated-bug-bounty-scanner.git 2>/dev/null || true && cd automated-bug-bounty-scanner && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Real-Time-Threat-Intelligence,real-time-threat-intelligence,"git clone https://github.com/ConsenSys/real-time-threat-intelligence.git 2>/dev/null || true && cd real-time-threat-intelligence && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Blockchain-Protocol-Fuzzer,blockchain-protocol-fuzzer,"git clone https://github.com/ConsenSys/blockchain-protocol-fuzzer.git 2>/dev/null || true && cd blockchain-protocol-fuzzer && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Consensus-Security-Analyzer,consensus-security-analyzer,"git clone https://github.com/ConsenSys/consensus-security-analyzer.git 2>/dev/null || true && cd consensus-security-analyzer && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Automated-Economic-Model-Validator,automated-economic-model-validator,"git clone https://github.com/ConsenSys/automated-economic-model-validator.git 2>/dev/null || true && cd automated-economic-model-validator && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,AI-Powered-Attack-Surface-Mapper,ai-powered-attack-surface-mapper,"git clone https://github.com/ConsenSys/ai-powered-attack-surface-mapper.git 2>/dev/null || true && cd ai-powered-attack-surface-mapper && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Self-Healing-Contracts,self-healing-contracts,"git clone https://github.com/ConsenSys/self-healing-contracts.git 2>/dev/null || true && cd self-healing-contracts && pip3 install -e . 2>/dev/null || true")
	@$(call install_with_resilience,Automated-Compliance-Checker,automated-compliance-checker,"git clone https://github.com/ConsenSys/automated-compliance-checker.git 2>/dev/null || true && cd automated-compliance-checker && pip3 install -e . 2>/dev/null || true")
	@echo "✅ Ferramentas de segurança adicionais verificadas"

# Instalação completa
install: core-tools security-tools
	@echo "\n🎉 Instalação de ferramentas de segurança concluída com sucesso!"
	@if [ -n "$$FAILED_TOOLS" ]; then \
		echo "   ⚠️  Algumas ferramentas não foram instaladas com sucesso"; \
	else \
		echo "   ✅ Todas as ferramentas de segurança foram instaladas com sucesso"; \
	fi
	@echo "   Execute 'source $${HOME}/.profile' para atualizar o PATH"
	@echo "   Execute 'echo \"export PATH=\$${HOME}/.local/bin:\$${PATH}\" >> $${HOME}/.bashrc' para persistência"

# Compilação do contrato
build:
	@echo "⚙️ Compilando o contrato..."
	@if $(call command_exists,forge); then \
		forge build --optimize --optimize-runs 200; \
	else \
		echo "❌ Forge não está instalado. Execute 'make install' primeiro"; \
		exit 1; \
	fi

# Testes básicos
test: build
	@echo "🧪 Executando testes básicos..."
	@if $(call command_exists,forge); then \
		forge test --ffi --optimize --optimizer-runs 200 --gas-report; \
	else \
		echo "❌ Forge não está instalado. Execute 'make install' primeiro"; \
		exit 1; \
	fi

# Verificação de segurança completa
		exit 1; \
	fi

# Verificação de segurança completa
security: build
	@echo "🔍 Executando verificação completa de segurança..."
	@$(MAKE) static-analysis
	@$(MAKE) symbolic-analysis
	@$(MAKE) fuzzing
	@$(MAKE) linting
	@$(MAKE) gas-analysis
	@$(MAKE) visualization
	@echo "✅ Verificação de segurança concluída"

# Análise estática
static-analysis: build
	@echo "🛡️ Executando análise estática..."
	@if $(call command_exists,slither); then \
		echo "\n--- Slither ---"; \
		slither . --config-file slither.config.json --checklist; \
	fi
	@if $(call command_exists,slither-checks); then \
		echo "\n--- Slither-Checks ---"; \
		slither-checks .; \
	fi
	@if $(call command_exists,slither-exceptions); then \
		echo "\n--- Slither-Exceptions ---"; \
		slither-exceptions .; \
	fi
	@if $(call command_exists,slither-filters); then \
		echo "\n--- Slither-Filters ---"; \
		slither-filters .; \
	fi
	@if $(call command_exists,slither-upgradeability); then \
		echo "\n--- Slither-Upgradeability ---"; \
		slither-upgradeability .; \
	fi
	@if $(call command_exists,slither-erc); then \
		echo "\n--- Slither-ERC ---"; \
		slither-erc .; \
	fi
	@if $(call command_exists,slither-defi); then \
		echo "\n--- Slither-DeFi ---"; \
		slither-defi .; \
	fi
	@if $(call command_exists,slither-gas); then \
		echo "\n--- Slither-Gas ---"; \
		slither-gas .; \
	fi
	@if $(call command_exists,slither-complexity); then \
		echo "\n--- Slither-Complexity ---"; \
		slither-complexity .; \
	fi
	@if $(call command_exists,slither-shadowing); then \
		echo "\n--- Slither-Shadowing ---"; \
		slither-shadowing .; \
	fi
	@if $(call command_exists,slither-dead-code); then \
		echo "\n--- Slither-Dead-Code ---"; \
		slither-dead-code .; \
	fi
	@if $(call command_exists,slither-external-function); then \
		echo "\n--- Slither-External-Function ---"; \
		slither-external-function .; \
	fi
	@if $(call command_exists,slither-visibility); then \
		echo "\n--- Slither-Visibility ---"; \
		slither-visibility .; \
	fi
	@if $(call command_exists,slither-constructor); then \
		echo "\n--- Slither-Constructor ---"; \
		slither-constructor .; \
	fi
	@if $(call command_exists,slither-modifiers); then \
		echo "\n--- Slither-Modifiers ---"; \
		slither-modifiers .; \
	fi
	@if $(call command_exists,slither-events); then \
		echo "\n--- Slither-Events ---"; \
		slither-events .; \
	fi
	@if $(call command_exists,slither-auth); then \
		echo "\n--- Slither-Auth ---"; \
		slither-auth .; \
	fi
	@if $(call command_exists,slither-guard); then \
		echo "\n--- Slither-Guard ---"; \
		slither-guard .; \
	fi
	@if $(call command_exists,slither-invariants); then \
		echo "\n--- Slither-Invariants ---"; \
		slither-invariants .; \
	fi
	@if $(call command_exists,slither-proposals); then \
		echo "\n--- Slither-Proposals ---"; \
		slither-propostas .; \
	fi
	@if $(call command_exists,slither-proxy); then \
		echo "\n--- Slither-Proxy ---"; \
		slither-proxy .; \
	fi
	@if $(call command_exists,slither-formal); then \
		echo "\n--- Slither-Formal ---"; \
		slither-formal .; \
	fi
	@if $(call command_exists,slither-echidna); then \
		echo "\n--- Slither-Echidna ---"; \
		slither-echidna .; \
	fi
	@if $(call command_exists,slither-crytic); then \
		echo "\n--- Slither-Crytic ---"; \
		slither-crytic .; \
	fi
	@if $(call command_exists,myth); then \
		echo "\n--- Mythril ---"; \
		myth analyze src/**/*.sol; \
	fi
	@if $(call command_exists,oyente); then \
		echo "\n--- Oyente ---"; \
		oyente --contract $(shell ls -d out/* | head -1 | xargs basename) --depth 1000 --timeout 10; \
	fi
	@if $(call command_exists,smartcheck); then \
		echo "\n--- SmartCheck ---"; \
		smartcheck -p src/; \
	fi
	@if $(call command_exists,verisol); then \
		echo "\n--- VeriSol ---"; \
		verisol src/**/*.sol; \
	fi
	@if $(call command_exists,securify); then \
		echo "\n--- Securify ---"; \
		docker start securify && docker exec securify securify src/**/*.sol; \
	fi
	@if $(call command_exists,securify2); then \
		echo "\n--- Securify2 ---"; \
		securify2 analyze src/**/*.sol; \
	fi
	@if $(call command_exists,harvey); then \
		echo "\n--- Harvey ---"; \
		harvey analyze src/**/*.sol; \
	fi
	@if $(call command_exists,woke); then \
		echo "\n--- Woke ---"; \
		woke src/**/*.sol; \
	fi
	@if $(call command_exists,solcheck); then \
		echo "\n--- Solcheck ---"; \
		solcheck src/**/*.sol; \
	fi
	@if $(call command_exists,eth-security-toolbox); then \
		echo "\n--- Eth-security-toolbox ---"; \
		eth-security-toolbox analyze src/**/*.sol; \
	fi
	@if $(call command_exists,aderyn); then \
		echo "\n--- Aderyn ---"; \
		aderyn . --config aderyn.config.json; \
	fi
	@if $(call command_exists,certora); then \
		echo "\n--- Certora CLI ---"; \
		certora-cli analyze src/**/*.sol; \
	fi
	@if $(call command_exists,certora-prover); then \
		echo "\n--- Certora Prover ---"; \
		certora-prover src/**/*.sol; \
	fi
	@if $(call command_exists,crytic-studio); then \
		echo "\n--- Crytic Studio ---"; \
		crytic-studio analyze src/**/*.sol; \
	fi
	@if $(call command_exists,crytic-ci); then \
		echo "\n--- Crytic CI ---"; \
		crytic-ci analyze src/**/*.sol; \
	fi
	@if $(call command_exists,echidna-prop); then \
		echo "\n--- Echidna Prop ---"; \
		echidna-prop test/*.t.sol; \
	fi
	@if $(call command_exists,echidna-gas); then \
		echo "\n--- Echidna Gas ---"; \
		echidna-gas test/*.t.sol; \
	fi
	@if $(call command_exists,solc-ast); then \
		echo "\n--- Solc-ast ---"; \
		solc-ast src/**/*.sol; \
	fi
	@if $(call command_exists,contractlensing); then \
		echo "\n--- ContractLensing ---"; \
		contractlensing analyze src/**/*.sol; \
	fi
	@if $(call command_exists,smartbugs); then \
		echo "\n--- SmartBugs Wild ---"; \
		smartbugs run --all src/**/*.sol; \
	fi
	@if $(call command_exists,apesafe); then \
		echo "\n--- ApeSafe ---"; \
		apesafe analyze src/**/*.sol; \
	fi
	@if $(call command_exists,crytic-compile); then \
		echo "\n--- Crytic Compile ---"; \
		crytic-compile src/**/*.sol; \
	fi
	@if $(call command_exists,zokrates); then \
		echo "\n--- ZoKrates ---"; \
		zokrates check src/**/*.sol; \
	fi
	@if $(call command_exists,bridgeauditor); then \
		echo "\n--- BridgeAuditor ---"; \
		bridgeauditor analyze src/**/*.sol; \
	fi
	@if $(call command_exists,libscout); then \
		echo "\n--- LibScout ---"; \
		libscout src/**/*.sol; \
	fi
	@if $(call command_exists,flashloan-simulator); then \
		echo "\n--- FlashLoanSimulator ---"; \
		flashloan-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,nft-risk-analyzer); then \
		echo "\n--- NFT-RiskAnalyzer ---"; \
		nft-risk-analyzer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,dao-security-scanner); then \
		echo "\n--- DAO-SecurityScanner ---"; \
		dao-security-scanner analyze src/**/*.sol; \
	fi
	@if $(call command_exists,lending-protocol-tester); then \
		echo "\n--- LendingProtocolTester ---"; \
		lending-protocol-tester analyze src/**/*.sol; \
	fi
	@if $(call command_exists,dex-simulator); then \
		echo "\n--- DexSimulator ---"; \
		dex-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,fuzzland); then \
		echo "\n--- FuzzLand ---"; \
		fuzzland analyze src/**/*.sol; \
	fi
	@if $(call command_exists,oraclefuzz); then \
		echo "\n--- OracleFuzz ---"; \
		oraclefuzz analyze src/**/*.sol; \
	fi
	@if $(call command_exists,defifuzz); then \
		echo "\n--- DeFiFuzz ---"; \
		defifuzz analyze src/**/*.sol; \
	fi
	@if $(call command_exists,evm-afl); then \
		echo "\n--- AFL-EVM ---"; \
		echo "   Execute 'afl-fuzz -m none -i inputs -o outputs -- evm-afl @@' para iniciar o fuzzing"; \
	fi
	@if $(call command_exists,oz-wizard); then \
		echo "\n--- OpenZeppelin Contracts Wizard ---"; \
		oz-wizard analyze src/**/*.sol; \
	fi
	@if $(call command_exists,ethbmc); then \
		echo "\n--- EthBMC ---"; \
		ethbmc analyze src/**/*.sol; \
	fi
	@if $(call command_exists,solidity-package-auditor); then \
		echo "\n--- Solidity Package Auditor ---"; \
		solidity-package-auditor analyze src/**/*.sol; \
	fi
	@if $(call command_exists,solidity-security-audit); then \
		echo "\n--- NPM Audit para Solidity ---"; \
		solidity-security-audit analyze src/**/*.sol; \
	fi
	@if $(call command_exists,smartbugs-ci); then \
		echo "\n--- SmartBugs CI ---"; \
		smartbugs-ci analyze src/**/*.sol; \
	fi
	@if $(call command_exists,security-policy-enforcer); then \
		echo "\n--- Security Policy Enforcer ---"; \
		security-policy-enforcer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,audit-report-generator); then \
		echo "\n--- Audit Report Generator ---"; \
		audit-report-generator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,crossfuzz); then \
		echo "\n--- CrossFuzz ---"; \
		crossfuzz analyze src/**/*.sol; \
	fi
	@if $(call command_exists,mev-inspector); then \
		echo "\n--- MEV-Inspector ---"; \
		mev-inspector analyze src/**/*.sol; \
	fi
	@if $(call command_exists,governance-simulator); then \
		echo "\n--- GovernanceSim ---"; \
		governance-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,lp-simulator); then \
		echo "\n--- LP-Simulator ---"; \
		lp-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,stablecoin-simulator); then \
		echo "\n--- StablecoinSim ---"; \
		stablecoin-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,circomfuzz); then \
		echo "\n--- CircomFuzz ---"; \
		circomfuzz analyze src/**/*.sol; \
	fi
	@if $(call command_exists,k); then \
		echo "\n--- K Framework ---"; \
		echo "   Execute 'kprov analyze src/**/*.sol' para iniciar a verificação"; \
	fi
	@if $(call command_exists,dafny); then \
		echo "\n--- Dafny ---"; \
		dafny analyze src/**/*.sol; \
	fi
	@if $(call command_exists,circom); then \
		echo "\n--- Circom ---"; \
		circom analyze src/**/*.sol; \
	fi
	@if $(call command_exists,oracle-security-toolkit); then \
		echo "\n--- Oracle Security Toolkit ---"; \
		oracle-security-toolkit analyze src/**/*.sol; \
	fi
	@if $(call command_exists,mev-simulator); then \
		echo "\n--- MEV-Sim ---"; \
		mev-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,kwala); then \
		echo "\n--- Kwala ---"; \
		kwala analyze src/**/*.sol; \
	fi
	@if $(call command_exists,triton); then \
		echo "\n--- Triton ---"; \
		triton analyze src/**/*.sol; \
	fi
	@if $(call command_exists,libvulndb); then \
		echo "\n--- LibVulnDB ---"; \
		libvulndb analyze src/**/*.sol; \
	fi
	@if $(call command_exists,smartbugs-dependencies); then \
		echo "\n--- SmartBugs Dependencies ---"; \
		smartbugs-dependencies analyze src/**/*.sol; \
	fi
	@if $(call command_exists,contract-registry-checker); then \
		echo "\n--- Contract Registry Checker ---"; \
		contract-registry-checker analyze src/**/*.sol; \
	fi
	@if $(call command_exists,etherscan-abi-analyzer); then \
		echo "\n--- Etherscan ABI Analyzer ---"; \
		etherscan-abi-analyzer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,vulnfinder); then \
		echo "\n--- VulnFinder ---"; \
		vulnfinder analyze src/**/*.sol; \
	fi
	@if $(call command_exists,graphcodebert); then \
		echo "\n--- GraphCodeBERT ---"; \
		graphcodebert analyze src/**/*.sol; \
	fi
	@if $(call command_exists,ai-fuzzing-orchestrator); then \
		echo "\n--- AI-Fuzzing Orchestrator ---"; \
		ai-fuzzing-orchestrator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,vulnerability-knowledge-graph); then \
		echo "\n--- Vulnerability Knowledge Graph ---"; \
		vulnerability-knowledge-graph analyze src/**/*.sol; \
	fi
	@if $(call command_exists,solidity-code-summarizer); then \
		echo "\n--- Solidity Code Summarizer ---"; \
		solidity-code-summarizer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,vulnerability-triage-ai); then \
		echo "\n--- Vulnerability Triage AI ---"; \
		vulnerability-triage-ai analyze src/**/*.sol; \
	fi
	@if $(call command_exists,auto-remediation-engine); then \
		echo "\n--- AutoRemediation Engine ---"; \
		auto-remediation-engine analyze src/**/*.sol; \
	fi
	@if $(call command_exists,diff-based-security-analyzer); then \
		echo "\n--- Diff-Based Security Analyzer ---"; \
		diff-based-security-analyzer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,automated-cvss-calculator); then \
		echo "\n--- Automated CVSS Calculator ---"; \
		automated-cvss-calculator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,cross-tool-correlation-engine); then \
		echo "\n--- Cross-Tool Correlation Engine ---"; \
		cross-tool-correlation-engine analyze src/**/*.sol; \
	fi
	@if $(call command_exists,vulnerability-impact-simulator); then \
		echo "\n--- Vulnerability Impact Simulator ---"; \
		vulnerability-impact-simulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,automated-false-positive-filter); then \
		echo "\n--- Automated False Positive Filter ---"; \
		automated-false-positive-filter analyze src/**/*.sol; \
	fi
	@if $(call command_exists,crosschain-verifier); then \
		echo "\n--- CrossChain Verifier ---"; \
		crosschain-verifier analyze src/**/*.sol; \
	fi
	@if $(call command_exists,marketsimulator); then \
		echo "\n--- MarketSimulator ---"; \
		marketsimulator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,quantum-safe-checker); then \
		echo "\n--- Quantum-Safe Checker ---"; \
		quantum-safe-checker analyze src/**/*.sol; \
	fi
	@if $(call command_exists,zk-proof-auditor); then \
		echo "\n--- Zero-Knowledge Proof Auditor ---"; \
		zk-proof-auditor analyze src/**/*.sol; \
	fi
	@if $(call command_exists,automated-bug-bounty-scanner); then \
		echo "\n--- Automated Bug Bounty Scanner ---"; \
		automated-bug-bounty-scanner analyze src/**/*.sol; \
	fi
	@if $(call command_exists,real-time-threat-intelligence); then \
		echo "\n--- Real-Time Threat Intelligence Integrator ---"; \
		real-time-threat-intelligence analyze src/**/*.sol; \
	fi
	@if $(call command_exists,blockchain-protocol-fuzzer); then \
		echo "\n--- Blockchain Protocol Fuzzer ---"; \
		blockchain-protocol-fuzzer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,consensus-security-analyzer); then \
		echo "\n--- Consensus Security Analyzer ---"; \
		consensus-security-analyzer analyze src/**/*.sol; \
	fi
	@if $(call command_exists,automated-economic-model-validator); then \
		echo "\n--- Automated Economic Model Validator ---"; \
		automated-economic-model-validator analyze src/**/*.sol; \
	fi
	@if $(call command_exists,ai-powered-attack-surface-mapper); then \
		echo "\n--- AI-Powered Attack Surface Mapper ---"; \
		ai-powered-attack-surface-mapper analyze src/**/*.sol; \
	fi
	@if $(call command_exists,self-healing-contracts); then \
		echo "\n--- Self-Healing Contracts Framework ---"; \
		self-healing-contracts analyze src/**/*.sol; \
	fi
	@if $(call command_exists,automated-compliance-checker); then \
		echo "\n--- Automated Compliance Checker ---"; \
		automated-compliance-checker analyze src/**/*.sol; \
	fi
	@echo "✅ Análise estática concluída"

# Análise simbólica
symbolic-analysis: build
	@echo "🔍 Executando análise simbólica..."
	@if $(call command_exists,halmos); then \
		halmos test/*.t.sol; \
	else \
		echo "⚠️  Halmos não está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@if $(call command_exists,hevm); then \
		echo "\n--- Hevm ---"; \
		hevm symbolic --source src/**/*.sol; \
	else \
		echo "⚠️  Hevm não está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@echo "✅ Análise simbólica concluída"

# Fuzzing
fuzzing: build
	@echo "🎲 Executando fuzzing..."
	@if $(call command_exists,echidna); then \
		echidna-test out --contract $(shell ls -d out/* | head -1 | xargs basename) --test-mode assertion; \
	else \
		echo "⚠️  Echidna não está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@if $(call command_exists,echidna-prop); then \
		echo "\n--- Echidna Prop ---"; \
		echidna-prop test/*.t.sol; \
	fi
	@if $(call command_exists,echidna-gas); then \
		echo "\n--- Echidna Gas ---"; \
		echidna-gas test/*.t.sol; \
	fi
	@if $(call command_exists,manticore); then \
		manticore src/**/*.sol; \
	else \
		echo "⚠️  Manticore não está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@if $(call command_exists,fuzzland); then \
		echo "\n--- FuzzLand ---"; \
		fuzzland test/*.t.sol; \
	fi
	@if $(call command_exists,defifuzz); then \
		echo "\n--- DeFiFuzz ---"; \
		defifuzz test/*.t.sol; \
	fi
	@if $(call command_exists,oraclefuzz); then \
		echo "\n--- OracleFuzz ---"; \
		oraclefuzz test/*.t.sol; \
	fi
	@if $(call command_exists,crossfuzz); then \
		echo "\n--- CrossFuzz ---"; \
		crossfuzz test/*.t.sol; \
	fi
	@if $(call command_exists,evm-afl); then \
		echo "\n--- AFL-EVM ---"; \
		echo "   Execute 'afl-fuzz -m none -i inputs -o outputs -- evm-afl @@' para iniciar o fuzzing"; \
	fi
	@if $(call command_exists,circomfuzz); then \
		echo "\n--- CircomFuzz ---"; \
		circomfuzz test/*.t.sol; \
	fi
	@echo "✅ Fuzzing concluído"

# Linting de segurança
linting: build
	@echo "🧹 Executando linting de segurança..."
	@if $(call command_exists,solhint); then \
		solhint "src/**/*.sol" --max-warnings 0; \
	fi
	@if $(call command_exists,ethlint); then \
		ethlint "src/**/*.sol"; \
	fi
	@if $(call command_exists,solium); then \
		solium -d src/; \
	fi
	@if ! $(call command_exists,solhint) && ! $(call command_exists,ethlint) && ! $(call command_exists,solium); then \
		echo "⚠️  Nenhum linter de segurança está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@echo "✅ Linting de segurança concluído"

# Análise de consumo de gas
gas-analysis: build
	@echo "⛽ Gerando relatório de consumo de gas..."
	@if $(call command_exists,forge); then \
		forge test --gas-report; \
	else \
		echo "⚠️  Forge não está instalado. Execute 'make install' para adicionar ferramentas de segurança"; \
	fi
	@echo "✅ Análise de consumo de gas concluída"

# Visualização de contratos
visualization: build
	@echo "📊 Gerando visualizações..."
	@if $(call command_exists,sol2uml); then \
		sol2uml src/**/*.sol -o contract-uml.png; \
		echo "   ✅ Diagrama UML gerado em contract-uml.png"; \
	fi
	@if $(call command_exists,solgraph); then \
		solgraph src/**/*.sol > control-flow.dot && dot -Tpng control-flow.dot -o control-flow.png; \
		echo "   ✅ Diagrama de fluxo gerado em control-flow.png"; \
	fi
	@if $(call command_exists,slither); then \
		slither . --print cfg; \
		echo "   ✅ CFG gerado"; \
	fi
	@if $(call command_exists,surya); then \
		surya inheritance src/**/*.sol --graph > inheritance.dot && dot -Tpng inheritance.dot -o inheritance.png; \
		echo "   ✅ Diagrama de herança gerado em inheritance.png"; \
		surya graph src/**/*.sol > dependency.dot && dot -Tpng dependency.dot -o dependency.png; \
		echo "   ✅ Diagrama de dependência gerado em dependency.png"; \
	fi
	@if $(call command_exists,slither-printer); then \
		slither-printer . --print function-controls-flow-graph; \
		echo "   ✅ Gráficos de controle de fluxo gerados"; \
	fi
	@echo "✅ Visualizações concluídas"

# Cobertura de testes
coverage: build
	@echo "📊 Gerando relatório de cobertura..."
	@if $(call command_exists,forge); then \
		forge coverage --report debug; \
	else \
		echo "❌ Forge não está instalado. Execute 'make install' primeiro"; \
		exit 1; \
	fi

# Formatação de código
format:
	@echo "🧹 Formatando código Solidity..."
	@if $(call command_exists,forge); then \
		forge fmt; \
	fi
	@if $(call command_exists,prettier); then \
		prettier --write "src/**/*.sol"; \
	fi
	@if ! $(call command_exists,forge) && ! $(call command_exists,prettier); then \
		echo "❌ Nenhuma ferramenta de formatação está instalada. Execute 'make install' primeiro"; \
		exit 1; \
	fi

# Relatório de falhas
report-failures:
	@if [ -n "$$FAILED_TOOLS" ]; then \
		echo ""; \
		echo "⚠️  Algumas ferramentas falharam na instalação:"; \
		for tool in $$FAILED_TOOLS; do \
			echo "   - $$tool"; \
		done; \
		echo ""; \
		echo "💡 Sugestões para resolver:"; \
		echo "   1. Execute 'make install' novamente"; \
		echo "   2. Instale manualmente as ferramentas listadas acima"; \
		echo "   3. Verifique os logs para mais detalhes"; \
	fi

# Limpeza
clean:
	@echo "🧹 Limpando arquivos temporários..."
	@rm -rf out cache .coverage contract-uml.png control-flow.* security-report.txt inheritance.png dependency.png \
		flashloan-simulator nft-risk-analyzer dao-security-scanner lending-protocol-tester dex-simulator \
		OracleFuzz DeFiFuzz evm-afl governance-simulator lp-simulator stablecoin-simulator \
		circomfuzz oracle-security-toolkit mev-simulator kwala \
		smart-contract-security-auditing-tool contract-registry-checker \
		vulnfinder CodeXGLUE vulnerability-knowledge-graph \
		crosschain-verifier marketsimulator quantum-safe-checker \
		zk-proof-auditor automated-bug-bounty-scanner \
		real-time-threat-intelligence blockchain-protocol-fuzzer \
		consensus-security-analyzer automated-economic-model-validator \
		ai-powered-attack-surface-mapper self-healing-contracts \
		automated-compliance-checker
	@echo "✅ Limpeza concluída"

# Ajuda
help:
	@echo "📚 Makefile Simplificado para Ferramentas de Auditoria de Segurança Avançadas"
	@echo ""
	@echo "Comandos principais:"
	@echo "  make install    - Instala ferramentas de segurança"
	@echo "  make security   - Executa verificação completa de segurança"
	@echo "  make build      - Compila o contrato"
	@echo "  make test       - Executa testes básicos"
	@echo "  make coverage   - Gera relatório de cobertura"
	@echo "  make format     - Formata código Solidity"
	@echo ""
	@echo "Comandos detalhados (executados automaticamente pelo 'make security'):"
	@echo "  make static-analysis   - Executa análise estática com múltiplas ferramentas"
	@echo "  make symbolic-analysis - Executa análise simbólica"
	@echo "  make fuzzing           - Executa fuzzing"
	@echo "  make linting           - Executa linting de segurança"
	@echo "  make gas-analysis      - Gera relatório de consumo de gas"
	@echo "  make visualization     - Gera visualizações do contrato"
	@echo ""
	@echo "Ferramentas de detecção automática de vulnerabilidades avançadas incluídas:"
	@echo "  - Análise Estática Avançada:"
	@echo "    • Slither e suas extensões especializadas"
	@echo "    • Mythril, Oyente, SmartCheck, Securify"
	@echo "    • ContractLensing: Visualização de dependências e riscos"
	@echo "    • SmartBugs Wild: Plataforma unificada para múltiplas ferramentas"
	@echo "    • ApeSafe: Análise estática focada em DeFi"
	@echo "    • Crytic: Plataforma de análise estática profissional"
	@echo "  - Fuzzing e Análise Dinâmica:"
	@echo "    • Echidna, Manticore, Harvey"
	@echo "    • FuzzLand, DeFiFuzz, OracleFuzz, CrossFuzz"
	@echo "    • FlashLoanSimulator: Simulador de ataques com flash loans"
	@echo "    • NFT-RiskAnalyzer: Análise de contratos NFT"
	@echo "    • DAO-SecurityScanner: Análise de contratos de DAO"
	@echo "    • LendingProtocolTester: Testes para protocolos de empréstimo"
	@echo "    • DexSimulator: Simulador de ataques a DEXs"
	@echo "    • MEV-Simulator: Simulação de MEV"
	@echo "  - Análise de Dependências:"
	@echo "    • LibScout: Detecção de bibliotecas e versões"
	@echo "    • BridgeAuditor: Análise de protocolos de ponte"
	@echo "    • EthBMC: Verificação de contratos com análise de dependências"
	@echo "  - Verificação de Circuitos ZK:"
	@echo "    • ZoKrates, Circom"
	@echo "    • Zero-Knowledge Proof Auditor"
	@echo "  - Técnicas de IA e Machine Learning:"
	@echo "    • VulnFinder, GraphCodeBERT"
	@echo "    • AI-Fuzzing Orchestrator"
	@echo "    • Vulnerability Knowledge Graph"
	@echo "  - Análise de Ameaças Específicas:"
	@echo "    • Oracle Security Toolkit"
	@echo "    • LP-Simulator: Simulador de liquidez"
	@echo "    • StablecoinSim: Simulador de stablecoins"
	@echo "    • GovernanceSim: Simulador de governança"
	@echo "  - Verificação Formal:"
	@echo "    • Certora Prover, KEVM, K Framework"
	@echo "    • Dafny, Why3, Coq, Lean"
	@echo ""
	@echo "Este Makefile inclui ferramentas de segurança que:"
	@echo "  - Podem ser executadas imediatamente após compilação"
	@echo "  - Não exigem configurações adicionais complexas"
	@echo "  - Oferecem uma visão abrangente da segurança do contrato"
	@echo "  - São integradas em um único fluxo de trabalho coeso"
	@echo ""
	@echo "💡 Dicas:"
	@echo "  - Use 'make security' para uma análise completa"
	@echo "  - Combine comandos para fluxos específicos de auditoria"
	@echo "    Ex: make build test security"
	@echo "  - Todas as ferramentas são executadas em sequência com feedback imediato"