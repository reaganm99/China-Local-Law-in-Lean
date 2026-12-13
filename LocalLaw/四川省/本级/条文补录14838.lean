import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十九条（节选）　未经供水单位同意，任何单位和个人不得在村镇公共供水管道上连接取水设施。
并列主体的禁止行为
-/
def check_1bf635de57c3_29 : Rule :=
  ⟨"未经供水单位同意，任何单位和个人", [.unit, .individual], .ban, "在村镇公共供水管道上连接取水设施"⟩
theorem rule_1bf635de57c3_29 (e : Evidence) :
    assess check_1bf635de57c3_29 e = judge check_1bf635de57c3_29.mode .yes ↔ e.applied check_1bf635de57c3_29.context = .yes ∧
      (∃ c ∈ check_1bf635de57c3_29.categories, e.identity c = .yes) ∧ e.observed check_1bf635de57c3_29.action = .yes :=
  observed_iff check_1bf635de57c3_29 e
example : tests check_1bf635de57c3_29 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
