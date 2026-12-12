import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第三条（节选）　物业管理应当遵循党建引领、业主自治、协商共建、专业服务与依法监管相结合的原则。
原则适用核对
-/
def check_f884e4c798b8_3 : Rule := ⟨"物业管理", none, .principle, "党建引领、业主自治、协商共建、专业服务与依法监管相结合的原则",
    "党建引领、业主自治、协商共建、专业服务与依法监管相结合的原则", [], none⟩
theorem rule_f884e4c798b8_3 (e : Evidence) :
    review check_f884e4c798b8_3 e = .unmet ↔ gap check_f884e4c798b8_3 e :=
  gap_iff check_f884e4c798b8_3 e
example : tests check_f884e4c798b8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十七条（节选）　业主委员会委员应当符合法律法规规定的条件。
符合要求核对
-/
def check_f884e4c798b8_17 : Rule := ⟨"业主委员会委员", none, .matchRule, "法律法规规定的条件",
    "法律法规规定的条件", [], none⟩
theorem rule_f884e4c798b8_17 (e : Evidence) :
    review check_f884e4c798b8_17 e = .unmet ↔ gap check_f884e4c798b8_17 e :=
  gap_iff check_f884e4c798b8_17 e
example : tests check_f884e4c798b8_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
