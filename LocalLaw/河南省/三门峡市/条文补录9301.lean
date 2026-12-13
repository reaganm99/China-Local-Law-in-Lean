import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十九条（节选）　县（市）、区人民政府古树名木主管部门应当根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，并按照下列规定开展巡查：（一）名木和实行一级保护的古树每季度至少巡查一次；（二）实行二级保护的古树每半年至少巡查一次；（三）实行三级保护的古树每年至少巡查一次。
按项核对办理要求
-/
def check_14725648f1b8_19 : Rule :=
  ⟨"县（市）、区人民政府古树名木主管部门应当根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，并按照下列规定开展巡查：", .duty, ["名木和实行一级保护的古树每季度至少巡查一次", "实行二级保护的古树每半年至少巡查一次", "实行三级保护的古树每年至少巡查一次"]⟩
theorem rule_14725648f1b8_19 (i : Nat) (e : Evidence) :
    review check_14725648f1b8_19 i e = positive check_14725648f1b8_19.mode ↔
    e.scope check_14725648f1b8_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14725648f1b8_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14725648f1b8_19 i e
example : tests check_14725648f1b8_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
