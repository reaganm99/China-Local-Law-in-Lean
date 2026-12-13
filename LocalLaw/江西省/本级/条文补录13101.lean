import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第六条（节选）　任何单位和个人都有权检举和制止破坏风景名胜资源的行为，并负有保护风景名胜资源的义务。
并列主体的权利行使
-/
def check_f49e4e0b1b01_6 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "检举和制止破坏风景名胜资源的行为，并负有保护风景名胜资源的义务"⟩
theorem rule_f49e4e0b1b01_6 (e : Evidence) :
    assess check_f49e4e0b1b01_6 e = judge check_f49e4e0b1b01_6.mode .yes ↔ e.applied check_f49e4e0b1b01_6.context = .yes ∧
      (∃ c ∈ check_f49e4e0b1b01_6.categories, e.identity c = .yes) ∧ e.observed check_f49e4e0b1b01_6.action = .yes :=
  observed_iff check_f49e4e0b1b01_6 e
example : tests check_f49e4e0b1b01_6 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
