import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第十八条（节选）　引黄干渠管理机构应当及时清淤，
履行时间限定核对
-/
def check_84f50167c1c4_18 : Rule :=
  ⟨"引黄干渠管理机构应当", "清淤", .timely, none⟩
theorem rule_84f50167c1c4_18 (e : Evidence) :
    review check_84f50167c1c4_18 e = .met ↔ fulfilled check_84f50167c1c4_18 e :=
  met_iff check_84f50167c1c4_18 e
example : tests check_84f50167c1c4_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第七条（节选）　任何组织或者个人有权对危害扒鸡保护与发展的行为进行投诉、举报，相关部门应当及时处理。
履行时间限定核对
-/
def check_5203a01d21d4_7 : Rule :=
  ⟨"任何组织或者个人有权对危害扒鸡保护与发展的行为进行投诉、举报，相关部门应当", "处理", .timely, none⟩
theorem rule_5203a01d21d4_7 (e : Evidence) :
    review check_5203a01d21d4_7 e = .met ↔ fulfilled check_5203a01d21d4_7 e :=
  met_iff check_5203a01d21d4_7 e
example : tests check_5203a01d21d4_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
