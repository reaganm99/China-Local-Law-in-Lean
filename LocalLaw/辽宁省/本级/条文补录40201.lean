import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十八条（节选）　充分发挥科学技术工作者的作用。尊重科学技术工作者及其劳动，改善他们的工作和生活条件，保障他们的合法权益不受侵犯。
对科技工作者合法权益的保障
-/
-- 限原条第二句三项并列要求是否同时落实。
def appliesTo_6624395082bc_38 (respectWorkerAndWork improveLifeAndWork protectRights : Bool) : Bool :=
  respectWorkerAndWork && improveLifeAndWork && protectRights
theorem rule_6624395082bc_38 : appliesTo_6624395082bc_38 true true true = true ∧ appliesTo_6624395082bc_38 false true true = false := by decide
example : appliesTo_6624395082bc_38 true true true = true := by decide
example : appliesTo_6624395082bc_38 false true true = false := by decide
example : appliesTo_6624395082bc_38 true false true = false := by decide
example : appliesTo_6624395082bc_38 true true false = false := by decide

end LocalLaw.Supplement
