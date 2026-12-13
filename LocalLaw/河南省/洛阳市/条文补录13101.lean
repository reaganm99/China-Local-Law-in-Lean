import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第七条（节选）　任何单位和个人都有权制止、投诉和举报损害城市绿化的行为。
并列主体的权利行使
-/
def check_c00ed16539d1_7 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "制止、投诉和举报损害城市绿化的行为"⟩
theorem rule_c00ed16539d1_7 (e : Evidence) :
    assess check_c00ed16539d1_7 e = judge check_c00ed16539d1_7.mode .yes ↔ e.applied check_c00ed16539d1_7.context = .yes ∧
      (∃ c ∈ check_c00ed16539d1_7.categories, e.identity c = .yes) ∧ e.observed check_c00ed16539d1_7.action = .yes :=
  observed_iff check_c00ed16539d1_7 e
example : tests check_c00ed16539d1_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
