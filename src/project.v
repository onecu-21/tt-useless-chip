`default_nettype none
// SPDX-License-Identifier: Apache-2.0
// 버튼 ui_in[0], UART TX uo_out[0] (115200 8N1, clk 10MHz)
module tt_um_onecu21_gacha_intel (
    input  wire [7:0] ui_in,  output wire [7:0] uo_out,
    input  wire [7:0] uio_in, output wire [7:0] uio_out, output wire [7:0] uio_oe,
    input  wire ena, input wire clk, input wire rst_n);

  localparam DIV = 87;        // 10MHz / 115200
  localparam DB  = 17;        // 디바운스 카운터 폭

  reg [15:0] lfsr;            // 난수
  reg [DB-1:0] tick;          // 디바운스 (약 13ms)
  reg [1:0] sync;
  reg btn, btn_d, busy;
  reg [5:0] idx;
  reg [3:0] bitn;
  reg [6:0] baud;
  reg [9:0] sh;

  // msg 0~3: 당첨 문구, 4: 꽝
  function [7:0] rom(input [2:0] m, input [5:0] i);
    reg [8*54-1:0] s;
    begin
      case (m)
        3'd0: s = "Holy: 37.388,-121.964 Heresy: 37.383,-121.970       \015\n";
        3'd1: s = "Itanium the GOAT                                    \015\n";
        3'd2: s = "RISC? No thanks...                                  \015\n";
        3'd3: s = "I use Arch, btw.                                    \015\n";
        default: s = "Wish I was 18A.                                     \015\n";
      endcase
      rom = s[8*(53-i) +: 8];
    end
  endfunction

  reg [2:0] msg;
  wire [2:0] next_msg = lfsr[0] ? {1'b0, lfsr[5:4]} : 3'd4;

  wire press = btn & ~btn_d;

  always @(posedge clk) begin
    if (!rst_n) begin
      lfsr <= 16'hACE1; tick <= 0; sync <= 0; btn <= 0; btn_d <= 0;
      busy <= 0; msg <= 4; idx <= 0; bitn <= 0; baud <= 0; sh <= 10'h3FF;
    end else begin
      lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
      tick <= tick + 1'b1;
      sync <= {sync[0], ui_in[0]};
      if (&tick) btn <= sync[1];
      btn_d <= btn;
      if (!busy) begin
        if (press) begin
          msg <= next_msg;             // 당첨 문구 각 1/8, 꽝 1/2
          busy <= 1; idx <= 0; bitn <= 0; baud <= 0;
          sh <= {1'b1, rom(next_msg, 6'd0), 1'b0};
        end
      end else if (baud == DIV-1) begin
        baud <= 0;
        if (bitn == 9) begin
          bitn <= 0;
          if (idx == 53) begin busy <= 0; sh <= 10'h3FF; end
          else begin idx <= idx + 1'b1; sh <= {1'b1, rom(msg, idx + 6'd1), 1'b0}; end
        end else begin
          bitn <= bitn + 1'b1; sh <= {1'b1, sh[9:1]};
        end
      end else baud <= baud + 1'b1;
    end
  end

  assign uo_out  = {5'b0, msg != 3'd4, busy, sh[0]};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;
  wire _unused = &{ena, uio_in, ui_in[7:1]};
endmodule
