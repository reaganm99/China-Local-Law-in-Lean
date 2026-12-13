import Std

/- 《阳泉市农村自建房屋质量管理办法》
阳泉市人民代表大会常务委员会 · 索引公布日 2022-01-25，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市农村自建房屋质量管理办法»

/- 原文
第二十条　建房人有下列情形之一的，由乡（镇）人民政府责令限期改正：
1.  未按照规定申报登记，擅自开工建设农村自建房屋；
2.  未按照规定委托具有相应资质的设计单位进行设计，擅自用于经营活动；
3.  未按照规定申请竣工验收，擅自投入使用农村自建房屋；
（四）未按照规定委托具有相应资质的技术鉴定机构进行技术鉴定，擅自改变使用用途。
-/

/- 责令限期改正的四项情形。建房人的行为和对应手续缺失须在同一项中同时成立，任一项触发乡镇人民政府责令限期改正 -/
structure BuildingConduct where
  unauthorizedConstruction : Bool
  registeredAsRequired : Bool
  unauthorizedBusinessUse : Bool
  commissionedQualifiedDesignAsRequired : Bool
  unauthorizedUse : Bool
  appliedForAcceptanceAsRequired : Bool
  unauthorizedChangeOfUse : Bool
  commissionedQualifiedAssessmentAsRequired : Bool

def townshipCorrectionRequired (c : BuildingConduct) : Bool :=
  (c.unauthorizedConstruction && !c.registeredAsRequired) ||
  (c.unauthorizedBusinessUse && !c.commissionedQualifiedDesignAsRequired) ||
  (c.unauthorizedUse && !c.appliedForAcceptanceAsRequired) ||
  (c.unauthorizedChangeOfUse && !c.commissionedQualifiedAssessmentAsRequired)

theorem unauthorizedUseWithoutAcceptanceTriggersCorrection (c : BuildingConduct)
    (use : c.unauthorizedUse = true) (acceptance : c.appliedForAcceptanceAsRequired = false) :
    townshipCorrectionRequired c = true := by
  simp [townshipCorrectionRequired, use, acceptance]

example : townshipCorrectionRequired ⟨false, true, false, true, true, false, false, true⟩ = true := by decide
example : townshipCorrectionRequired ⟨false, false, false, true, true, true, false, true⟩ = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市农村自建房屋质量管理办法»
