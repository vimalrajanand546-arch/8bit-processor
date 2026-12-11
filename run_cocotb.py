
from pathlib import Path
from cocotb_tools.runner import get_runner

# Project directory
project_dir = Path(__file__).resolve().parent

# Select Icarus Verilog
runner = get_runner("icarus")

# Collect all Verilog source files
sources = list((project_dir / "src").glob("*.v"))

# Compile the processor
runner.build(
    sources=sources,
    hdl_toplevel="processor",
    build_dir=project_dir / "sim_build",
    build_args=["-g2012"],
    always=True,
)

# Run the Cocotb test
runner.test(
    hdl_toplevel="processor",
    test_module="test_processor",
    test_dir=project_dir / "cocotb",
)
