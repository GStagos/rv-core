# Define source directories
ROOT_DIR = C:/Users/gstag/rv-core
SRC_DIR  = ${ROOT_DIR}/src
TB_DIR   = ${ROOT_DIR}/tb

# Define output directory for compiled libraries
WORK	 = ${ROOT_DIR}/work

# List System Verilog source files
SV_SRC	 = ${wildcard ${SRC_DIR}/*.sv}
TB 		 = ${TB_DIR}/tb.sv

# Top-level entity for simulation
TOP      = tb

# Default target
all: log

# Clean target
clean:
	@echo "Cleaning up..."
	rm -rf ${WORK} transcript vsim.wlf

# Compile target
compile: ${WORK}
${WORK}:
	@echo "Compiling design files..."
	vlib ${WORK}
	vlog -work ${WORK} ${SV_SRC} ${TB}

# Simulate target
# Log mode
log: compile
	@echo "Running simulation..."
	vsim -c -do "run -all" ${WORK}.${TOP}
# GUI mode
gui: compile
	@echo "Running simulation..."
	vsim -do "run -all" ${WORK}.${TOP}

.PHONY: clean compile log gui