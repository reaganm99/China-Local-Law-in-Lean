import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十九条（节选）　本省实行动物检疫证明回收制度。官方兽医应当及时通过本省动物防疫信息化系统回收进入屠宰加工场所待宰动物附有的动物检疫证明，并向所在地县级动物卫生监督机构报告。
检疫证明回收后的报告要素
-/
-- 限进入屠宰加工场所待宰动物所附证明，核对官方兽医经本省系统及时回收并向所在地县级动物卫生监督机构报告。
def appliesTo_91cccdceef71_29 (officialVet timelyOnlineRecovery reportedToCounty : Bool) : Bool :=
  officialVet && timelyOnlineRecovery && reportedToCounty
theorem rule_91cccdceef71_29 : appliesTo_91cccdceef71_29 true true true = true ∧ appliesTo_91cccdceef71_29 false true true = false := by decide
example : appliesTo_91cccdceef71_29 true true true = true := by decide
example : appliesTo_91cccdceef71_29 false true true = false := by decide
example : appliesTo_91cccdceef71_29 true false true = false := by decide
example : appliesTo_91cccdceef71_29 true true false = false := by decide

end LocalLaw.Supplement
