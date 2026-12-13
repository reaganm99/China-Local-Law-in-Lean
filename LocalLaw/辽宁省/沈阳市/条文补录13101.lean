import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十三条（节选）　任何单位和个人都有权对危害或者损坏海绵城市设施的行为进行劝阻、制止，向市或者区、县（市）有关主管部门举报。
并列主体的权利行使
-/
def check_a94f6905ce35_23 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "对危害或者损坏海绵城市设施的行为进行劝阻、制止，向市或者区、县（市）有关主管部门举报"⟩
theorem rule_a94f6905ce35_23 (e : Evidence) :
    assess check_a94f6905ce35_23 e = judge check_a94f6905ce35_23.mode .yes ↔ e.applied check_a94f6905ce35_23.context = .yes ∧
      (∃ c ∈ check_a94f6905ce35_23.categories, e.identity c = .yes) ∧ e.observed check_a94f6905ce35_23.action = .yes :=
  observed_iff check_a94f6905ce35_23 e
example : tests check_a94f6905ce35_23 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十条（节选）　任何单位和个人不得故意拨打“120”电话提供虚假信息或者恶意呼叫。
并列主体的禁止行为
-/
def check_12142d42b192_10 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "故意拨打“120”电话提供虚假信息或者恶意呼叫"⟩
theorem rule_12142d42b192_10 (e : Evidence) :
    assess check_12142d42b192_10 e = judge check_12142d42b192_10.mode .yes ↔ e.applied check_12142d42b192_10.context = .yes ∧
      (∃ c ∈ check_12142d42b192_10.categories, e.identity c = .yes) ∧ e.observed check_12142d42b192_10.action = .yes :=
  observed_iff check_12142d42b192_10 e
example : tests check_12142d42b192_10 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
