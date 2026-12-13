import Std

/- 《驻马店市饮用水水源保护条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市饮用水水源保护条例»

/- 原文
第三条　饮用水水源保护坚持保护优先、预防为主、综合治理、公众参与、损害担责原则。
-/

/- 水源保护工作原则。核对保护优先、预防为主、综合治理、公众参与及损害担责。 -/
def reflectsPrinciples (priority prevention integrated publicInput liability : Bool) : Bool :=
  liability && priority && prevention && integrated && publicInput

theorem principles_require_damage_responsibility (priority prevention integrated publicInput :
    Bool) : reflectsPrinciples priority prevention integrated publicInput false = false := rfl

example : reflectsPrinciples true true true true true = true := rfl
example : reflectsPrinciples true false true true true = false := rfl

/- 原文
第四条　饮用水水源保护工作实行统一领导、分级负责、属地管理和部门依法履职相结合的管理体制。
-/

/- 水源保护管理体制。各级履责和属地管理与统一领导、部门依法履职结合。 -/
def reflectsManagementSystem (unifiedLead gradedResponsibility territorial lawfulAgencyDuties :
    Bool) : Bool :=
  territorial && unifiedLead && gradedResponsibility && lawfulAgencyDuties

theorem system_requires_territorial_management (lead graded lawful : Bool) :
    reflectsManagementSystem lead graded false lawful = false := rfl

example : reflectsManagementSystem true true true true = true := rfl
example : reflectsManagementSystem true true true false = false := rfl

/- 原文
第二十二条　市人民政府和饮用水水源所在地县级人民政府其他有关部门应当履行下列职责：
（一）农业农村主管部门加强对饮用水水源保护区内种植业的监督管理，指导农民发展绿色农业和科学施用农药、肥料，实行秸秆还田或者综合利用，减少农业面源污染；
（二）畜牧主管部门根据饮用水水源保护专项规划，科学合理的划定禁养区、限养区，指导、服务畜禽养殖废弃物的综合利用；
（三）公安机关负责饮用水水源保护区内的治安管理、危险品车辆通行管理以及环境污染犯罪案件的查处；
（四）自然资源和规划主管部门负责饮用水水源保护区内土地、矿产资源的使用审批和监督管理，审批事项应当符合饮用水水源保护相关规定；
（五）住房城乡建设主管部门负责指导饮用水水源保护区内的村镇建设管理、人居生态环境改善，监督污水、垃圾收集处理设施的建设与运行；
（六）林业主管部门负责组织实施林业生态保护和修复，环水库周边的贫瘠土地等实行退耕还林还草，规划建设湿地保护区、水源涵养林、生态隔离带等；
（七）卫生健康主管部门负责饮用水水质的卫生监督监测和评价工作，并做好饮用水水源保护区内介水传染病的监测预防，防止介水传染病病原体危害水源事故的发生；
（八）海事管理机构负责饮用水水源保护区内的船舶、码头的管理。
政府其他有关职能部门，应当按照各自职责依法做好饮用水水源保护工作。
-/

/- 第四项所列土地和矿产资源使用审批。保护区内土地和矿产资源使用由自然资源和规划主管部门审批，审批事项须符合保护规定。 -/
inductive ResourceUse where
  | land | mineral | other

def meetsResourceApprovalRule (resource : ResourceUse)
    (inProtectedArea protectionCompliant : Bool) : Bool :=
  match resource with
  | .land | .mineral => inProtectedArea && protectionCompliant
  | .other => false

theorem mineral_approval_requires_protection_compliance :
    meetsResourceApprovalRule .mineral true false = false := rfl

example : meetsResourceApprovalRule .land true true = true := rfl
example : meetsResourceApprovalRule .land false true = false := rfl

/- 原文
第三十七条　本条例中下列用语的含义：
（一）汇水面积是指雨水流向同一山谷的受雨面积。
（二）兴利水位线是指水库在正常运用情况下，为满足兴利要求在开始供水时应当蓄到的水位，亦称正常蓄水位。
（三）介水传染病是指由存在于人类粪便、污水和垃圾中的病原体污染水源，人们接触或者饮用后所导致的传染病，又称水性传染病。介水传染病病原体主要有三类：细菌、病毒和原虫。
-/

/- 第一项汇水面积定义。将受雨且雨水流入所指同一山谷的地块计入汇水面积。 -/
def countsTowardCatchment (receivedRain : Bool) (drainageValley targetValley : Nat) : Bool :=
  receivedRain && (drainageValley == targetValley)

theorem other_valley_excluded (drainage target : Nat) (h : drainage ≠ target) :
    countsTowardCatchment true drainage target = false := by
  simp [countsTowardCatchment, h]

example : countsTowardCatchment true 2 2 = true := rfl
example : countsTowardCatchment false 2 2 = false := rfl

end LocalLaw.«河南省».«驻马店市».«驻马店市饮用水水源保护条例»
