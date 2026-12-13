import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十四条（节选）　回收使用被放射性物质污染的物件、材料，应当经过去污处理，达到防护要求，并经过具有放射性检测资质的单位确认合格。
回收物件材料的检测确认要求
-/
-- 只检查行政合规要素，处理事实、防护达标情况和有相应检测资质的单位作出的合格确认均由外部提供。
def appliesTo_480a04fad682_24 (decontaminated protectionMet qualifiedAssessor passConfirmed : Bool) : Bool :=
  decontaminated && protectionMet && qualifiedAssessor && passConfirmed
theorem rule_480a04fad682_24 : appliesTo_480a04fad682_24 true true true true = true ∧ appliesTo_480a04fad682_24 false true true true = false := by decide
example : appliesTo_480a04fad682_24 true true true true = true := by decide
example : appliesTo_480a04fad682_24 false true true true = false := by decide
example : appliesTo_480a04fad682_24 true false true true = false := by decide
example : appliesTo_480a04fad682_24 true true false true = false := by decide
example : appliesTo_480a04fad682_24 true true true false = false := by decide

end LocalLaw.Supplement
