import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第六条（节选）　气象台站的探测环境和场地、仪器、设施、标志等，任何单位和个人不得擅自移动、侵占和损毁。
擅自行为禁止核对
-/
def check_bedca01ab4e9_6 : Rule :=
  ⟨"气象台站的探测环境和场地、仪器、设施、标志等，任何单位和个人不得擅自", "", none, true, "移动、侵占和损毁"⟩
theorem rule_bedca01ab4e9_6 (e : Evidence) :
    review check_bedca01ab4e9_6 e = .triggered ↔ triggered check_bedca01ab4e9_6 e :=
  triggered_iff check_bedca01ab4e9_6 e
example : tests check_bedca01ab4e9_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第五条（节选）　烟叶收购计划由市人民政府计划管理部门根据国家计划下达，烟叶产区的区县（自治县）、乡（镇）人民政府对上级人民政府下达的烟叶收购计划，不得擅自变更。
擅自行为禁止核对
-/
def check_a833291cc530_5 : Rule :=
  ⟨"烟叶收购计划由市人民政府计划管理部门根据国家计划下达，烟叶产区的区县（自治县）、乡（镇）人民政府对上级人民政府下达的烟叶收购计划，不得擅自", "", none, true, "变更"⟩
theorem rule_a833291cc530_5 (e : Evidence) :
    review check_a833291cc530_5 e = .triggered ↔ triggered check_a833291cc530_5 e :=
  triggered_iff check_a833291cc530_5 e
example : tests check_a833291cc530_5 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十五条（节选）　未经业主大会同意，公共收益支出金额和范围不得超过预算方案。
明示同意或批准门槛核对
-/
def check_53b44a05d5c7_85 : Rule :=
  ⟨"未经业主大会同意，公共收益支出金额和范围不得", "业主大会", (some .consent), false, "超过预算方案"⟩
theorem rule_53b44a05d5c7_85 (e : Evidence) :
    review check_53b44a05d5c7_85 e = .triggered ↔ triggered check_53b44a05d5c7_85 e :=
  triggered_iff check_53b44a05d5c7_85 e
example : tests check_53b44a05d5c7_85 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
