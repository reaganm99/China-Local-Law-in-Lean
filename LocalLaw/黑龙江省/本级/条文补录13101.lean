import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十三条（节选）　个人和单位有权制止或向爱国卫生运动委员会举报违反本条例的行为。
并列主体的权利行使
-/
def check_7ef417de5629_23 : Rule :=
  ⟨"个人和单位", [.individual, .unit], .right, "制止或向爱国卫生运动委员会举报违反本条例的行为"⟩
theorem rule_7ef417de5629_23 (e : Evidence) :
    assess check_7ef417de5629_23 e = judge check_7ef417de5629_23.mode .yes ↔ e.applied check_7ef417de5629_23.context = .yes ∧
      (∃ c ∈ check_7ef417de5629_23.categories, e.identity c = .yes) ∧ e.observed check_7ef417de5629_23.action = .yes :=
  observed_iff check_7ef417de5629_23 e
example : tests check_7ef417de5629_23 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
