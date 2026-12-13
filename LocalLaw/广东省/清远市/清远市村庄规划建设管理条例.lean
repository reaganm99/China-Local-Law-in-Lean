import Std

/- 《清远市村庄规划建设管理条例》
清远市人民代表大会常务委员会 · 索引公布日 2020-07-29，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
-/

namespace LocalLaw.«广东省».«清远市».«清远市村庄规划建设管理条例»

/- 原文
第三十一条　农村村民申请宅基地，有下列情形之一的，不予批准：
（一）不符合"一户一宅"的；
（二）不符合乡镇国土空间规划或者村庄规划的；
（三）申请新建住房，但拒绝与本集体经济组织签订退回原有宅基地协议的;
（四）所申请的宅基地存在权属争议未经依法确权的；
（五）将原有宅基地使用权或者住房出卖、出租、赠与，以及将住房改为经营场所等非生活居住用途后，再次申请宅基地的；
（六）原有住房被依法征收已得到住房安置的；
（七）有违法用地或者有违法住房建设行为未经处理的；
（八）法律法规规定的其他情形。
-/

/- 农村村民宅基地申请。对一户一宅、适用规划、新建住房退回协议、权属争议、既有宅基地或住房处置后再申请、征收安置、未经处理的违法行为，以及其他法定情形进行不予批准核查。 -/
def mustRejectHomesteadApplication
    (oneHouseholdOneHomestead conflictsWithApplicablePlanning seeksNewHousing
      refusesReturnAgreement unresolvedTitleDispute reappliesAfterDispositionOrConversion
      housedAfterLawfulExpropriation unhandledIllegalLandUseOrConstruction
      otherStatutoryGround : Bool) : Bool :=
  !oneHouseholdOneHomestead || conflictsWithApplicablePlanning ||
    (seeksNewHousing && refusesReturnAgreement) || unresolvedTitleDispute ||
    reappliesAfterDispositionOrConversion || housedAfterLawfulExpropriation ||
    unhandledIllegalLandUseOrConstruction || otherStatutoryGround

theorem refusalOfReturnAgreementBarsApproval
    (oneHousehold planning dispute disposition resettlement illegal other : Bool) :
    mustRejectHomesteadApplication oneHousehold planning true true
      dispute disposition resettlement illegal other = true := by
  simp [mustRejectHomesteadApplication]

example : mustRejectHomesteadApplication
    true false false true false false false false false = false := by decide

example : mustRejectHomesteadApplication
    true false false false true false false false false = true := by decide

end LocalLaw.«广东省».«清远市».«清远市村庄规划建设管理条例»
