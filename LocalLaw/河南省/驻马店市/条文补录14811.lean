import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十条（节选）　任何单位和个人不得在中小学校、幼儿园或者中小学校、幼儿园预留用地内建造与教学无关的建（构）筑物及其他设施。
并列主体的禁止行为
-/
def check_2e9d104412a2_30 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "在中小学校、幼儿园或者中小学校、幼儿园预留用地内建造与教学无关的建（构）筑物及其他设施"⟩
theorem rule_2e9d104412a2_30 (e : Evidence) :
    assess check_2e9d104412a2_30 e = judge check_2e9d104412a2_30.mode .yes ↔ e.applied check_2e9d104412a2_30.context = .yes ∧
      (∃ c ∈ check_2e9d104412a2_30.categories, e.identity c = .yes) ∧ e.observed check_2e9d104412a2_30.action = .yes :=
  observed_iff check_2e9d104412a2_30 e
example : tests check_2e9d104412a2_30 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
