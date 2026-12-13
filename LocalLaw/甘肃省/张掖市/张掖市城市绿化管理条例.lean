import Std

/- 《张掖市城市绿化管理条例》
张掖市人民代表大会常务委员会 · 索引公布日 2025-12-03，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市城市绿化管理条例»

/- 原文
第十九条　绿化管理责任人应当履行下列职责，并且在显著位置设置公示牌，向社会公开绿化管理责任及管护内容等信息，接受社会监督：
（一）按照相关标准和技术规范实施浇灌、施肥、修剪、有害生物防治、绿化设施日常维护，并做好绿化废弃物处置；
（二）发现损害城市绿化行为的，及时劝阻、制止、报告城市绿化行政主管部门或者其他相关部门和单位；
（三）植物死亡的，及时予以补植；
（四）发现树木妨碍交通，危害人身、财产、建筑物、相关设施安全的，及时采取措施消除安全隐患；
（五）在危险区域设置警示标识，配备救援设备，加强安全监管；
（六）建立养护管理档案；
（七）其他法定和约定的职责。
-/

/- 绿化管理责任信息公示。在显著位置设置公示牌，向社会公开管护内容及管理责任等信息。 -/
def greenMaintenanceDisclosure (prominentSign responsibilityPublished carePublished : Bool) : Bool :=
  prominentSign && responsibilityPublished && carePublished

theorem greenMaintenanceDisclosureCases : greenMaintenanceDisclosure true true true = true ∧ greenMaintenanceDisclosure true true false = false := by decide

example : greenMaintenanceDisclosure true true true = true := by decide
example : greenMaintenanceDisclosure true true false = false := by decide

/- 原文
第二十四条　有下列情形之一且树木无法迁移或者无迁移价值又确需砍伐的，应当事先征得树木产权人或者管理责任人的同意，经城市绿化行政主管部门批准后方可砍伐，并按照国家有关规定补植树木或者采取其他补救措施。
（一）树木对人身、居住和交通安全或者其他设施构成威胁的；
（二）树木严重影响居民采光、通风的；
（三）城市建设需要；
（四）法律、法规规定的其他情形。
-/

/- 城市绿化树木砍伐审批。有列举事由、无法迁移或无迁移价值且确需砍伐时，须先经产权人或责任人同意并获主管部门批准。 -/
def treeFellingAllowed (listedGround movable hasRelocationValue necessary ownerConsent managerConsent approved : Bool) : Bool :=
  listedGround && (!movable || !hasRelocationValue) && necessary && (ownerConsent || managerConsent) && approved

theorem treeFellingAllowedCases : treeFellingAllowed true false true true true false true = true ∧ treeFellingAllowed true false true true true false false = false := by decide

example : treeFellingAllowed true false true true true false true = true := by decide
example : treeFellingAllowed true false true true true false false = false := by decide

/- 原文
第二十八条　城市绿化禁止使用未经植物检疫、带有危险性病虫害的林木种苗和其他繁殖材料进行育苗或者种植。
城市绿化行政主管部门发现城市绿地发生林业有害生物危害时，及时报告林草主管部门进行有害生物防治。
林草主管部门应当加强城市绿地内有害生物调查、监测和预报工作，做好防治技术指导和服务工作。
-/

/- 城市绿地发现危害后的部门报告。城市绿化行政主管部门发现城市绿地林业有害生物危害时，及时报告林草主管部门。 -/
def forestryReportDue (urbanGreenSpace hazardDiscovered : Bool) : Bool :=
  urbanGreenSpace && hazardDiscovered

theorem forestryReportDueCases : forestryReportDue true true = true ∧ forestryReportDue true false = false := by decide

example : forestryReportDue true true = true := by decide
example : forestryReportDue true false = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖市城市绿化管理条例»
