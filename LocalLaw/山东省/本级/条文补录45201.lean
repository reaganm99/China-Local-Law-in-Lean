import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第四条（节选）　禁止使用超声诊断、染色体检测及其他技术手段鉴定胎儿性别，禁止选择性别终止妊娠，医学上确有需要的除外。"医学上确有需要的"是指已诊断为伴性遗传性疾病需要鉴定胎儿性别和选择性别终止妊娠的情形。
非医学需要的性别选择禁止分支
-/
-- 医学上确有需要的情形依第二句由外部确定，限核对两类禁令和共同例外，不推断其他许可。
def appliesTo_5dbd15b1fc65_4 (sexIdentificationByTechnicalMeans sexSelectiveTermination medicallyRequired : Bool) : Bool :=
  (sexIdentificationByTechnicalMeans || sexSelectiveTermination) && !medicallyRequired
theorem rule_5dbd15b1fc65_4 : appliesTo_5dbd15b1fc65_4 false true false = true ∧ appliesTo_5dbd15b1fc65_4 false false false = false := by decide
example : appliesTo_5dbd15b1fc65_4 false true false = true := by decide
example : appliesTo_5dbd15b1fc65_4 true false false = true := by decide
example : appliesTo_5dbd15b1fc65_4 false false false = false := by decide
example : appliesTo_5dbd15b1fc65_4 false true true = false := by decide

end LocalLaw.Supplement
