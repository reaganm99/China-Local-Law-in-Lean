import Std

/- 《十堰市恐龙地质遗迹保护条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市恐龙地质遗迹保护条例»

/- 原文
第一条　为了加强恐龙地质遗迹保护，促进科学研究、合理利用，根据《中华人民共和国生态环境法典》、《古生物化石保护条例》、《中华人民共和国自然保护区条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。保护、科研、合理利用为并列的立法目的。 -/
def purposeComplete (protection research rationalUse : Bool) : Bool :=
  protection && research && rationalUse

theorem purposeIncludesRationalUse (use : Bool) :
    purposeComplete true true use = true ↔ use = true := by
  cases use <;> decide

example : purposeComplete true true true = true := by decide
example : purposeComplete true true false = false := by decide

/- 原文
第九条　市自然资源主管部门负责组织成立十堰市恐龙地质遗迹保护专家委员会，专家委员会主要承担以下工作：
（一）提出制定恐龙地质遗迹保护的规划、利用、管理等方针政策的意见建议；
（二）提供专业技术指导；
（三）为恐龙化石自然保护区、涉及恐龙地质遗迹的地质公园和博物馆等建设和管理提供咨询服务；
（四）参与推广恐龙地质遗迹保护、管理适用的先进技术，开展专业培训，普及科学知识；
（五）对新发现的恐龙地质遗迹进行初步评估；
（六）协助建立重点保护的恐龙化石档案和数据库；
（七）其他需要承担的工作。
专家委员会应当接受国家、省级古生物化石专家委员会的专业指导。
-/

/- 专家委员会组建。市自然资源主管部门负责组织成立专家委员会。 -/
def formationCompliance (formation organizedByMunicipalNaturalResources : Bool) : Bool :=
  !formation || organizedByMunicipalNaturalResources

theorem formationComplianceRequiresOrganizedbymunicipalnaturalresources (organizedByMunicipalNaturalResources : Bool) :
    formationCompliance true organizedByMunicipalNaturalResources = true ↔ organizedByMunicipalNaturalResources = true := by
  cases organizedByMunicipalNaturalResources <;> decide

example : formationCompliance true true = true := by decide
example : formationCompliance true false = false := by decide

/- 原文
第十八条　在恐龙地质遗迹富集的自然保护区设立的管理机构，负责保护区内恐龙地质遗迹的具体管理和保护工作。
-/

/- 保护区管理机构职责。富集遗迹的自然保护区所设管理机构负责区内具体管理和保护。 -/
def reserveDutyCompliance (designatedReserveManager managesAndProtectsRelics : Bool) : Bool :=
  !designatedReserveManager || managesAndProtectsRelics

theorem reserveDutyComplianceRequiresManagesandprotectsrelics (managesAndProtectsRelics : Bool) :
    reserveDutyCompliance true managesAndProtectsRelics = true ↔ managesAndProtectsRelics = true := by
  cases managesAndProtectsRelics <;> decide

example : reserveDutyCompliance true true = true := by decide
example : reserveDutyCompliance true false = false := by decide

/- 原文
第二十二条　建立日常巡查制度，加强对保护区的管理和保护。
-/

/- 日常巡查制度。保护区管理和保护应建立日常巡查制度。 -/
def patrolSystemCompliance (protectedArea patrolSystemEstablished : Bool) : Bool :=
  !protectedArea || patrolSystemEstablished

theorem patrolSystemComplianceRequiresPatrolsystemestablished (patrolSystemEstablished : Bool) :
    patrolSystemCompliance true patrolSystemEstablished = true ↔ patrolSystemEstablished = true := by
  cases patrolSystemEstablished <;> decide

example : patrolSystemCompliance true true = true := by decide
example : patrolSystemCompliance true false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市恐龙地质遗迹保护条例»
