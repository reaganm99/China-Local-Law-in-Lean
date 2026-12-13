import Std

/- 《河北省民用建筑节能条例》
河北省人民代表大会常务委员会 · 索引公布日 2009-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
-/

namespace LocalLaw.«河北省».«本级».«河北省民用建筑节能条例»

/- 原文
第二十四条　施工图审查机构应当按照民用建筑节能标准审查施工图设计文件，对不符合标准的，不得出具审查合格书。
施工图审查机构向县级以上人民政府建设主管部门报送的施工图设计文件审查备案材料，应当包括设计单位及其注册执业人员执行民用建筑节能标准的情况。
-/

/- 施工图设计文件节能审查及审查备案。按民用建筑节能标准审查，不合标准不得出具合格书，报送备案时须包括设计单位及其注册执业人员的标准执行情况 -/
structure EnergyReviewRequirements where
  certificateProhibited : Bool
  includeDesignFirmCompliance : Bool
  includeRegisteredPractitionerCompliance : Bool
  deriving DecidableEq

def reviewRequirements (meetsEnergyStandard filingSubmitted : Bool) :
    EnergyReviewRequirements :=
  ⟨!meetsEnergyStandard, filingSubmitted, filingSubmitted⟩

theorem energyReviewRequirements (filingSubmitted : Bool) :
    reviewRequirements false filingSubmitted =
      ⟨true, filingSubmitted, filingSubmitted⟩ := rfl

example : reviewRequirements false true = ⟨true, true, true⟩ := by decide
example : reviewRequirements true false = ⟨false, false, false⟩ := by decide

/- 原文
第三十九条　既有民用建筑所有权人或者使用权人在不影响建筑质量与安全的前提下，可以安装符合产品标准和技术规范的太阳能利用系统，当事人另有约定的除外。
-/

/- 既有民用建筑所有权人或者使用权人安装太阳能利用系统。不得影响建筑质量与安全，系统须符合产品标准和技术规范，当事人另有约定时排除本条列明的许可 -/
def solarInstallationAllowed (ownerOrUseRightHolder preservesQuality preservesSafety
    meetsProductStandards meetsTechnicalSpecifications otherAgreement : Bool) : Bool :=
  ownerOrUseRightHolder && preservesQuality && preservesSafety &&
    meetsProductStandards && meetsTechnicalSpecifications && !otherAgreement

theorem solarInstallationSubjectToAgreement (otherAgreement : Bool) :
    solarInstallationAllowed true true true true true otherAgreement = !otherAgreement := rfl

example : solarInstallationAllowed true true true true true false = true := by decide
example : solarInstallationAllowed true true true true true true = false := by decide
example : solarInstallationAllowed true true false true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省民用建筑节能条例»
