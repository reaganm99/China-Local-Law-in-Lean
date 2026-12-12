import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十条（节选）　露天煤矿采煤作业、排土场占地、矿坑水疏排等应当符合相关设计规范要求。
符合要求核对
-/
def check_57ba10c74ad3_20 : Rule := ⟨"露天煤矿采煤作业、排土场占地、矿坑水疏排等", none, .matchRule, "相关设计规范要求",
    "相关设计规范要求", [], none⟩
theorem rule_57ba10c74ad3_20 (e : Evidence) :
    review check_57ba10c74ad3_20 e = .unmet ↔ gap check_57ba10c74ad3_20 e :=
  gap_iff check_57ba10c74ad3_20 e
example : tests check_57ba10c74ad3_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
