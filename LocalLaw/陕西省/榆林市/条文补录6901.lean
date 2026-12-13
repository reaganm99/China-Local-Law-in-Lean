import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十九条（节选）　无定河流域城镇污水处理设施维护运营单位不得擅自停运城镇污水处理设施，
擅自行为禁止核对
-/
def check_4454751c6179_39 : Rule :=
  ⟨"无定河流域城镇污水处理设施维护运营单位不得擅自", "", none, true, "停运城镇污水处理设施"⟩
theorem rule_4454751c6179_39 (e : Evidence) :
    review check_4454751c6179_39 e = .triggered ↔ triggered check_4454751c6179_39 e :=
  triggered_iff check_4454751c6179_39 e
example : tests check_4454751c6179_39 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
