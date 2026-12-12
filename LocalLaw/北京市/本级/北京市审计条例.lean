import Std

/-
《北京市审计条例》 · 2012年7月27日通过，2017年9月22日第一次修正，2023年11月24日第二次修正
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
-/

namespace LocalLaw.«北京市».«审计»

/- 原文
第九条　审计机关应当依据法律、法规和其他有关规定，按照本级人民政府和上一级审计机关的要求，于每年第四季度提出下一年度审计项目计划草案，征求本级人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。市和区人民代表大会常务委员会按照监督工作需要，可以要求本级人民政府开展相关审计或者专项审计调查。

审计项目计划按照规定程序批准后执行。

区年度审计项目计划经批准后应当按照规定上报；区年度审计项目计划的执行情况，应当按照规定向市审计机关报告。
-/

-- 检查草案提出季度、人大有关机构意见征求，以及执行前批准这三项程序。
@[reducible]
def annualPlanProcedure (draftQuarter : Nat) (consulted approvedBeforeExecution : Bool) : Prop :=
  draftQuarter = 4 ∧ consulted = true ∧ approvedBeforeExecution = true

theorem planNeedsFourthQuarterAndApproval {quarter : Nat} {consulted approved : Bool}
    (h : annualPlanProcedure quarter consulted approved) : quarter = 4 ∧ approved = true :=
  ⟨h.1, h.2.2⟩

example : annualPlanProcedure 4 true true := by decide
example : ¬ annualPlanProcedure 3 true true := by decide
example : ¬ annualPlanProcedure 4 true false := by decide

/- 原文
第二十二条　审计结果应当通过新闻媒体、政府网站等途径向社会公布。

审计工作报告经本级人民代表大会常务委员会审议后向社会公布。其他审计结果经履行规定的审核程序后7个工作日内，由审计机关向社会公布。

审计机关公布的审计结果应当包括被审计单位的基本情况，审计机关对被审计单位作出的审计评价，被审计单位存在的问题，审计机关提出的处理意见和建议，被审计单位的整改情况等内容。审计结果涉及国家秘密、工作秘密、商业秘密、个人隐私和个人信息的，应当依据相关法律、法规的规定处理。
-/

-- 仅判断第二款公布程序。工作日从完成规定审核后计算。
inductive PublicationRoute where
  | workReport (reviewedByStandingCommittee : Bool)
  | otherResults (reviewCompleted : Bool) (workingDaysAfterReview : Nat)

@[reducible]
def publicationProcedure (route : PublicationRoute) : Prop :=
  match route with
  | .workReport reviewed => reviewed = true
  | .otherResults reviewed days => reviewed = true ∧ days ≤ 7

theorem eighthWorkingDayFailsOtherResultsDeadline (days : Nat) (h : 8 ≤ days) :
    ¬ publicationProcedure (.otherResults true days) := by
  intro published
  have deadline : days ≤ 7 := published.2
  omega

example : publicationProcedure (.otherResults true 7) := by decide
example : ¬ publicationProcedure (.otherResults true 8) := by decide
example : ¬ publicationProcedure (.otherResults false 1) := by decide
example : publicationProcedure (.workReport true) := by decide
example : ¬ publicationProcedure (.workReport false) := by decide

/- 原文
第二十三条　审计机关应当建立信息系统，记录被审计单位违法违规行为，以及处理处罚等情况。

被审计单位为企业的，其违法违规行为信息应当按照有关规定同时纳入本市企业信用信息系统。
-/

-- 限于已经发现违法违规行为。信用系统纳入按有关规定判断。
@[reducible]
def misconductRecording (enterprise auditRecord cityCreditRecord : Bool) : Prop :=
  auditRecord = true ∧ (enterprise = true → cityCreditRecord = true)

theorem enterpriseMisconductNeedsBothRecords {auditRecord cityCreditRecord : Bool}
    (h : misconductRecording true auditRecord cityCreditRecord) :
    auditRecord = true ∧ cityCreditRecord = true := ⟨h.1, h.2 rfl⟩

example : misconductRecording true true true := by decide
example : ¬ misconductRecording true true false := by decide
example : misconductRecording false true false := by decide

/- 原文
第三十一条　审计机关在审计过程中，有权就审计事项的相关问题向有关单位和个人进行调查，获取审计证据。

有关单位和个人应当如实向审计机关反映情况，对所提供资料的真实性和完整性负责。

有关单位和个人向审计机关提供重要情况和相关信息，对审计机关获取审计证据作出重大贡献的，由审计机关给予奖励。
-/

-- 限于有关单位和个人向审计机关提供重要情况和相关信息。
@[reducible]
def rewardDue (providedImportantInformation majorEvidenceContribution : Bool) : Prop :=
  providedImportantInformation = true ∧ majorEvidenceContribution = true

theorem rewardNeedsMajorContribution {information contribution : Bool}
    (h : rewardDue information contribution) : contribution = true := h.2

example : rewardDue true true := by decide
example : ¬ rewardDue true false := by decide
example : ¬ rewardDue false true := by decide

end LocalLaw.«北京市».«审计»
