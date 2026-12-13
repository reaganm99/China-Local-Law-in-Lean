import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十条（节选）　勘查出资人为探矿权申请人。国家出资勘查的，国家委托勘查的单位为探矿权申请人。地方人民政府财政（包括使用地方留成的矿产资源补偿费，下同）出资勘查或者合作勘查的，合同约定的单位为探矿权申请人。
探矿权申请人的特殊出资情形
-/
-- 按原条出资类型适用对应分支，国家委托与合同约定不能互换。
def appliesTo_965f39e06827_10 (nationallyFunded entrustedByState localFiscalFunding cooperation namedInContract : Bool) : Bool :=
  (nationallyFunded && entrustedByState) || ((localFiscalFunding || cooperation) && namedInContract)
theorem rule_965f39e06827_10 : appliesTo_965f39e06827_10 false false false true true = true ∧ appliesTo_965f39e06827_10 false true false false false = false := by decide
example : appliesTo_965f39e06827_10 false false false true true = true := by decide
example : appliesTo_965f39e06827_10 false false true false true = true := by decide
example : appliesTo_965f39e06827_10 true true false false false = true := by decide
example : appliesTo_965f39e06827_10 false true false false false = false := by decide
example : appliesTo_965f39e06827_10 true false false false false = false := by decide
example : appliesTo_965f39e06827_10 false false false false true = false := by decide
example : appliesTo_965f39e06827_10 false false false true false = false := by decide

end LocalLaw.Supplement
