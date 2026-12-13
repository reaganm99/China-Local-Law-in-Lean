import Std

/- 《朔州市农村自建房管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2022-02-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市农村自建房管理条例»

/- 原文
第十五条　村民在原有合法来源的宅基地上，申请对房屋进行改建、扩建和翻建的，实行申报承诺制，并应当向农村集体经济组织提供下列申请材料:
（一）农村宅基地建房规划许可申请表；
（二）宅基地证明文件；
（三）申请人身份证和家庭户口簿复印件；
（四）农村自建房符合规划管理要求的承诺书；
（五）选用符合本条例规定的设计图纸。
-/

/- 在原有合法来源宅基地上改建、扩建和翻建所需的申报材料。在已经适用申报承诺制的情形下，核验五类材料，并分别核验身份证和家庭户口簿复印件。 -/
def declarationMaterialsComplete
    (form homesteadProof identityCopy householdRegisterCopy planningCommitment compliantDesign : Bool) : Bool :=
  form && homesteadProof && identityCopy && householdRegisterCopy && planningCommitment && compliantDesign

theorem householdRegisterCopyRequired
    (form homesteadProof identityCopy planningCommitment compliantDesign : Bool) :
    declarationMaterialsComplete form homesteadProof identityCopy false planningCommitment compliantDesign = false := by
  simp [declarationMaterialsComplete]

example : declarationMaterialsComplete true true true true true true = true := by decide
example : declarationMaterialsComplete true true true false true true = false := by decide

/- 原文
第十八条　建房人应当从下列图纸中选用设计图：
（一）政府相关部门免费提供的通用图册内的设计图；
（二）由符合要求的从业人员修改后的通用设计图或者绘制的设计图；
（三）由有资质的单位编制的设计图。
-/

/- 农村自建房设计图的选用来源。以政府相关部门免费提供的通用图册、由符合要求的从业人员修改通用图或绘制设计图、或者由有资质单位编制为可选来源。 -/
def designSourceAccepted
    (freeGovernmentCatalogue modifiedByQualifiedPractitioner drawnByQualifiedPractitioner
      preparedByQualifiedOrganization : Bool) : Bool :=
  freeGovernmentCatalogue || modifiedByQualifiedPractitioner || drawnByQualifiedPractitioner ||
    preparedByQualifiedOrganization

theorem qualifiedOrganizationDesignAccepted
    (freeGovernmentCatalogue modifiedByQualifiedPractitioner drawnByQualifiedPractitioner : Bool) :
    designSourceAccepted freeGovernmentCatalogue modifiedByQualifiedPractitioner
      drawnByQualifiedPractitioner true = true := by
  simp [designSourceAccepted]

example : designSourceAccepted false true false false = true := by decide
example : designSourceAccepted false false false false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市农村自建房管理条例»


/- 《朔州市农村自建房管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2022-02-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市农村自建房管理条例».Extra21

/- 原文
第二十一条　农村自建房施工方应当按照设计图纸、技术标准和操作规程施工，保证施工安全和工程质量。
-/

/- 农村自建房施工方的合规职责。施工方按设计图纸、适用标准和规程施工并保证安全及质量 -/
def ruralSelfBuildContractorDuty (ruralSelfBuildContractor followsDrawings followsStandardsAndProcedures ensuresSafetyAndQuality : Bool) : Bool :=
  ruralSelfBuildContractor && followsDrawings && followsStandardsAndProcedures && ensuresSafetyAndQuality

theorem ruralSelfBuildContractorDutyBoundary :
    ruralSelfBuildContractorDuty true true true true = true ∧ ruralSelfBuildContractorDuty true true true false = false := by decide

example : ruralSelfBuildContractorDuty true true true true = true := by decide
example : ruralSelfBuildContractorDuty true true true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市农村自建房管理条例».Extra21
