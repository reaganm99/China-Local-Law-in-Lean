import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第二十条（节选）　除机关、人民团体、重点企业事业组织外的单位，应当根据国家安全机关的要求，确定工作联系人，配合国家安全机关工作。
确定工作联系人的单位范围
-/
-- 只按本条所列排除项及机关要求判断。
def appliesTo_1f71c0aa5ab6_20 (agency peoplesGroup keyEnterpriseOrInstitution stateAuthorityRequires : Bool) : Bool :=
  !agency && !peoplesGroup && !keyEnterpriseOrInstitution && stateAuthorityRequires
theorem rule_1f71c0aa5ab6_20 : appliesTo_1f71c0aa5ab6_20 false false false true = true ∧ appliesTo_1f71c0aa5ab6_20 true false false true = false := by decide
example : appliesTo_1f71c0aa5ab6_20 false false false true = true := by decide
example : appliesTo_1f71c0aa5ab6_20 true false false true = false := by decide
example : appliesTo_1f71c0aa5ab6_20 false true false true = false := by decide
example : appliesTo_1f71c0aa5ab6_20 false false true true = false := by decide
example : appliesTo_1f71c0aa5ab6_20 false false false false = false := by decide

end LocalLaw.Supplement
