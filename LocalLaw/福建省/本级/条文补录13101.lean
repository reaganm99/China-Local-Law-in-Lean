import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十一条（节选）　未经法定程序，任何单位和个人不得修改港口规划。
并列主体的禁止行为
-/
def check_5ab1fd097ab2_11 : Rule :=
  ⟨"未经法定程序，任何单位和个人", [.unit, .individual], .ban, "修改港口规划"⟩
theorem rule_5ab1fd097ab2_11 (e : Evidence) :
    assess check_5ab1fd097ab2_11 e = judge check_5ab1fd097ab2_11.mode .yes ↔ e.applied check_5ab1fd097ab2_11.context = .yes ∧
      (∃ c ∈ check_5ab1fd097ab2_11.categories, e.identity c = .yes) ∧ e.observed check_5ab1fd097ab2_11.action = .yes :=
  observed_iff check_5ab1fd097ab2_11 e
example : tests check_5ab1fd097ab2_11 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
