import Std

/- 《河北省行政许可条例》
河北省人民代表大会常务委员会 · 索引公布日 2014-09-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
-/

namespace LocalLaw.«河北省».«本级».«河北省行政许可条例»

/- 原文
第三条　本条例适用于本省行政许可的设定、实施和监督等活动。
有关行政机关对其他机关或者对其直接管理的事业单位的人事、财务、外事等事项的审批，不适用本条例。
-/

/- 适用范围。本省行政许可设定、实施和监督纳入适用范围，排除指定对象的内部事项审批 -/
inductive ApprovalTarget where
  | otherAgency | directlyManagedInstitution | other

def licenseRulesApply (provinceLicenseActivity internalMatter : Bool)
    (target : ApprovalTarget) : Bool :=
  provinceLicenseActivity && !(internalMatter && (match target with
    | .otherAgency | .directlyManagedInstitution => true
    | .other => false))

theorem internalAgencyApprovalExcluded (inProvince : Bool) :
    licenseRulesApply inProvince true .otherAgency = false := by
  cases inProvince <;> rfl

example : licenseRulesApply true false .other = true := rfl
example : licenseRulesApply true true .directlyManagedInstitution = false := rfl

/- 原文
第十九条　行政机关实施行政许可，不得要求申请人购买指定商品或者接受指定人员、组织提供的有偿服务，不得索取或者收受申请人的财物，不得谋取其他利益。
-/

/- 许可实施。禁止要求指定交易、索取或收受申请人财物以及谋取其他利益 -/
def meetsLicensingProhibitions (requiresGoods requiresPaidService solicitsProperty
    receivesProperty seeksOtherBenefit : Bool) : Bool :=
  !(requiresGoods || requiresPaidService || solicitsProperty ||
    receivesProperty || seeksOtherBenefit)

theorem designatedGoodsDemandViolates (service solicits receives benefit : Bool) :
    meetsLicensingProhibitions true service solicits receives benefit = false := rfl

example : meetsLicensingProhibitions false false false false false = true := rfl
example : meetsLicensingProhibitions false false false true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省行政许可条例»
