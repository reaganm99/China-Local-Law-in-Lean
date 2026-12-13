import Std

/- 《盘锦市殡葬管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市殡葬管理条例»

/- 原文
第十五条　禁止在公墓以外建造坟墓。
县（区）人民政府应当对本行政区域公墓以外尚未迁移的坟墓加强管理，确定坟墓管理单位，明确管理责任，制定规划逐步迁移，或者就地深埋，不留坟头墓碑。受国家保护的具有历史、艺术、科学价值的坟墓除外。
违反第一款规定，由民政部门责令限期改正；逾期不改正的，由自然资源、水利、林业等主管部门按照土地管理、基本农田保护、河道管理、森林等法律、法规处罚。
-/

/- 第二款既有坟墓管理。县区政府对辖区公墓外未迁移坟墓负管理责任，受国家保护的历史、艺术、科学价值坟墓除外 -/
def graveManagementApplies (inJurisdiction outsideCemetery notRelocated protectedGrave : Bool) : Bool :=
  inJurisdiction && outsideCemetery && notRelocated && !protectedGrave

theorem protectedGraveExcluded (inJurisdiction outsideCemetery notRelocated : Bool) :
    graveManagementApplies inJurisdiction outsideCemetery notRelocated true = false := by
  simp [graveManagementApplies]

example : graveManagementApplies true true true false = true := by decide
example : graveManagementApplies true true true true = false := by decide

/- 原文
第十六条　因建设需要迁移坟墓的，建设单位应当按照相关法律、法规和公平公正原则制定迁移补偿方案，承担迁移补偿费用，并按照下列方式处理：
（一）有联系人的，直接通知相关联系人；无联系人的，在本市主要媒体和坟墓所在地发布、张贴迁坟公告，通知相关联系人在六十日内认领，选定迁移补偿方式，办理迁移手续；
（二）公告期限届满无人认领的，由建设单位绘图、摄影摄像、建档立册后起葬，土葬遗体予以火化，并与殡仪馆、公墓、骨灰堂等殡葬服务单位签订协议，将骨灰和档案交其保管；
（三）超过两年仍无人认领的，由保管单位公告六十日后，按照节地生态方式安葬。
本条例施行后违法新建坟墓以及扩建坟墓增加的部分，不纳入补偿范围。
-/

/- 首段及末款的迁移补偿范围。因建设迁移坟墓时，本条例施行后违法新建的坟墓和扩建增加的部分排除在补偿范围外。通过这项排除条件的核对，不能单独推出具有补偿资格。 -/
def notExcludedByLastParagraph
    (constructionRelocation illegalNewAfterEffective expandedPartAfterEffective : Bool) : Bool :=
  constructionRelocation && !illegalNewAfterEffective && !expandedPartAfterEffective

theorem constructionRelocationInScope
    (constructionRelocation illegalNewAfterEffective expandedPartAfterEffective : Bool)
    (hConstruction : constructionRelocation = true)
    (hNew : illegalNewAfterEffective = false) (hExpanded : expandedPartAfterEffective = false) :
    notExcludedByLastParagraph constructionRelocation illegalNewAfterEffective
      expandedPartAfterEffective = true := by
  simp [notExcludedByLastParagraph, hConstruction, hNew, hExpanded]

example : notExcludedByLastParagraph true false false = true := by decide
example : notExcludedByLastParagraph true false true = false := by decide
example : notExcludedByLastParagraph true true false = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市殡葬管理条例»
