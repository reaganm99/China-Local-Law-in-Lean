import Std

/- 《吕梁市扬尘污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市扬尘污染防治条例»

/- 原文
第十九条　工程建设项目监理单位应当将扬尘污染防治纳入工程监理范围，对未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并且及时报告工程建设单位以及相关主管部门。
3.  防治措施
-/

/- 监理单位发现偏离施工方案后的处置。偏离方案时要求立即改正，并及时向建设单位及主管部门报告。 -/
def hasRequiredDustResponse (deviates demandsCorrection reportsOwner reportsAuthority : Bool) : Bool :=
  !deviates || (demandsCorrection && reportsOwner && reportsAuthority)

theorem missingAuthorityReportFails :
    hasRequiredDustResponse true true true false = false := by decide

example : hasRequiredDustResponse true true true true = true := by decide
example : hasRequiredDustResponse true false true true = false := by decide

/- 原文
第三十八条　违反本条例规定，建筑工地或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
-/

/- 扬尘违法的按日连续处罚。对未有效防尘、已受罚款并被责令改正而拒不改正的情形，自责令改正次日起可以按原罚款数额按日处罚。 -/
def dailyDustPenaltyAvailable (covered ineffective fined ordered refuses : Bool)
    (orderDay currentDay originalFine dailyFine : Nat) : Bool :=
  covered && ineffective && fined && ordered && refuses &&
    decide (orderDay < currentDay) && (originalFine == dailyFine)

theorem orderDayTooEarly :
    dailyDustPenaltyAvailable true true true true true 10 10 800 800 = false := by decide

example : dailyDustPenaltyAvailable true true true true true 10 11 800 800 = true := by decide
example : dailyDustPenaltyAvailable true true true true false 10 11 800 800 = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市扬尘污染防治条例»


/- 《吕梁市扬尘污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市扬尘污染防治条例».Extra15

/- 原文
第十五条　城乡规划、园林绿化、城市管理、市容环境卫生、经济主管部门等在各自职责范围内对扬尘污染防治实施监督管理。
-/

/- 扬尘污染防治的部门监管分工。城乡规划等主管部门在各自职责范围内监管扬尘污染防治。 -/
def article15Supervision (competentDepartment withinRemit : Bool) : Bool :=
  competentDepartment && withinRemit

theorem dustSupervisionWithinRemit :
    article15Supervision true true = true := rfl

example : article15Supervision true true = true := rfl
example : article15Supervision true false = false := rfl

/- 原文
第十七条　工程建设单位应当履行下列职责：
1.  对建设工程扬尘污染防治负主体责任；
2.  在工程预算中列入扬尘污染防治费用，并足额拨付施工单位，专款专用；
（三）在建设项目环境影响评价文件中包括扬尘污染防治措施；
（四）在招标文件中要求投标人制定施工现场扬尘污染防治措施，并作为评标内容，在工程承包合同中明确施工单位扬尘污染防治责任。
-/

/- 工程建设单位的扬尘污染防治职责。建设单位负主体责任，预算列支、足额拨付施工单位并专款专用，环评纳入防治措施，招标文件要求投标人制定措施并纳入评标，承包合同明确施工单位责任。 -/
def article17DutiesMet (primaryResponsibility budgeted paidInFull earmarked
    impactAssessmentIncludesMeasures tenderRequiresMeasures evaluationIncludesMeasures
    contractAssignsResponsibility : Bool) : Bool :=
  primaryResponsibility && budgeted && paidInFull && earmarked &&
    impactAssessmentIncludesMeasures && tenderRequiresMeasures &&
    evaluationIncludesMeasures && contractAssignsResponsibility

theorem constructionDustDutiesAreCumulative :
    article17DutiesMet true true true true true true true true = true ∧
    article17DutiesMet true true true false true true true true = false ∧
    article17DutiesMet true true true true true true false true = false :=
  ⟨rfl, rfl, rfl⟩

example : article17DutiesMet true true true true true true true true = true := rfl
example : article17DutiesMet true true true true true true true false = false := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市扬尘污染防治条例».Extra15
