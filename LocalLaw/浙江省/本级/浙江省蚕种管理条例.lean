import Std

/- 《浙江省蚕种管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
-/

namespace LocalLaw.«浙江省».«本级».«浙江省蚕种管理条例»

/- 原文
第二十条　县级以上人民政府根据实际需要划定蚕种生产保护区，加强蚕种生产的生态环境保护。
在保护区范围内不得建设农药生产企业，不得建设排放氟、硫及其他危害蚕种生产的工业设施。
-/

/- 第二款。保护区内禁止建设农药生产企业或排放规定有害物质的工业设施 -/
def prohibitedConstruction (protectedArea pesticideProducer harmfulIndustrialFacility : Bool) : Bool :=
  protectedArea && (pesticideProducer || harmfulIndustrialFacility)

theorem protectedAreaRestrictions :
    prohibitedConstruction true true false = true ∧
    prohibitedConstruction true false true = true := by decide

example : prohibitedConstruction false true true = false := by decide
example : prohibitedConstruction true false false = false := by decide

/- 原文
第三十条　县级以上人民政府农业农村主管部门对许可事项实施监督检查时，发现蚕种生产者、经营者不具备本条例第十二条、第十三条规定的许可条件的，应当责令其限期整改。对逾期不整改或者整改后仍达不到要求的，由原发证机关吊销蚕种生产、经营许可证。
-/

/- 许可监督检查与整改。检查发现不具备法定许可条件的责令限期整改，逾期未整改或整改未达标由原发证机关吊销许可证 -/
inductive CorrectionStatus where
  | pending | overdue | stillNoncompliant | compliant
  deriving DecidableEq

inductive LicenseAction where
  | noActionSpecified | orderCorrection | revokeByIssuer
  deriving DecidableEq

def licenseAction (foundMissingConditions : Bool) (correction : CorrectionStatus) : LicenseAction :=
  if foundMissingConditions then
    match correction with
    | .pending => .orderCorrection
    | .overdue | .stillNoncompliant => .revokeByIssuer
    | .compliant => .noActionSpecified
  else .noActionSpecified

theorem failedCorrectionRequiresRevocation :
    licenseAction true .overdue = .revokeByIssuer ∧
    licenseAction true .stillNoncompliant = .revokeByIssuer := by decide

example : licenseAction true .pending = .orderCorrection := by decide
example : licenseAction true .compliant = .noActionSpecified := by decide
example : licenseAction false .overdue = .noActionSpecified := by decide

end LocalLaw.«浙江省».«本级».«浙江省蚕种管理条例»
