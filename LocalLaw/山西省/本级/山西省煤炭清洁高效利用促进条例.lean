import Std

/- 《山西省煤炭清洁高效利用促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
-/

namespace LocalLaw.«山西省».«本级».«山西省煤炭清洁高效利用促进条例»

/- 原文
第二十条　[省人民政府应当制定煤矸石井下充填、地面回填等技术标准，规范煤矸石综合利用。]{.mark}
[将煤矸石和粉煤灰用于绿色建材生产和工程建设的，县级以上人民政府应当给予支持。]{.mark}
-/

/- 县级以上人民政府对资源利用的支持。分别记录煤矸石、粉煤灰在绿色建材生产和工程建设中的用途，以两类材料和两类用途均满足的情形建模 -/
def coversBothResourceUses (gangueUsed flyAshUsed greenMaterials construction : Bool) :
    Bool :=
  gangueUsed && flyAshUsed && greenMaterials && construction

def governmentSupportRequired (countyLevelOrAbove qualifyingUse : Bool) : Bool :=
  countyLevelOrAbove && qualifyingUse

theorem qualifyingUseRequiresGovernmentSupport (countyLevelOrAbove : Bool) :
    governmentSupportRequired countyLevelOrAbove (coversBothResourceUses true true true true) =
      countyLevelOrAbove := by
  cases countyLevelOrAbove <;> decide

example : governmentSupportRequired true (coversBothResourceUses true true true true) =
    true := by decide

example : governmentSupportRequired false (coversBothResourceUses true true true true) =
    false := by decide

/- 原文
第二十六条　[省人民政府能源主管部门应当建立煤炭清洁高效利用公共服务平台，向社会提供法律法规、政策文件、标准规范、金融服务、权益保障等信息咨询服务。]{.mark}
-/

/- 公共服务平台与社会信息咨询。省人民政府能源主管部门须建平台，并向社会提供包括权益保障在内的所列五类信息咨询 -/
structure PublicConsultation where
  platformEstablished : Bool
  legalRules : Bool
  policyDocuments : Bool
  standards : Bool
  financialServices : Bool
  rightsProtection : Bool

def providesRequiredConsultation (service : PublicConsultation) : Bool :=
  service.platformEstablished && service.legalRules && service.policyDocuments &&
    service.standards && service.financialServices && service.rightsProtection

theorem platformWithoutRightsInformationIsInsufficient (service : PublicConsultation)
    (missing : service.rightsProtection = false) :
    providesRequiredConsultation service = false := by
  simp [providesRequiredConsultation, missing]

example : providesRequiredConsultation ⟨true, true, true, true, true, true⟩ =
    true := by decide

example : providesRequiredConsultation ⟨true, true, true, true, true, false⟩ =
    false := by decide

end LocalLaw.«山西省».«本级».«山西省煤炭清洁高效利用促进条例»
