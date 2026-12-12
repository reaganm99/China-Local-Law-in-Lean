import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十二条（节选）　城市供水设施使用的设备、管材和器具，应当符合国家、行业或者地方的相关技术标准和规范。
符合要求核对
-/
def check_1483ca679844_12 : Rule := ⟨"城市供水设施使用的设备、管材和器具，", none, .matchRule, "国家、行业或者地方的相关技术标准和规范",
    "国家、行业或者地方的相关技术标准和规范", [], none⟩
theorem rule_1483ca679844_12 (e : Evidence) :
    review check_1483ca679844_12 e = .unmet ↔ gap check_1483ca679844_12 e :=
  gap_iff check_1483ca679844_12 e
example : tests check_1483ca679844_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第十三条（节选）　用户自主设计、施工、安装和运行管理的用电装置，应当符合国家标准或者电力行业标准。
符合要求核对
-/
def check_a2babab9d3f5_13 : Rule := ⟨"用户自主设计、施工、安装和运行管理的用电装置，", none, .matchRule, "国家标准或者电力行业标准",
    "国家标准或者电力行业标准", [], none⟩
theorem rule_a2babab9d3f5_13 (e : Evidence) :
    review check_a2babab9d3f5_13 e = .unmet ↔ gap check_a2babab9d3f5_13 e :=
  gap_iff check_a2babab9d3f5_13 e
example : tests check_a2babab9d3f5_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
