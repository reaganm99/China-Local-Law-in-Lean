import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十四条（节选）　经产前诊断，胎儿患有严重遗传性疾病或者有严重缺陷的，孕妇患严重疾病继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见。
产前诊断后向夫妻双方说明的职责
-/
-- 仅核对医师的告知义务，后两项风险均指继续妊娠对孕妇的影响，诊断及风险由外部给定，不作医疗判断。
def appliesTo_1465f11e94df_14 (prenatalDiagnosis seriousHereditaryCondition seriousFetalDefect seriousMaternalIllness riskToLife severeRiskToHealth : Bool) : Bool :=
  prenatalDiagnosis && (seriousHereditaryCondition || seriousFetalDefect || (seriousMaternalIllness && (riskToLife || severeRiskToHealth)))
theorem rule_1465f11e94df_14 : appliesTo_1465f11e94df_14 true false false true false true = true ∧ appliesTo_1465f11e94df_14 false false true false false false = false := by decide
example : appliesTo_1465f11e94df_14 true false false true false true = true := by decide
example : appliesTo_1465f11e94df_14 true false false true true false = true := by decide
example : appliesTo_1465f11e94df_14 true false true false false false = true := by decide
example : appliesTo_1465f11e94df_14 true true false false false false = true := by decide
example : appliesTo_1465f11e94df_14 false false true false false false = false := by decide
example : appliesTo_1465f11e94df_14 true false false false false false = false := by decide
example : appliesTo_1465f11e94df_14 true false false false false true = false := by decide
example : appliesTo_1465f11e94df_14 true false false true false false = false := by decide

end LocalLaw.Supplement
