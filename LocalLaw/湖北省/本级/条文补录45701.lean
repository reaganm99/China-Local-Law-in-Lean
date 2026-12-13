import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十三条（节选）　经产前诊断，胎儿患有严重遗传性疾病或有严重缺陷的，以及孕妇因患严重疾病继续妊娠可能危及生命安全或严重影响胎儿正常发育的，医疗保健人员应向夫妻双方说明情况，并提出终止妊娠的书面医学意见。
产前诊断后医务人员向双方说明情况的条件
-/
-- 仅译医疗保健人员的说明职责，末两项为继续妊娠造成的风险，外部医学判定作为输入，书面意见另计。
def appliesTo_55aa4e3a1c75_13 (prenatalDiagnosis seriousInheritedDisease severeDefect seriousMaternalDisease threatensLife seriouslyImpairsFetalDevelopment : Bool) : Bool :=
  prenatalDiagnosis && (seriousInheritedDisease || severeDefect || (seriousMaternalDisease && (threatensLife || seriouslyImpairsFetalDevelopment)))
theorem rule_55aa4e3a1c75_13 : appliesTo_55aa4e3a1c75_13 true false false true false true = true ∧ appliesTo_55aa4e3a1c75_13 false false true false false false = false := by decide
example : appliesTo_55aa4e3a1c75_13 true false false true false true = true := by decide
example : appliesTo_55aa4e3a1c75_13 true false false true true false = true := by decide
example : appliesTo_55aa4e3a1c75_13 true false true false false false = true := by decide
example : appliesTo_55aa4e3a1c75_13 true true false false false false = true := by decide
example : appliesTo_55aa4e3a1c75_13 false false true false false false = false := by decide
example : appliesTo_55aa4e3a1c75_13 true false false false false false = false := by decide
example : appliesTo_55aa4e3a1c75_13 true false false false false true = false := by decide
example : appliesTo_55aa4e3a1c75_13 true false false true false false = false := by decide

end LocalLaw.Supplement
