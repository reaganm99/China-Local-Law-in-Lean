import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十六条（节选）　自创区探索职务科技成果转化激励新方式，对完成职务科技成果作出重大贡献的科研人员，职务科技成果完成单位可以赋予其一定比例的职务科技成果所有权或者长期使用权。
职务成果转化激励的许可边界
-/
-- 核对完成单位可授予的两类权益，所有权只限一定比例，非自动授予。
def appliesTo_92f6502760a3_16 (researcher majorContribution completionUnit ownershipShare longTermUse : Bool) : Bool :=
  researcher && majorContribution && completionUnit && (ownershipShare || longTermUse)
theorem rule_92f6502760a3_16 : appliesTo_92f6502760a3_16 true true true false true = true ∧ appliesTo_92f6502760a3_16 false true true false true = false := by decide
example : appliesTo_92f6502760a3_16 true true true false true = true := by decide
example : appliesTo_92f6502760a3_16 true true true true false = true := by decide
example : appliesTo_92f6502760a3_16 false true true false true = false := by decide
example : appliesTo_92f6502760a3_16 true false true false true = false := by decide
example : appliesTo_92f6502760a3_16 true true false false true = false := by decide
example : appliesTo_92f6502760a3_16 true true true false false = false := by decide

end LocalLaw.Supplement
