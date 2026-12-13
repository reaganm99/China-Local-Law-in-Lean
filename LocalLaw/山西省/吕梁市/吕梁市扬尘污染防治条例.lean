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
