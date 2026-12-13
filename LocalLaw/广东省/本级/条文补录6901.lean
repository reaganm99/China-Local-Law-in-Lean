import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第二十二条（节选）　通信、广播电视等线路不得擅自搭挂架空电力线路杆塔。
擅自行为禁止核对
-/
def check_ee428110763c_22 : Rule :=
  ⟨"通信、广播电视等线路不得擅自", "", none, true, "搭挂架空电力线路杆塔"⟩
theorem rule_ee428110763c_22 (e : Evidence) :
    review check_ee428110763c_22 e = .triggered ↔ triggered check_ee428110763c_22 e :=
  triggered_iff check_ee428110763c_22 e
example : tests check_ee428110763c_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十一条（节选）　需从省外购进的盐产品由省盐业行政主管部门根据国家下达的计划进行统一调运，其他单位和个人不得擅自从省外购买、调运。
擅自行为禁止核对
-/
def check_c7a0b5ac66f3_21 : Rule :=
  ⟨"需从省外购进的盐产品由省盐业行政主管部门根据国家下达的计划进行统一调运，其他单位和个人不得擅自", "", none, true, "从省外购买、调运"⟩
theorem rule_c7a0b5ac66f3_21 (e : Evidence) :
    review check_c7a0b5ac66f3_21 e = .triggered ↔ triggered check_c7a0b5ac66f3_21 e :=
  triggered_iff check_c7a0b5ac66f3_21 e
example : tests check_c7a0b5ac66f3_21 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
