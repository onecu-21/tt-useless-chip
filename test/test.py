# SPDX-License-Identifier: Apache-2.0
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge

DIV = 87
LINES = ["Holy: 37.388,-121.964 Heresy: 37.383,-121.970", "Itanium the GOAT", "RISC? No thanks...",
         "I use Arch, btw.", "Wish I was 18A."]


def tx(dut):
    return int(dut.uo_out.value) & 1


async def read_line(dut):
    out = ""
    for _ in range(54):
        if tx(dut):
            await FallingEdge(dut.clk)
            while tx(dut):
                await FallingEdge(dut.clk)
        await ClockCycles(dut.clk, DIV + DIV // 2, rising=False)
        byte = 0
        for i in range(8):
            byte |= tx(dut) << i
            await ClockCycles(dut.clk, DIV, rising=False)
        assert tx(dut) == 1, "bad stop bit"
        out += chr(byte)
    return out


@cocotb.test()
async def test_project(dut):
    cocotb.start_soon(Clock(dut.clk, 100, unit="ns").start())
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 10)
    assert tx(dut) == 1

    for _ in range(8):
        reader = cocotb.start_soon(read_line(dut))
        dut.ui_in.value = 1
        await ClockCycles(dut.clk, 140000)   # longer than one debounce tick
        dut.ui_in.value = 0
        line = await reader
        dut._log.info(repr(line))
        assert line.endswith("\r\n")
        assert line.rstrip() in LINES
        await ClockCycles(dut.clk, 140000)
