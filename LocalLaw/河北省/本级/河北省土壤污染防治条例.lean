import Std

/- 《河北省土壤污染防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
-/

namespace LocalLaw.«河北省».«本级».«河北省土壤污染防治条例»

/- 原文
第六十六条　生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门，应当对土壤污染违法行为加强监督检查，有权对从事可能造成土壤污染活动的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查、取样，要求被检查者提供有关资料、就有关问题作出说明。被检查者应当配合检查，如实反映情况，提供必要的资料，不得拒绝、阻挠检查。实施现场检查的部门、机构及其工作人员应当为被检查者保守商业秘密、个人隐私和个人信息。
-/

/- 现场检查保密义务。实施现场检查的部门、机构及其工作人员对被检查者的商业秘密、个人隐私和个人信息保密 -/
inductive InspectionInformation where
  | tradeSecret | personalPrivacy | personalInformation | other

def inspectionConfidentialityRequired
    (conductsOnsiteInspection belongsToInspectedParty : Bool)
    (information : InspectionInformation) : Bool :=
  conductsOnsiteInspection && belongsToInspectedParty && (match information with
    | .tradeSecret | .personalPrivacy | .personalInformation => true
    | .other => false)

theorem inspectorMustProtectAllListedInformation :
    inspectionConfidentialityRequired true true .tradeSecret = true ∧
    inspectionConfidentialityRequired true true .personalPrivacy = true ∧
    inspectionConfidentialityRequired true true .personalInformation = true := by decide

example : inspectionConfidentialityRequired true true .personalPrivacy = true := by decide
example : inspectionConfidentialityRequired true false .tradeSecret = false := by decide
example : inspectionConfidentialityRequired false true .personalInformation = false := by decide

/- 原文
第七十一条　对严重污染环境或者造成重大社会影响的土壤环境违法案件，省人民政府生态环境等有关部门应当督促案件发生地人民政府或者生态环境等相关部门办理，并向社会公开办理结果，接受公众监督。
-/

/- 重大土壤环境违法案件督办与公开。土壤环境违法案件严重污染环境或者造成重大社会影响时，省人民政府有关部门督促属地办理并公开办理结果、接受公众监督 -/
def provincialSupervisionAndDisclosureRequired
    (soilViolationCase seriousEnvironmentalPollution majorSocialImpact : Bool) : Bool :=
  soilViolationCase && (seriousEnvironmentalPollution || majorSocialImpact)

theorem eitherImpactTriggersSupervisionAndDisclosure (pollution impact : Bool) :
    provincialSupervisionAndDisclosureRequired true pollution impact = true ↔
      pollution = true ∨ impact = true := by
  cases pollution <;> cases impact <;> decide

example : provincialSupervisionAndDisclosureRequired true false true = true := by decide
example : provincialSupervisionAndDisclosureRequired true false false = false := by decide
example : provincialSupervisionAndDisclosureRequired false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省土壤污染防治条例»
