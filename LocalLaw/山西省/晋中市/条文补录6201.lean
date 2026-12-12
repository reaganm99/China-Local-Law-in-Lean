import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十三条（节选）　任何组织或者个人有权对危害平遥牛肉保护与发展的行为进行投诉、举报，相关部门应当及时处理。
履行时间限定核对
-/
def check_57375bba726f_23 : Rule :=
  ⟨"任何组织或者个人有权对危害平遥牛肉保护与发展的行为进行投诉、举报，相关部门应当", "处理", .timely, none⟩
theorem rule_57375bba726f_23 (e : Evidence) :
    review check_57375bba726f_23 e = .met ↔ fulfilled check_57375bba726f_23 e :=
  met_iff check_57375bba726f_23 e
example : tests check_57375bba726f_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
