import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十条（节选）　经批准的市城市绿化规划、市城市绿地系统规划，任何单位和个人不得擅自变更。
并列主体的禁止行为
-/
def check_a6ecceefda9d_10 : Rule :=
  ⟨"经批准的市城市绿化规划、市城市绿地系统规划，任何单位和个人", [.unit, .individual], .ban, "擅自变更"⟩
theorem rule_a6ecceefda9d_10 (e : Evidence) :
    assess check_a6ecceefda9d_10 e = judge check_a6ecceefda9d_10.mode .yes ↔ e.applied check_a6ecceefda9d_10.context = .yes ∧
      (∃ c ∈ check_a6ecceefda9d_10.categories, e.identity c = .yes) ∧ e.observed check_a6ecceefda9d_10.action = .yes :=
  observed_iff check_a6ecceefda9d_10 e
example : tests check_a6ecceefda9d_10 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
