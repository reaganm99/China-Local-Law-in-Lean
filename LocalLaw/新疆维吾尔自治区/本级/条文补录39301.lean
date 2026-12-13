import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十一条（节选）　选举工作中，应使用当地通用的民族文字并配备各民族的干部。
选举文字和人员配备
-/
-- 同一选举工作须同时满足通用民族文字及人员配置要求。
def appliesTo_2661f2031802_21 (electionWork usesLocalEthnicScript staffFromEthnicGroups : Bool) : Bool :=
  electionWork && usesLocalEthnicScript && staffFromEthnicGroups
theorem rule_2661f2031802_21 : appliesTo_2661f2031802_21 true true true = true ∧ appliesTo_2661f2031802_21 false true true = false := by decide
example : appliesTo_2661f2031802_21 true true true = true := by decide
example : appliesTo_2661f2031802_21 false true true = false := by decide
example : appliesTo_2661f2031802_21 true false true = false := by decide
example : appliesTo_2661f2031802_21 true true false = false := by decide

end LocalLaw.Supplement
