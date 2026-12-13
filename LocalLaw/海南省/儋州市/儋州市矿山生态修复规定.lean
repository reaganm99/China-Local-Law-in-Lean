import Std

/- 《儋州市矿山生态修复规定》
儋州市人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
-/

namespace LocalLaw.«海南省».«儋州市».«儋州市矿山生态修复规定»

/- 原文
第六条　矿产资源开发利用造成生态环境破坏的，采矿权人应当履行矿山生态修复义务，不因采矿权出租、抵押、终止而免除；违反法律规定开采矿产资源的，非法开采行为人除依法承担相应法律责任外，还应当履行生态修复义务。
责任人灭失或者难以确定的，或者政策性关闭时确定由政府承担治理恢复责任的废弃矿山（以下统称历史遗留矿山）由市人民政府承担生态修复责任并组织实施。
-/

/- 矿山生态修复责任归属。采矿权人因开发利用造成生态破坏承担修复义务，采矿权变动不免责；非法开采者还承担修复义务；历史遗留矿山由市政府负责并组织修复 -/
def rightsHolderRestores (developmentCausedDamage _leased _mortgaged _ended : Bool) : Bool :=
  developmentCausedDamage

def illegalMinerComplies (illegalMining legalLiabilityFulfilled restorationFulfilled : Bool) : Bool :=
  !illegalMining || (legalLiabilityFulfilled && restorationFulfilled)

def cityGovernmentRestores (responsiblePartyGone difficultToIdentify policyClosureAssignedToGovernment abandoned : Bool) : Bool :=
  abandoned && (responsiblePartyGone || difficultToIdentify || policyClosureAssignedToGovernment)

theorem miningRightChangesDoNotReleaseRestoration (leased mortgaged ended : Bool) :
    rightsHolderRestores true leased mortgaged ended = true := rfl

example : cityGovernmentRestores false true false true = true := by decide
example : cityGovernmentRestores false false false true = false := by decide
example : illegalMinerComplies true true false = false := by decide

/- 原文
第七条　修复责任人应当根据实际情况，采取下列措施治理、修复矿产资源开发利用活动对生态环境造成的影响和损害：
（一）对矿区及其周边采取清除危岩、削坡减荷、加固坡面、修建挡护设施和截（排）水沟、集水池等措施；
（二）对可能被损毁的耕地、林地、草地等，进行表土剥离、集中存放和再利用，优先用于复垦土地的土壤改良；
（三）对植被破坏后裸露的山体等进行生态复绿，对开采活动造成的岩坑、已经塌陷的采空区或者勘查矿产资源遗留的钻孔、探槽等进行封闭、回填、复垦或者综合利用，对不能及时进行回填的采空区，应当采取安全防范措施；
（四）对尾矿库采取防渗漏、防扬散、防溃坝等措施，及时进行土地复垦或者生态复绿后闭库销号；
（五）其他治理修复措施。
-/

/- 生态修复措施选择及表土利用顺序。建模依实际情况选择措施及表土再利用时优先用于复垦土地的土壤改良，限于行政义务层面 -/
def restorationPlanningCompliance (matchesSiteConditions topsoilProvisionApplies reclamationSoilPriority : Bool) : Bool :=
  matchesSiteConditions && (!topsoilProvisionApplies || reclamationSoilPriority)

theorem topsoilReuseRequiresReclaimedLandPriority (matchesSiteConditions : Bool) :
    restorationPlanningCompliance matchesSiteConditions true false = false := by
  simp [restorationPlanningCompliance]

example : restorationPlanningCompliance true true true = true := by decide
example : restorationPlanningCompliance false false true = false := by decide

/- 原文
第十六条　在符合国土空间规划前提下，支持通过建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目的方式开展矿山生态修复，推动矿山生态修复与文化、旅游、体育、康养等产业融合发展。
-/

/- 多元主题项目生态修复。在符合国土空间规划的前提下，支持以多元主题项目开展矿山生态修复并推动产业融合 -/
def supportsThemedRestoration (spatialPlanCompliant themedProject restoresMine : Bool) : Bool :=
  spatialPlanCompliant && themedProject && restoresMine

theorem themedRestorationRequiresSpatialPlanning (themedProject restoresMine : Bool) :
    supportsThemedRestoration false themedProject restoresMine = false := rfl

example : supportsThemedRestoration true true true = true := by decide
example : supportsThemedRestoration false true true = false := by decide

end LocalLaw.«海南省».«儋州市».«儋州市矿山生态修复规定»
