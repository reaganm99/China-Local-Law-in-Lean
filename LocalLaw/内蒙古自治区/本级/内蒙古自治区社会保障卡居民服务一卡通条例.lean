import Std

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会保障卡居民服务一卡通条例»

/- 原文
第十一条　持卡人可以凭社会保障卡办理就业创业、劳动关系、人才人事、社会保险等人力资源和社会保障业务。
-/

/- 列举的人社业务。持卡人凭社会保障卡办理就业创业、劳动关系、人才人事、社会保险业务。 -/
inductive SocialSecurityBusiness where
  | employment | laborRelations | personnel | socialInsurance | other

def listedBusiness : SocialSecurityBusiness → Bool
  | .employment | .laborRelations | .personnel | .socialInsurance => true
  | .other => false

def mayUseCardForBusiness (isHolder presentsCard : Bool) (service : SocialSecurityBusiness) : Bool :=
  isHolder && presentsCard && listedBusiness service

theorem listedBusinessWithCard (service : SocialSecurityBusiness)
    (h : listedBusiness service = true) :
    mayUseCardForBusiness true true service = true := by
  simp [mayUseCardForBusiness, h]

example : mayUseCardForBusiness true true .laborRelations = true := by decide
example : mayUseCardForBusiness true false .socialInsurance = false := by decide

/- 原文
第二十三条　违反本条例规定，有下列情形之一的，由旗县级以上人民政府人力资源社会保障行政部门责令改正；构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
（一）出租、出借、买卖社会保障卡；
（二）冒领、冒用、盗用、骗取、截留、非法扣押他人社会保障卡；
（三）伪造、变造社会保障卡，或者买卖、使用伪造、变造的社会保障卡。
旗县级以上人民政府人力资源社会保障行政部门按照规定将前款有关处罚信息归集至自治区社会信用信息平台，依法实施失信惩戒。
-/

/- 责令改正的机关与适用条件。有本条列举情形之一，由旗县级以上人社行政部门责令改正。 -/
def correctionApplies (misusesCard transfersCard falsifiesCard isHRSS countyOrAbove : Bool) : Bool :=
  (misusesCard || transfersCard || falsifiesCard) && isHRSS && countyOrAbove

theorem correctionRequiresCompetentDepartment
    (misusesCard transfersCard falsifiesCard isHRSS countyOrAbove : Bool)
    (h : correctionApplies misusesCard transfersCard falsifiesCard isHRSS countyOrAbove = true) :
    isHRSS = true ∧ countyOrAbove = true := by
  simp [correctionApplies, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : correctionApplies false true false true true = true := by decide
example : correctionApplies false true false true false = false := by decide
example : correctionApplies false false false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会保障卡居民服务一卡通条例»
