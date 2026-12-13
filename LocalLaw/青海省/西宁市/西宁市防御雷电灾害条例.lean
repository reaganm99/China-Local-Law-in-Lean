import Std

/- 《西宁市防御雷电灾害条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市防御雷电灾害条例»

/- 原文
第十三条　发（变）电设施和电力线路及相关辅助设施的雷电防护装置的检测工作，由具备资质和资格的检测机构的技术人员进行检测。
-/

/- 发变电设施及电力线路相关防雷装置的检测人员条件。条文所列防雷装置由符合资质资格要求的检测机构技术人员检测。 -/
def meetsElectricalLightningInspectionRequirements
    (institutionMeetsQualifications isItsTechnician : Bool) : Bool :=
  institutionMeetsQualifications && isItsTechnician

theorem qualifiedInstitutionAloneIsInsufficient :
    meetsElectricalLightningInspectionRequirements true false = false := rfl

example : meetsElectricalLightningInspectionRequirements true true = true := by decide
example : meetsElectricalLightningInspectionRequirements false true = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市防御雷电灾害条例»
