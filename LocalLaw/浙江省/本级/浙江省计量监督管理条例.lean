import Std

/- 《浙江省计量监督管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省计量监督管理条例»

/- 原文
第十八条　直接用于贸易结算的水表、电能表、燃气表，由供水、供电、供气单位在计量器具安装前申请首次强制检定，并按照规定期限更换计量器具。
前款规定的计量器具的每批次首次强制检定的平均示值误差应当趋向零。
-/

/- 第一款安装前申请。直接用于贸易结算的水表、电能表和燃气表，由相应供给单位在安装前申请首次强制检定 -/
inductive MeterKind where
  | water | electricity | gas | other

inductive UtilityKind where
  | water | electricity | gas | other

def requiresFirstVerificationBeforeInstallation
    (kind : MeterKind) (supplier : UtilityKind) (directTradeSettlement : Bool) : Bool :=
  directTradeSettlement && (match kind, supplier with
    | .water, .water | .electricity, .electricity | .gas, .gas => true
    | _, _ => false)

theorem gas_meter_before_installation (directTradeSettlement : Bool) :
    requiresFirstVerificationBeforeInstallation .gas .gas directTradeSettlement =
      directTradeSettlement := by
  cases directTradeSettlement <;> rfl

example : requiresFirstVerificationBeforeInstallation .electricity .electricity true = true := rfl
example : requiresFirstVerificationBeforeInstallation .water .water false = false := rfl
example : requiresFirstVerificationBeforeInstallation .gas .water true = false := rfl

/- 原文
第二十四条　计量校准机构提供计量校准服务，应当按照国家、省或者委托合同约定的计量校准规范进行，并向委托方出具计量校准报告。
-/

/- 机构提供计量校准服务的两项要求。国家、省或委托合同约定的计量校准规范至少符合一种，同时向委托方出具报告 -/
def satisfiesCalibrationRequirements
    (nationalStandard provincialStandard agreedStandard reportToClient : Bool) : Bool :=
  (nationalStandard || provincialStandard || agreedStandard) && reportToClient

theorem report_required_for_calibration (national provincial agreed : Bool) :
    satisfiesCalibrationRequirements national provincial agreed false = false := by
  simp [satisfiesCalibrationRequirements]

example : satisfiesCalibrationRequirements false false true true = true := rfl
example : satisfiesCalibrationRequirements false false false true = false := rfl
example : satisfiesCalibrationRequirements true false false false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省计量监督管理条例»
