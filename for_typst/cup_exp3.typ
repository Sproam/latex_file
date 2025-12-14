#set text(font: ("STIX Two Text", "Noto Serif CJK SC"), lang: "zh", region: "cn", size: 12pt)
#set par(first-line-indent: (amount: 2em, all: true))
#set page(
  paper:"a4",
  margin: (
  top: 2.5cm,
  bottom: 2.5cm,
  left: 3cm,
  right:3cm
  )
)
#set list(indent: 2em)
#show heading: set block(above: 1.5em, below: 1.5em) 
#v(6em)
#align(center)[= #text(size:20pt)[实验3 $quad$ 单周期二十指令CPU设计]]

#align(center)[微电子科学与工程 $quad$ 谢嘉锐 $quad$ 23309166 ]
#v(0.5em)
#align(center)[2025年12月11日]
#set heading(
  numbering: "1.1",
)

= 实验目的
- 理解微处理器架构：掌握CPU核心模块（数据通路、控制器、存储器）及其协同工作方式

- 学习指令集设计：熟悉基本指令的编码格式、功能分类及控制信号生成

- 实现关键硬件模块：使用Verilog完成PC、ALU、寄存器堆、控制器等模块的电路代码编写

- 掌握功能验证方法：通过测试程序、仿真对比、波形调试等方式验证CPU功能正确性

- 完成从设计到验证的全流程：综合实现CPU系统，进行仿真与上板测试

= 实验内容

== 指令总结

本实验共涉及20条指令，涵盖算术运算（add.w、sub.w、slt、sltu）、逻辑运算（and、or、xor、nor）、移位操作（slli.w、srli.w、srai.w）、立即数操作（addi.w、lu12i.w）、访存指令（ld.w、st.w）以及控制流指令（b、bl、beq、bne、jirl）。

指令格式统一，分为三寄存器操作数、二寄存器操作数（含立即数）和分支跳转三类，编码结构清晰，便于译码。

== 整体框架
电路分为4个部分，数据通路、控制器、指令存储器和数据存储器。整体电路示意图如下：
// #figure(
//   image("示意图.png", width: 80%),
//   caption: [整体电路示意图]
// )
== 代码更改内容
1. `assign debug_wb_rf_we = {4{rf_we}};` debug_wb_rf_wen 拼写错误，改为 debug_wb_rf_we

2. `wire [31:0] final_result;` 未定义final_result变量，添加定义解决

3. `alu u_alu(
    .alu_op     (alu_op    ),
    .alu_src1   (alu_src1  ),
    .alu_src2   (alu_src2  ),
    .alu_result (alu_result)
    );`   alu_src1 参数错误，已更正

4. `assign gr_we = ~inst_st_w & ~inst_beq & ~inst_bne & ~inst_b;`  gr_we定义错误，去掉inst_bl项

+ `assign imm = src2_is_4 ? 32'h4 :
                 need_si20 ? {i20[19:0], 12'b0} :
                 need_ui5  ? rk :
  /*need_si12*/  {{20{i12[11]}}, i12[11:0]} ;` ui5设置错误，应为rk

+ `assign sll_result = alu_src1 << alu_src2[4:0]; ` sll_result 计算错误，应为逻辑左移，已更正

+ `assign or_result  = alu_src1 | alu_src2; ` or_result 计算错误，已更正

+ `assign sr64_result = {{32{op_sra & alu_src1[31]}}, alu_src1[31:0]} >> alu_src2[4:0];  assign sr_result = sr64_result[31:0];`   
alu_src2均应为alu_src_1，sr64_result位宽应为32，已更正

== 仿真和测试程序
通过get-trace项目生成golden-trace文件，并在vivado上进行仿真，得到结果如下：
// #figure(
//   image("仿真结果.png", width: 80%),
//   caption: [仿真测试结果图]
// )
// 上板验证结果如下，0x14表示十六进制下的20，说明20条指令均测试通过，完成了实验要求。
// #figure(
//   image("实测结果.jpg",width: 80%),
//   caption: [上板验证结果图],
// )

= 实验总结

本次实验成功实现了支持20条指令的单周期CPU。

1. *架构设计*：完成了数据通路与控制器的模块化设计，实现了算术、逻辑、移位、访存及跳转指令。
2. *调试修正*：修复了信号拼写、变量定义、ALU操作数及立即数选择等逻辑错误，确保了电路功能正确。
3. *验证通过*：通过Golden Trace仿真对比及上板测试，确认20条指令执行无误。
4. *心得*：深入理解了CPU指令执行流程，熟练了Verilog硬件设计与调试方法，为后续设计奠定基础。

