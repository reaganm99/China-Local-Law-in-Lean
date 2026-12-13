import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第十八条（节选）　陈述人应当在听证机构规定的时间内向听证机构提交书面陈述材料，并按时参加听证会，
明示并列义务同案核对
-/
def check_273e78f1c4f8_18 : Rule :=
  ⟨"陈述人应当", "在听证机构规定的时间内向听证机构提交书面陈述材料", "按时参加听证会"⟩
theorem rule_273e78f1c4f8_18 (e : Evidence) :
    review check_273e78f1c4f8_18 e = .both ↔ e.scope = .yes ∧ e.record check_273e78f1c4f8_18.first = .yes ∧
    e.record check_273e78f1c4f8_18.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_273e78f1c4f8_18 e
example : tests check_273e78f1c4f8_18 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
