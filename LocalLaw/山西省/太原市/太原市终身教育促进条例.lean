import Std

/- 《太原市终身教育促进条例》
太原市人民代表大会常务委员会 · 施行日 2017-03-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
-/

namespace LocalLaw.«山西省».«太原市».«太原市终身教育促进条例»

/- 原文
第二条　本条例适用于本市行政区域内除现代国民教育体系外的终身教育活动。
本条例所称终身教育，是指由国家机关、社会团体、企业事业单位、民办非企业等组织依托各类教育资源开展的社区教育、职工教育和农村成人教育等活动。
本条例所称社区教育，是指面向社区内居民开展的以丰富居民精神文化生活、优化社区人文环境、构建和谐社区为主的教育活动。
本条例所称职工教育，是指依照岗位规范对国家机关、社会团体、企业事业单位、民办非企业单位等在职人员开展的以专业知识、职业技能培训为主的教育活动。
本条例所称农村成人教育，是指以农村实用技术培训和农村剩余劳动力转移就业培训为主的教育活动。
-/

/- 地域与教育体系适用范围。本市行政区域内的终身教育活动适用本条例，但现代国民教育体系内的活动除外 -/
def withinLifelongEducationScope (inTaiyuan lifelongActivity inModernEducationSystem : Bool) : Bool :=
  inTaiyuan && lifelongActivity && !inModernEducationSystem

theorem modernEducationSystemExcluded (inTaiyuan lifelongActivity : Bool) :
    withinLifelongEducationScope inTaiyuan lifelongActivity true = false := by
  simp [withinLifelongEducationScope]

example : withinLifelongEducationScope true true false = true := by decide
example : withinLifelongEducationScope true true true = false := by decide
example : withinLifelongEducationScope false true false = false := by decide

/- 原文
第二十六条　图书馆、博物馆、科技馆、文化馆（群艺馆）、体育馆、美术馆、工人文化宫、青少年活动中心、妇女儿童活动中心、老年人活动中心等公益性设施应当扩大免费开放的范围，开展有益于提高市民素质的公益活动。
-/

/- 公益性设施开放与活动。公益性设施须扩大免费开放范围，并开展有益于提高市民素质的公益活动 -/
def publicFacilityDutiesSatisfied
    (isPublicFacility expandedFreeAccess heldQualifyingPublicActivity : Bool) : Bool :=
  !isPublicFacility || (expandedFreeAccess && heldQualifyingPublicActivity)

theorem freeAccessExpansionAloneInsufficient :
    publicFacilityDutiesSatisfied true true false = false := by decide

example : publicFacilityDutiesSatisfied true true true = true := by decide
example : publicFacilityDutiesSatisfied true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市终身教育促进条例»
