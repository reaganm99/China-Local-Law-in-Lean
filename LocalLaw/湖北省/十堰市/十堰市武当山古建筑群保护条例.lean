import Std

/- 《十堰市武当山古建筑群保护条例》
十堰市人民代表大会常务委员会 · 索引公布日 2017-08-11，施行日 2017-09-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市武当山古建筑群保护条例»

/- 原文
第三条　本条例所称的武当山古建筑群，包括太和宫、紫霄宫、五龙宫等六十六处全国重点文物保护单位的武当山古建筑及建筑遗址。
-/

/- 列举的三处古建筑。太和宫、紫霄宫、五龙宫属于武当山古建筑群。 -/
inductive Site where
  | taihe | zixiao | wulong | other
  deriving DecidableEq

def ancientGroupMember (site : Site) (otherwiseDesignated : Bool) : Bool :=
  match site with
  | .taihe | .zixiao | .wulong => true
  | .other => otherwiseDesignated

theorem namedPalacesIncluded (flag : Bool) :
    ancientGroupMember .taihe flag = true ∧
    ancientGroupMember .zixiao flag = true ∧
    ancientGroupMember .wulong flag = true := by
  cases flag <;> decide

example : ancientGroupMember .wulong false = true := by decide
example : ancientGroupMember .other false = false := by decide

/- 原文
第五条　武当山古建筑群的保护区域，分为保护范围和建设控制地带。
各处武当山古建筑及建筑遗址保护范围和建设控制地带的四至边界，以湖北省人民政府批准公布的范围为准。
-/

/- 法定区域的边界依据。保护范围和建设控制地带的边界以省政府批准公布的范围为准。 -/
def boundaryCompliance (statutoryZoneBoundary provinciallyApprovedAndPublished : Bool) : Bool :=
  !statutoryZoneBoundary || provinciallyApprovedAndPublished

theorem boundaryComplianceRequiresProvinciallyapprovedandpublished (provinciallyApprovedAndPublished : Bool) :
    boundaryCompliance true provinciallyApprovedAndPublished = true ↔ provinciallyApprovedAndPublished = true := by
  cases provinciallyApprovedAndPublished <;> decide

example : boundaryCompliance true true = true := by decide
example : boundaryCompliance true false = false := by decide

/- 原文
第十四条　在武当山古建筑群保护范围内，不得进行工程建设或者爆破、钻探、挖掘等作业。
因特殊情况需要，在武当山古建筑群保护范围内建设与古建筑群有关的建筑物、构筑物或者进行爆破、钻探、挖掘等作业的，必须依法报请批准,
并保证古建筑的安全。
-/

/- 特殊情形建设的报批。保护范围内特殊情形下建设与古建筑群有关的建筑物或构筑物，必须依法报批。 -/
def specialConstructionApproval (specialRelatedConstruction lawfullyApproved : Bool) : Bool :=
  !specialRelatedConstruction || lawfullyApproved

theorem specialConstructionApprovalRequiresLawfullyapproved (lawfullyApproved : Bool) :
    specialConstructionApproval true lawfullyApproved = true ↔ lawfullyApproved = true := by
  cases lawfullyApproved <;> decide

example : specialConstructionApproval true true = true := by decide
example : specialConstructionApproval true false = false := by decide

/- 原文
第十九条　武当山古建筑群管理使用单位应当对其所管理使用的古建筑及附属文物采取下列保护措施：
（一）制定并实施保护管理工作制度；
（二）按照国家有关规定配备防火、防盗、防自然损坏的设施；
（三）其法定代表人离任时按照古建筑附属文物档案移交文物，不得将文物赠与、出租或者出售给其他单位、个人；
（四）开展白蚁、蜂类等危及木质建筑安全的有害生物防治和石质建筑材料风化防治工作；
（五）对参观游览场所的重要文物、重要构件及易磨损木质地面等设置保护性设施；
（六）维护职责范围内的治安秩序、消防安全、环境卫生等；
（七）管理教育工作人员和游客，增强文物保护意识；
（八）其他应当采取的文物保护措施。
-/

/- 法定代表人离任移交。法定代表人离任时，管理使用单位应按古建筑附属文物档案移交文物。 -/
def artifactHandoverCompliance (representativeLeaves artifactsHandedOverPerFile : Bool) : Bool :=
  !representativeLeaves || artifactsHandedOverPerFile

theorem artifactHandoverComplianceRequiresArtifactshandedoverperfile (artifactsHandedOverPerFile : Bool) :
    artifactHandoverCompliance true artifactsHandedOverPerFile = true ↔ artifactsHandedOverPerFile = true := by
  cases artifactsHandedOverPerFile <;> decide

example : artifactHandoverCompliance true true = true := by decide
example : artifactHandoverCompliance true false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市武当山古建筑群保护条例»
