import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十三条（节选）　从省外调入应施检疫的植物、植物产品，调入单位必须事先征得省植物检疫机构或其委托的植物检疫机构同意，并向调出单位提出检疫要求；
省外调入应检植物及产品的前置手续
-/
-- 省机构或其委托机构须事先同意，调入单位还须向调出单位提出检疫要求。
def appliesTo_e3255757ff90_23 (regulatedImportFromOtherProvince priorProvincialConsent priorDelegateConsent requirementsSent : Bool) : Bool :=
  regulatedImportFromOtherProvince && (priorProvincialConsent || priorDelegateConsent) && requirementsSent
theorem rule_e3255757ff90_23 : appliesTo_e3255757ff90_23 true false true true = true ∧ appliesTo_e3255757ff90_23 false false true true = false := by decide
example : appliesTo_e3255757ff90_23 true false true true = true := by decide
example : appliesTo_e3255757ff90_23 true true false true = true := by decide
example : appliesTo_e3255757ff90_23 false false true true = false := by decide
example : appliesTo_e3255757ff90_23 true false false true = false := by decide
example : appliesTo_e3255757ff90_23 true false true false = false := by decide

end LocalLaw.Supplement
