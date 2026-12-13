import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十五条（节选）　全部或者部分使用财政性资金建设的信息化项目和制作或者获取的各类信息资源及其次生信息资源，分别按照政务部门信息化项目和政务信息资源进行管理。
财政资金信息化项目管理
-/
-- 仅处理纳入政务部门信息化项目管理的第一类，信息资源另计。
def appliesTo_9693e8ff41f2_55 (informationProject fullyFiscal partlyFiscal : Bool) : Bool :=
  informationProject && (fullyFiscal || partlyFiscal)
theorem rule_9693e8ff41f2_55 : appliesTo_9693e8ff41f2_55 true false true = true ∧ appliesTo_9693e8ff41f2_55 false false true = false := by decide
example : appliesTo_9693e8ff41f2_55 true false true = true := by decide
example : appliesTo_9693e8ff41f2_55 true true false = true := by decide
example : appliesTo_9693e8ff41f2_55 false false true = false := by decide
example : appliesTo_9693e8ff41f2_55 true false false = false := by decide

end LocalLaw.Supplement
