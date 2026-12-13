import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十七条（节选）　有文物保护单位的风景名胜区、公园、旅游景区等的管理单位，对文物保护单位的修缮、保养所必需的经费应予保障。
文物修缮保养经费保障
-/
-- 限所列景区公园等管理单位应保障的必要支出。
def appliesTo_3c5f79f45f1b_27 (siteManagement protectedUnitOnSite necessaryExpense repair maintenance : Bool) : Bool :=
  siteManagement && protectedUnitOnSite && necessaryExpense && (repair || maintenance)
theorem rule_3c5f79f45f1b_27 : appliesTo_3c5f79f45f1b_27 true true true false true = true ∧ appliesTo_3c5f79f45f1b_27 false true true false true = false := by decide
example : appliesTo_3c5f79f45f1b_27 true true true false true = true := by decide
example : appliesTo_3c5f79f45f1b_27 true true true true false = true := by decide
example : appliesTo_3c5f79f45f1b_27 false true true false true = false := by decide
example : appliesTo_3c5f79f45f1b_27 true false true false true = false := by decide
example : appliesTo_3c5f79f45f1b_27 true true false false true = false := by decide
example : appliesTo_3c5f79f45f1b_27 true true true false false = false := by decide

end LocalLaw.Supplement
