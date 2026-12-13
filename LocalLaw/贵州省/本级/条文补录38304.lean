import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第九条（节选）　用于营运的载货汽车和大、中型载客汽车（城市公交车除外），驾驶室两侧应当喷涂营运单位名称、准载人数、核载质量，车厢后部应当喷涂放大的牌号。
营运机动车标识的适用范围
-/
-- 只判断原文标识义务的车辆范围，不覆盖城市公交车。
def appliesTo_38af5d638033_9 (commercial truck largeBus mediumBus cityBus : Bool) : Bool :=
  commercial && (truck || largeBus || mediumBus) && !cityBus
theorem rule_38af5d638033_9 : appliesTo_38af5d638033_9 true false false true false = true ∧ appliesTo_38af5d638033_9 false false false true false = false := by decide
example : appliesTo_38af5d638033_9 true false false true false = true := by decide
example : appliesTo_38af5d638033_9 true false true false false = true := by decide
example : appliesTo_38af5d638033_9 true true false false false = true := by decide
example : appliesTo_38af5d638033_9 false false false true false = false := by decide
example : appliesTo_38af5d638033_9 true false false false false = false := by decide
example : appliesTo_38af5d638033_9 true false false true true = false := by decide

end LocalLaw.Supplement
