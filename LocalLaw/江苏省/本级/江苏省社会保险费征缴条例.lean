import Std

/- 《江苏省社会保险费征缴条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社会保险费征缴条例»

/- 原文
第十四条　缴费单位有下列情况之一的，由社会保险经办机构依照国家规定核定其应当缴纳的社会保险费数额：
（一）未依法申报社会保险费数额的；
（二）不设置账簿的；
（三）账簿账目混乱、原始凭证残缺不全，难以计算的；
（四）拒不提供财务、劳动分配资料或者销毁账簿、凭证的；
（五）申报的社会保险费数据与实际明显偏低，又无正当理由的。
-/

/- 缴费单位社会保险费数额核定的触发条件。缴费单位有任一法定情形，由社会保险经办机构依照国家规定核定应缴费额。将本条第（三）项整体作为一个事实输入。 -/
def contributionAssessmentRequired (unlawfullyUndeclared missingBooks
    disorderAndIncompleteRecordsPreventCalculation refusesRecords destroysRecords
    materiallyUnderreported hasJustification : Bool) : Prop :=
  unlawfullyUndeclared = true ∨ missingBooks = true ∨
    disorderAndIncompleteRecordsPreventCalculation = true ∨ refusesRecords = true ∨
    destroysRecords = true ∨ (materiallyUnderreported = true ∧ hasJustification = false)

theorem justifiedLowDeclarationAloneDoesNotTriggerAssessment :
    ¬ contributionAssessmentRequired false false false false false true true := by
  unfold contributionAssessmentRequired
  decide

example : contributionAssessmentRequired false false false false false true false := by
  unfold contributionAssessmentRequired
  decide

example : contributionAssessmentRequired false true false false false false true := by
  unfold contributionAssessmentRequired
  decide

example : ¬ contributionAssessmentRequired false false false false false false false := by
  unfold contributionAssessmentRequired
  decide

/- 原文
第十九条　社会保险经办机构应当依法履行职责，认真审核缴费单位的缴费基数，不得不核、少核、漏核；做好个人账户的记录和管理工作；每年至少向缴费个人发送一次基本养老保险、基本医疗保险个人账户清单和失业保险缴费清单，反映缴费个人缴费年限和个人账户累计储存额；保存缴费和支付记录资料，并保证其完整、安全。
税务机关每年应当向缴费单位发送一次缴费清单。
-/

/- 社会保险经办机构每年向缴费个人发送清单的最低频次。基本养老保险、基本医疗保险个人账户清单和失业保险缴费清单在同一年度均须至少发送一次。 -/
def annualIndividualStatementMinimum (pensionStatements medicalStatements
    unemploymentStatements : Nat) : Prop :=
  1 ≤ pensionStatements ∧ 1 ≤ medicalStatements ∧ 1 ≤ unemploymentStatements

theorem missingUnemploymentStatementPreventsCompliance (pensionStatements medicalStatements : Nat) :
    ¬ annualIndividualStatementMinimum pensionStatements medicalStatements 0 := by
  intro compliant
  exact (by decide : ¬ 1 ≤ 0) compliant.2.2

example : annualIndividualStatementMinimum 1 1 1 := by
  unfold annualIndividualStatementMinimum
  decide

example : ¬ annualIndividualStatementMinimum 2 0 2 := by
  unfold annualIndividualStatementMinimum
  decide

end LocalLaw.«江苏省».«本级».«江苏省社会保险费征缴条例»
