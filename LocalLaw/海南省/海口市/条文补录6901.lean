import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第十九条（节选）　在城市绿线范围内，任何单位和个人不得擅自进行拦河截溪，
擅自行为禁止核对
-/
def check_478a8727bc8a_19 : Rule :=
  ⟨"在城市绿线范围内，任何单位和个人不得擅自", "", none, true, "进行拦河截溪"⟩
theorem rule_478a8727bc8a_19 (e : Evidence) :
    review check_478a8727bc8a_19 e = .triggered ↔ triggered check_478a8727bc8a_19 e :=
  triggered_iff check_478a8727bc8a_19 e
example : tests check_478a8727bc8a_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
