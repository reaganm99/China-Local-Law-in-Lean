import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第八条（节选）　任何单位和个人对违反本条例的行为，均可以检举和控告。
并列主体的可选行为
-/
def check_f0669015943f_8 : Rule :=
  ⟨"任何单位和个人对违反本条例的行为，均", [.unit, .individual], .option, "检举和控告"⟩
theorem rule_f0669015943f_8 (e : Evidence) :
    assess check_f0669015943f_8 e = judge check_f0669015943f_8.mode .yes ↔ e.applied check_f0669015943f_8.context = .yes ∧
      (∃ c ∈ check_f0669015943f_8.categories, e.identity c = .yes) ∧ e.observed check_f0669015943f_8.action = .yes :=
  observed_iff check_f0669015943f_8 e
example : tests check_f0669015943f_8 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

end LocalLaw.Supplement
