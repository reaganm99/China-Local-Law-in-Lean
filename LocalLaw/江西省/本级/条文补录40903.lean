import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十一条（节选）　宗教活动场所自用的房产和土地，免征房产税、城镇土地使用税；宗教活动场所举办文化、宗教活动的门票收入，免征营业税。
宗教场所门票收入的免税分支
-/
-- 仅判断原文第二分支的营业税免征，不对现行税种作推定。
def appliesTo_6d7e5fd787dc_31 (religiousVenue ticketIncome culturalEvent religiousEvent : Bool) : Bool :=
  religiousVenue && ticketIncome && (culturalEvent || religiousEvent)
theorem rule_6d7e5fd787dc_31 : appliesTo_6d7e5fd787dc_31 true true false true = true ∧ appliesTo_6d7e5fd787dc_31 false true false true = false := by decide
example : appliesTo_6d7e5fd787dc_31 true true false true = true := by decide
example : appliesTo_6d7e5fd787dc_31 true true true false = true := by decide
example : appliesTo_6d7e5fd787dc_31 false true false true = false := by decide
example : appliesTo_6d7e5fd787dc_31 true false false true = false := by decide
example : appliesTo_6d7e5fd787dc_31 true true false false = false := by decide

end LocalLaw.Supplement
