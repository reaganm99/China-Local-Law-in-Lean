import Std

/- 《宁夏回族自治区科学技术普及条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术普及条例»

/- 原文
第二十六条　综合类报纸、期刊、广播电台、电视台应当开设科普专栏、栏目或者转播科普节目，开展公益科普宣传，发布科普公益广告。综合性互联网平台应当开设科普网页或者科普专区。
-/

/- 综合类传统媒体和综合性互联网平台的科普发布。综合类传统媒体可在设置科普专栏栏目和转播科普节目之间选择，并须开展公益科普宣传与发布科普公益广告。综合性互联网平台须设置科普网页或专区。 -/
def generalMediaScienceOutreach (column rebroadcast publicity publicAds : Bool) : Bool :=
  (column || rebroadcast) && publicity && publicAds

def generalPlatformScienceOutreach (webpage dedicatedArea : Bool) : Bool :=
  webpage || dedicatedArea

theorem rebroadcast_preserves_publicity_requirements (column publicity publicAds : Bool) :
    generalMediaScienceOutreach column true publicity publicAds = (publicity && publicAds) := by
  simp [generalMediaScienceOutreach]

example : generalMediaScienceOutreach false true true true = true := by decide
example : generalMediaScienceOutreach true false true false = false := by decide
example : generalPlatformScienceOutreach false true = true := by decide
example : generalPlatformScienceOutreach false false = false := by decide

/- 原文
第四十一条　县级以上人民政府根据需要组织建设综合型科普场馆和专业型科普场馆，加强对现有科普场馆、设施的利用、维修和改造升级；暂无条件建设的，应当配备流动科技馆或者科普大篷车。
政府投资建设的科普场馆应当配备必要的专职人员，常年免费向公众开放，并不得擅自改为他用。
鼓励国家机关、企业事业单位、社会组织等将其具有科普功能的展馆、展厅向青少年开放，推动科普资源有效利用。
-/

/- 暂无条件建设科普场馆的替代配备及政府投资场馆管理。暂无条件建设时须配备流动科技馆或科普大篷车。政府投资场馆须配备必要的专职人员，常年向公众免费开放，且不得擅自改为他用。 -/
def scienceVenueFallback (canBuild mobileMuseum scienceCaravan : Bool) : Bool :=
  canBuild || mobileMuseum || scienceCaravan

def publiclyFundedVenueManagement (necessaryStaff freeYearRound unauthorizedRepurposing : Bool) : Bool :=
  necessaryStaff && freeYearRound && !unauthorizedRepurposing

theorem science_caravan_satisfies_fallback (mobileMuseum : Bool) :
    scienceVenueFallback false mobileMuseum true = true := by
  simp [scienceVenueFallback]

example : scienceVenueFallback false true false = true := by decide
example : scienceVenueFallback false false false = false := by decide
example : publiclyFundedVenueManagement true true false = true := by decide
example : publiclyFundedVenueManagement true true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术普及条例»
