import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第八条（节选）　勘查出资人为探矿权申请人。国家和地方人民政府出资勘查的，被委托勘查的单位为探矿权申请人。合作勘查或部分使用地方留成的矿产资源补偿费勘查的，合同约定的单位为探矿权申请人。
合同确定申请人的勘查类型
-/
-- 仅判断适用合同约定单位为探矿权申请人的两种情形，其他出资方式另计。
def appliesTo_d758c040305c_8 (cooperative partlyUsesLocalRetainedFee : Bool) : Bool :=
  cooperative || partlyUsesLocalRetainedFee
theorem rule_d758c040305c_8 : appliesTo_d758c040305c_8 false true = true ∧ appliesTo_d758c040305c_8 false false = false := by decide
example : appliesTo_d758c040305c_8 false true = true := by decide
example : appliesTo_d758c040305c_8 true false = true := by decide
example : appliesTo_d758c040305c_8 false false = false := by decide

end LocalLaw.Supplement
