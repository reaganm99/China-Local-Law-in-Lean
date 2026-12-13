import Std

/- 《汉中市张骞墓保护条例》
汉中市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市张骞墓保护条例»

/- 原文
第三条　张骞墓的保护与管理应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与当地社会经济发展、人民群众生产生活的关系。
-/

/- 保护管理方针。保护与管理贯彻保护为主、抢救第一、合理利用和加强管理的方针。 -/
def tombManagementPrinciples (prioritizesProtection rescueFirst reasonableUse strongerManagement : Bool) : Bool :=
  prioritizesProtection && rescueFirst && reasonableUse && strongerManagement

theorem fourManagementPrinciplesSatisfied : tombManagementPrinciples true true true true = true := by decide

example : tombManagementPrinciples true true true true = true := fourManagementPrinciplesSatisfied
example : tombManagementPrinciples true false true true = false := by decide

/- 原文
第九条　张骞墓的保护对象包括：
（一）张骞墓本体；
（二）附属文物：
（1）石兽两尊；
（2）汉博望侯张公骞墓碑；
（3）汉博望侯墓碑记碑；
（4）后裔碑；
（5）增修汉博望侯张公墓道碑记碑。
（三）张骞墓保护管理机构收藏、保管、登记的文物藏品和重要资料；
（四）张骞墓保护范围内的古树名木及其生存的生态环境；
（五）保护范围和建设控制地带内与张骞墓有关的其他具有历史、艺术、科学价值的文物。
-/

/- 第四项古树名木及生存环境。保护范围内的古树名木及其生存的生态环境属于保护对象。 -/
def treeRelatedProtection (withinArea ancientOrNotableTree associatedHabitat : Bool) : Bool :=
  withinArea && (ancientOrNotableTree || associatedHabitat)

theorem ancientTreeWithinAreaProtected : treeRelatedProtection true true false = true := by decide

example : treeRelatedProtection true true false = true := ancientTreeWithinAreaProtected
example : treeRelatedProtection false true false = false := by decide

/- 原文
第十条　除法律法规另有规定外，张骞墓保护范围内禁止下列行为：
（一）在文物及其保护设施上张贴、涂写、刻划、攀登、踩踏；
（二）排放污水、挖沙取土取石、修建坟墓、倾倒垃圾和其他可能损害文物安全的行为；
（三）存放易燃、易爆等危险物品；
（四）设置户外广告设施，修建人造景点和其他与张骞墓保护无关的工程。
-/

/- 第四项户外广告设施。除法律法规另有规定外，保护范围内禁止设置户外广告设施。 -/
def outdoorAdvertisementProhibited (insideProtectionArea installsAdvertising statutoryException : Bool) : Bool :=
  insideProtectionArea && installsAdvertising && !statutoryException

theorem advertisingInAreaProhibitedByDefault : outdoorAdvertisementProhibited true true false = true := by decide

example : outdoorAdvertisementProhibited true true false = true := advertisingInAreaProhibitedByDefault
example : outdoorAdvertisementProhibited true true true = false := by decide

/- 原文
第十一条　在张骞墓保护范围内，不得进行与文物保护无关的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行下列工程或者作业的，应当制定文物保护工程方案，依照法定程序和权限报请批准，并保证张骞墓保护对象的安全。
（一）新建、改建、扩建张骞墓保护设施的；
（二）实施修缮、保养文物工程的；
（三）铺设通信、供电、供水、供气、排污管线的；
（四）设置防火、防雷、防盗设施和修建防洪工程的；
（五）实施环境整治工程的；
（六）其他有关张骞墓保护的建设工程。
-/

/- 特殊工程报批程序。在保护范围内因特殊情况需要实施列举工程时，应制定文物保护工程方案、依法报批并保证保护对象安全。 -/
def specialProjectProcedureSatisfied (protectionPlan lawfulApproval protectsObjects : Bool) : Bool :=
  protectionPlan && lawfulApproval && protectsObjects

theorem planWithoutApprovalInsufficient : specialProjectProcedureSatisfied true false true = false := by decide

example : specialProjectProcedureSatisfied true false true = false := planWithoutApprovalInsufficient
example : specialProjectProcedureSatisfied true true true = true := by decide

/- 原文
第十四条　张骞墓保护范围内的古树名木应当造册登记，按照保护规划进行抚育管理和保护，禁止砍伐、损毁、擅自移植以及法律法规规定的其他损害行为，禁止破坏古树名木及其生存的生态环境。
-/

/- 古树名木造册登记。保护范围内的古树名木应当造册登记。 -/
def treeRegistrationRequired (inProtectionArea ancientOrNotable : Bool) : Bool :=
  inProtectionArea && ancientOrNotable

theorem protectedAncientTreeRequiresRegistration : treeRegistrationRequired true true = true := by decide

example : treeRegistrationRequired true true = true := protectedAncientTreeRequiresRegistration
example : treeRegistrationRequired false true = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市张骞墓保护条例»
