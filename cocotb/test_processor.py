
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer


@cocotb.test()
async def test_add_instruction(dut):

    # Start the processor clock
    clock = Clock(dut.clk, 10, unit="ns")
    cocotb.start_soon(clock.start())

    # Apply reset
    dut.rst.value = 1

    # Initialize registers
    dut.dp.rf.registers[0].value = 5
    dut.dp.rf.registers[1].value = 10

    # Load ADD instruction into instruction memory
    dut.fetch.imem.memory[0].value = 0b00000100

    # Wait for two clock edges during reset
    for _ in range(2):
        await RisingEdge(dut.clk)

    await Timer(1, unit="ns")
    dut.rst.value = 0

    # Execute one instruction
    for _ in range(4):
        await RisingEdge(dut.clk)

    await Timer(1, unit="ns")

    # Read internal register values
    r0 = int(dut.dp.rf.registers[0].value)
    r1 = int(dut.dp.rf.registers[1].value)

    dut._log.info(f"R0 = {r0}")
    dut._log.info(f"R1 = {r1}")

    # Verify the results
    assert r0 == 15, f"Expected R0 = 15, got {r0}"
    assert r1 == 10, f"Expected R1 = 10, got {r1}"
