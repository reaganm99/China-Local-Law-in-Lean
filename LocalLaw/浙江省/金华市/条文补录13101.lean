import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第八条（节选）　未经登记，任何单位和个人不得在重点管理区饲养犬只。
并列主体的禁止行为
-/
def check_4b009fa80391_8 : Rule :=
  ⟨"未经登记，任何单位和个人", [.unit, .individual], .ban, "在重点管理区饲养犬只"⟩
theorem rule_4b009fa80391_8 (e : Evidence) :
    assess check_4b009fa80391_8 e = judge check_4b009fa80391_8.mode .yes ↔ e.applied check_4b009fa80391_8.context = .yes ∧
      (∃ c ∈ check_4b009fa80391_8.categories, e.identity c = .yes) ∧ e.observed check_4b009fa80391_8.action = .yes :=
  observed_iff check_4b009fa80391_8 e
example : tests check_4b009fa80391_8 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
