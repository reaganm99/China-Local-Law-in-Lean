import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十四条（节选）　县级卫生防疫机构接到病原携带者报告卡后，应当在复查确认后，直接或者指导基层预防保健机构对病原携带者进行治疗和管理，不作疫情上报。
县级机构收到报告卡后的行政处置分支
-/
-- 限县级卫生防疫机构收到条列报告卡并复查确认，此时命中本条不作疫情上报规定，不判断医学处置。
def appliesTo_2393661c19f3_24 (countyAgency reportCardReceived confirmedOnReview : Bool) : Bool :=
  countyAgency && reportCardReceived && confirmedOnReview
theorem rule_2393661c19f3_24 : appliesTo_2393661c19f3_24 true true true = true ∧ appliesTo_2393661c19f3_24 false true true = false := by decide
example : appliesTo_2393661c19f3_24 true true true = true := by decide
example : appliesTo_2393661c19f3_24 false true true = false := by decide
example : appliesTo_2393661c19f3_24 true false true = false := by decide
example : appliesTo_2393661c19f3_24 true true false = false := by decide

end LocalLaw.Supplement
