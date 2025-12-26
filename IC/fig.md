```mermaid
flowchart LR
    subgraph IF[取指阶段 IF]
      PC[程序计数器 \n PC]
      IMEM[指令存储器接口]
      Handshake1[valid/allowin]
    end
    subgraph ID[译码阶段 ID]
      Decoder[指令译码/寄存器读]
      RegFile[通用寄存器组]
      Handshake2[valid/allowin]
    end
    subgraph EX[执行阶段 EX]
      ALU[算术逻辑单元 ALU]
      Handshake3[valid/allowin]
    end
    subgraph MEM[访存阶段 MEM]
      DMEM[数据存储器接口]
      Handshake4[valid/allowin]
    end
    subgraph WB[写回阶段 WB]
      WriteBack[寄存器写回]
    end

    PC --> IMEM
    IMEM -- 指令/数据, 控制信号, valid/allowin --> Decoder
    Decoder -- 操作数, 控制信号, valid/allowin --> ALU
    ALU -- 结果, 控制信号, valid/allowin --> DMEM
    DMEM -- 数据, 控制信号, valid/allowin --> WriteBack
    WriteBack -.-> RegFile

    Handshake1 -.->|控制冒险,暂停| IF
    Handshake2 -.->|处理冒险| ID
    Handshake3 -.->|动态阻塞| EX
    Handshake4 -.->|多周期处理| MEM

    IMEM -.->|哈佛结构: 指令接口| IF
    DMEM -.->|哈佛结构: 数据接口| MEM
```