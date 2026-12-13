import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第六十条（节选）　收费道口不得擅自关闭。
擅自行为禁止核对
-/
def check_e1ae4f51926f_60 : Rule :=
  ⟨"收费道口不得擅自", "", none, true, "关闭"⟩
theorem rule_e1ae4f51926f_60 (e : Evidence) :
    review check_e1ae4f51926f_60 e = .triggered ↔ triggered check_e1ae4f51926f_60 e :=
  triggered_iff check_e1ae4f51926f_60 e
example : tests check_e1ae4f51926f_60 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十六条（节选）　平山、达山和车牛山三个岛屿周围四海里范围为海珍品保护区，未经省人民政府渔业渔政主管部门批准，任何单位和个人均不得进入该水域从事养殖和采捕。
明示同意或批准门槛核对
-/
def check_9467bd115ba2_26 : Rule :=
  ⟨"平山、达山和车牛山三个岛屿周围四海里范围为海珍品保护区，未经省人民政府渔业渔政主管部门批准，任何单位和个人均不得", "省人民政府渔业渔政主管部门", (some .approval), false, "进入该水域从事养殖和采捕"⟩
theorem rule_9467bd115ba2_26 (e : Evidence) :
    review check_9467bd115ba2_26 e = .triggered ↔ triggered check_9467bd115ba2_26 e :=
  triggered_iff check_9467bd115ba2_26 e
example : tests check_9467bd115ba2_26 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
