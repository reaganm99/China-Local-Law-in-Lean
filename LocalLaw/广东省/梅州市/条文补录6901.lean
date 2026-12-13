import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十三条（节选）　任何单位和个人不得擅自关闭、闲置、拆除农村生活垃圾处理设施、场所，
擅自行为禁止核对
-/
def check_cf4c0f4f1741_23 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "关闭、闲置、拆除农村生活垃圾处理设施、场所"⟩
theorem rule_cf4c0f4f1741_23 (e : Evidence) :
    review check_cf4c0f4f1741_23 e = .triggered ↔ triggered check_cf4c0f4f1741_23 e :=
  triggered_iff check_cf4c0f4f1741_23 e
example : tests check_cf4c0f4f1741_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
