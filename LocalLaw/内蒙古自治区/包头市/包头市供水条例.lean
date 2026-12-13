import Std

/- 《包头市供水条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市供水条例»

/- 原文
第十六条　在供水专项规划确定的管道直饮水供水区域内，新建住宅应当配套建设管道直饮水供水设施。
-/

/- 直饮水设施。规划区域内的新建住宅须配套建设管道直饮水设施 -/
def directWaterCompliance (inPlannedArea isNewResidence hasFacility : Bool) : Bool :=
  !(inPlannedArea && isNewResidence) || hasFacility

theorem newResidenceInPlannedAreaNeedsFacility (hasFacility : Bool) :
    directWaterCompliance true true hasFacility = hasFacility := rfl

example : directWaterCompliance true true true = true := by decide
example : directWaterCompliance true true false = false := by decide
example : directWaterCompliance false true false = true := by decide

/- 原文
第五十三条　用水户和供水单位对水表准确性提出异议的，可以委托具有法定资质的计量检测机构检定，按照“谁委托、谁付费”原则，检定费用由委托方支付，但计量装置经检定确有问题的，由供水单位承担检定费用，并免费为用户更换合格的计量装置。
-/

/- 有资质机构的水表检定。通常由委托方付费，确有问题则转由供水单位付费并免费更换合格装置 -/
inductive VerificationPayer where
  | customer
  | supplier
  deriving DecidableEq

def meterVerificationOutcome (commissionedBySupplier confirmedDefect : Bool) :
    VerificationPayer × Bool :=
  (if commissionedBySupplier || confirmedDefect then .supplier else .customer,
    confirmedDefect)

theorem confirmedDefectShiftsCustomerCommissionCosts :
    meterVerificationOutcome false false = (.customer, false) ∧
    meterVerificationOutcome false true = (.supplier, true) := by decide

example : meterVerificationOutcome true false = (.supplier, false) := by decide
example : meterVerificationOutcome false true ≠ (.customer, false) := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市供水条例»
