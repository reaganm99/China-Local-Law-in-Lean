import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十六条（节选）　未成年人的父母分居或者离异的，任何一方不得拒绝或者怠于履行实施家庭教育和抚养的责任，但被人民法院裁定作出人身安全保护令或者被中止探望，暂时不能实施家庭教育的除外。
分居离异后家庭教育责任
-/
-- 核对禁止拒绝或怠于履行的分支。保护令或中止探望且暂不能实施的法定例外整体核定。
def appliesTo_89d8fa268aac_16 (parentOfMinor separated divorced refusal neglect courtException : Bool) : Bool :=
  parentOfMinor && (separated || divorced) && (refusal || neglect) && !courtException
theorem rule_89d8fa268aac_16 : appliesTo_89d8fa268aac_16 true false true false true false = true ∧ appliesTo_89d8fa268aac_16 false false true false true false = false := by decide
example : appliesTo_89d8fa268aac_16 true false true false true false = true := by decide
example : appliesTo_89d8fa268aac_16 true false true true false false = true := by decide
example : appliesTo_89d8fa268aac_16 true true false false true false = true := by decide
example : appliesTo_89d8fa268aac_16 true true false true false false = true := by decide
example : appliesTo_89d8fa268aac_16 false false true false true false = false := by decide
example : appliesTo_89d8fa268aac_16 true false false false true false = false := by decide
example : appliesTo_89d8fa268aac_16 true false true false false false = false := by decide
example : appliesTo_89d8fa268aac_16 true false true false true true = false := by decide

end LocalLaw.Supplement
