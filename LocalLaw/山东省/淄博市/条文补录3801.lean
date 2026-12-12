import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第四条（节选）　人防工程建设，应当遵循统一规划、量力而行、平战结合、质量第一的原则。
原则适用核对
-/
def check_be37a6e5850b_4 : Rule := ⟨"人防工程建设，", none, .principle, "统一规划、量力而行、平战结合、质量第一的原则",
    "统一规划、量力而行、平战结合、质量第一的原则", [], none⟩
theorem rule_be37a6e5850b_4 (e : Evidence) :
    review check_be37a6e5850b_4 e = .unmet ↔ gap check_be37a6e5850b_4 e :=
  gap_iff check_be37a6e5850b_4 e
example : tests check_be37a6e5850b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第十六条（节选）　人防工程建设应当符合国家规定的建设程序、设计标准、防护标准和质量标准。
符合要求核对
-/
def check_be37a6e5850b_16 : Rule := ⟨"人防工程建设", none, .matchRule, "国家规定的建设程序、设计标准、防护标准和质量标准",
    "国家规定的建设程序、设计标准、防护标准和质量标准", [], none⟩
theorem rule_be37a6e5850b_16 (e : Evidence) :
    review check_be37a6e5850b_16 e = .unmet ↔ gap check_be37a6e5850b_16 e :=
  gap_iff check_be37a6e5850b_16 e
example : tests check_be37a6e5850b_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第四条（节选）　信息化发展应当遵循统筹规划、资源共享、深化应用、注重效益、安全可靠的原则。
原则适用核对
-/
def check_a29dac7b1305_4 : Rule := ⟨"信息化发展", none, .principle, "统筹规划、资源共享、深化应用、注重效益、安全可靠的原则",
    "统筹规划", ["资源共享", "深化应用", "注重效益", "安全可靠"], none⟩
theorem rule_a29dac7b1305_4 (e : Evidence) :
    review check_a29dac7b1305_4 e = .unmet ↔ gap check_a29dac7b1305_4 e :=
  gap_iff check_a29dac7b1305_4 e
example : tests check_a29dac7b1305_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十八条（节选）　勘测规划、建设工程、文物古迹保护工程和建设基础资料档案，应当按照本行业档案管理规定收集、整理、保管和利用；
依规办理核对
-/
def check_acc2d22a4989_28 : Rule := ⟨"勘测规划、建设工程、文物古迹保护工程和建设基础资料档案，", none, .applyRule, "本行业档案管理规定",
    "本行业档案管理规定", [], some "收集、整理、保管和利用"⟩
theorem rule_acc2d22a4989_28 (e : Evidence) :
    review check_acc2d22a4989_28 e = .unmet ↔ gap check_acc2d22a4989_28 e :=
  gap_iff check_acc2d22a4989_28 e
example : tests check_acc2d22a4989_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第四条（节选）　水源地保护应当坚持安全第一、预防为主、防治结合的原则。
原则适用核对
-/
def check_9e3a5f471a41_4 : Rule := ⟨"水源地保护", none, .principle, "安全第一、预防为主、防治结合的原则",
    "安全第一、预防为主、防治结合的原则", [], none⟩
theorem rule_9e3a5f471a41_4 (e : Evidence) :
    review check_9e3a5f471a41_4 e = .unmet ↔ gap check_9e3a5f471a41_4 e :=
  gap_iff check_9e3a5f471a41_4 e
example : tests check_9e3a5f471a41_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三条（节选）　居家养老服务应当坚持政府主导、社会参与、家庭尽责、市场运作、保障基本的原则。
原则适用核对
-/
def check_027ede070cb1_3 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、社会参与、家庭尽责、市场运作、保障基本的原则",
    "政府主导、社会参与、家庭尽责、市场运作、保障基本的原则", [], none⟩
theorem rule_027ede070cb1_3 (e : Evidence) :
    review check_027ede070cb1_3 e = .unmet ↔ gap check_027ede070cb1_3 e :=
  gap_iff check_027ede070cb1_3 e
example : tests check_027ede070cb1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第五条（节选）　志愿服务应当遵循合法、自愿、无偿、平等、诚信的原则。
原则适用核对
-/
def check_f9c9473f78d8_5 : Rule := ⟨"志愿服务", none, .principle, "合法、自愿、无偿、平等、诚信的原则",
    "合法、自愿、无偿、平等、诚信的原则", [], none⟩
theorem rule_f9c9473f78d8_5 (e : Evidence) :
    review check_f9c9473f78d8_5 e = .unmet ↔ gap check_f9c9473f78d8_5 e :=
  gap_iff check_f9c9473f78d8_5 e
example : tests check_f9c9473f78d8_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二条（节选）　在本市行政区域内从事林木保护管理和开发利用等活动，应当遵守本规定。
遵守执行核对
-/
def check_bba5986f57b5_2 : Rule := ⟨"在本市行政区域内从事林木保护管理和开发利用等活动，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_bba5986f57b5_2 (e : Evidence) :
    review check_bba5986f57b5_2 e = .unmet ↔ gap check_bba5986f57b5_2 e :=
  gap_iff check_bba5986f57b5_2 e
example : tests check_bba5986f57b5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二条（节选）　在本市行政区域内开展水土保持工作以及从事可能造成水土流失的自然资源开发利用、生产建设和其他活动，应当遵守本条例。
遵守执行核对
-/
def check_24f50eb6686a_2 : Rule := ⟨"在本市行政区域内开展水土保持工作以及从事可能造成水土流失的自然资源开发利用、生产建设和其他活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_24f50eb6686a_2 (e : Evidence) :
    review check_24f50eb6686a_2 e = .unmet ↔ gap check_24f50eb6686a_2 e :=
  gap_iff check_24f50eb6686a_2 e
example : tests check_24f50eb6686a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十九条（节选）　盛装生猪产品的容器和切割工具，应当符合卫生要求。
符合要求核对
-/
def check_6c90f1998add_19 : Rule := ⟨"盛装生猪产品的容器和切割工具，", none, .matchRule, "卫生要求",
    "卫生要求", [], none⟩
theorem rule_6c90f1998add_19 (e : Evidence) :
    review check_6c90f1998add_19 e = .unmet ↔ gap check_6c90f1998add_19 e :=
  gap_iff check_6c90f1998add_19 e
example : tests check_6c90f1998add_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_67190466cbb5_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_67190466cbb5_3 (e : Evidence) :
    review check_67190466cbb5_3 e = .unmet ↔ gap check_67190466cbb5_3 e :=
  gap_iff check_67190466cbb5_3 e
example : tests check_67190466cbb5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第五条（节选）　发展改革、教育、科技、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、商务、行政审批服务、市场监督管理等部门，应当按照各自职责和本条例规定，做好陶瓷琉璃产业发展相关工作。
依规办理核对
-/
def check_d51f1da6bd51_5 : Rule := ⟨"发展改革、教育、科技、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、商务、行政审批服务、市场监督管理等部门，", none, .applyRule, "各自职责和本条例规定",
    "各自职责和本条例规定", [], some "做好陶瓷琉璃产业发展相关工作"⟩
theorem rule_d51f1da6bd51_5 (e : Evidence) :
    review check_d51f1da6bd51_5 e = .unmet ↔ gap check_d51f1da6bd51_5 e :=
  gap_iff check_d51f1da6bd51_5 e
example : tests check_d51f1da6bd51_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
