import Std

/- 《兰州经济技术开发区条例》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128073e70490a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州经济技术开发区条例»

/- 原文
第二条　兰州经济技术开发区（以下简称开发区）是经国务院批准设立的国家级经济技术开发区。　　开发区实行"一区多园"模式，是以发展高新技术产业、现代制造业、高附加值服务业为主的综合性产业园区，是发展循环经济、培育产业集聚、扩大对外开放的示范园区，是进行管理体制改革和制度创新的特定区域。
-/

/- 开发区定位。开发区由国务院批准设立，实行一区多园 -/
def recordedZoneStructure (stateCouncilApproval oneZoneMultipleParks : Bool) : Bool :=
  stateCouncilApproval && oneZoneMultipleParks

inductive ZoneObjective where
  | highTechnology | modernManufacturing | highValueServices
  | circularEconomy | industryClusters | externalOpening
  | managementReform | institutionalInnovation

inductive ObjectiveRole where
  | principalIndustry | demonstration | reform

def objectiveRole : ZoneObjective → ObjectiveRole
  | .highTechnology | .modernManufacturing | .highValueServices => .principalIndustry
  | .circularEconomy | .industryClusters | .externalOpening => .demonstration
  | .managementReform | .institutionalInnovation => .reform

example : objectiveRole .circularEconomy = .demonstration := rfl

theorem approved_multi_park_development_zone :
    recordedZoneStructure true true = true := rfl

example : recordedZoneStructure true false = false := rfl
example : recordedZoneStructure false true = false := rfl

/- 原文
第十六条　开发区管委会根据市人民政府授权，对开发区建筑市场履行监督管理职责，依法办理施工审批。
-/

/- 建筑市场监督与施工审批。开发区管委会按市政府授权监督区内建筑市场，依法办理施工审批 -/
def constructionOversight (cityAuthorization insideZone : Bool) : Bool :=
  cityAuthorization && insideZone

def constructionApprovalDuty (cityAuthorization insideZone lawfulProcessing : Bool) : Bool :=
  constructionOversight cityAuthorization insideZone && lawfulProcessing

theorem approval_requires_legal_processing (authorized inside : Bool) :
    constructionApprovalDuty authorized inside false = false := by
  cases authorized <;> cases inside <;> rfl

example : constructionApprovalDuty true true true = true := rfl
example : constructionApprovalDuty false true true = false := rfl

end LocalLaw.«甘肃省».«兰州市».«兰州经济技术开发区条例»
