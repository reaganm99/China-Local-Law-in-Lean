import Std

/- 《重庆市土地房屋权属登记条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
-/

namespace LocalLaw.«重庆市».«本级».«重庆市土地房屋权属登记条例»

/- 原文
第三十条　司法机关、仲裁委员会、行政机关发生法律效力的文书证明当事人以隐瞒真实情况、提交虚假材料等非法手段获取土地房屋登记的，登记机构应当撤销原土地房屋登记并通知不动产登记簿记载的权利人，收回不动产权属证书、不动产登记证明或者公告作废，但是，土地房屋权利被他人善意取得的除外。
-/

/- 非法登记撤销与善意取得例外。有效机关文书证明以非法手段取得登记时，登记机构撤销、通知、收回证书证明或公告作废，善意第三人取得除外。 -/
def unlawfulRegistrationCancellation (effectiveAuthorityDocument provesUnlawfulRegistration goodFaithAcquisition : Bool) : Bool :=
  effectiveAuthorityDocument && provesUnlawfulRegistration && !goodFaithAcquisition
def cancellationProcedureCompliance (cancellationRequired notifiesRecordedHolder recoversDocuments announcesInvalidity : Bool) : Bool :=
  !cancellationRequired || (notifiesRecordedHolder && (recoversDocuments || announcesInvalidity))
theorem goodFaithAcquisitionBlocksCancellation (effectiveAuthorityDocument provesUnlawfulRegistration : Bool) :
    unlawfulRegistrationCancellation effectiveAuthorityDocument provesUnlawfulRegistration true = false := by
  simp [unlawfulRegistrationCancellation]
example : unlawfulRegistrationCancellation true true false = true := by decide
example : unlawfulRegistrationCancellation true true true = false := by decide
example : cancellationProcedureCompliance true true false true = true := by decide

/- 原文
第七十二条　对被执行人因继承、判决或者强制执行取得，但尚未登记在被执行人名下的土地房屋权利的查封，登记机构依照执行查封的司法机关提交的被执行人取得财产所依据的继承证明，生效的判决书、调解书或者执行裁定书及协助执行通知书等办理预查封登记。
-/

/- 预查封登记。被执行人因继承、判决或执行取得权利但未登记于其名下，登记机构依执行司法机关提交依据文书及协助通知等办理预查封。 -/
def preSeizureRegistrationRequired (acquiredThroughCoveredRoute registeredInDebtorName
    executingCourtSubmitsBasisAndAssistance : Bool) : Bool :=
  acquiredThroughCoveredRoute && !registeredInDebtorName && executingCourtSubmitsBasisAndAssistance
theorem preSeizureRegistrationEligibilityIff (acquiredThroughCoveredRoute registeredInDebtorName
    executingCourtSubmitsBasisAndAssistance : Bool) :
    preSeizureRegistrationRequired acquiredThroughCoveredRoute registeredInDebtorName
      executingCourtSubmitsBasisAndAssistance = true ↔
    acquiredThroughCoveredRoute = true ∧ registeredInDebtorName = false ∧
    executingCourtSubmitsBasisAndAssistance = true := by
  cases acquiredThroughCoveredRoute <;> cases registeredInDebtorName <;>
    cases executingCourtSubmitsBasisAndAssistance <;> decide
example : preSeizureRegistrationRequired true false true = true := by decide
example : preSeizureRegistrationRequired true true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市土地房屋权属登记条例»
