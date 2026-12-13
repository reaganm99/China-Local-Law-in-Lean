import Std

/- 《锦州市城市公园管理条例》
锦州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市城市公园管理条例»

/- 原文
第十六条　公园管理单位应当在公园内划定休憩、健身、娱乐等区域，在公园开展广场舞、乐器演奏、播放歌曲、唱歌、体育健身等文体活动，应当在规定的区域和时段进行，所产生的噪声不得干扰他人正常生活。
-/

/- 园内文体活动的区域、时段和噪声条件。园内文体活动应在规定区域和时段进行，产生的噪声不得干扰他人正常生活。 -/
def meetsParkActivityRules (designatedArea designatedTime disturbsNormalLife : Bool) : Bool :=
  designatedArea && designatedTime && !disturbsNormalLife

theorem parkActivityMeetsLocationTimeAndNoiseRules :
    meetsParkActivityRules true true false = true := by decide

example : meetsParkActivityRules true true false = true := by decide
example : meetsParkActivityRules true true true = false := by decide

/- 原文
第十七条　利用公园场地或者设施临时举办展览、宣传、演出等活动的，应当征得公园管理单位同意，依法办理相关审批手续，在约定的区域和时间内从事活动，按照有关规定采取安全防范措施。活动结束后，活动举办方应当负责清理现场，恢复公园景观和设施原状。
-/

/- 临时活动结束后的现场清理与恢复。使用公园场地或设施临时举办活动结束后，举办方须清理现场并恢复公园景观与设施。 -/
def meetsPostEventDuties (cleaned landscapeRestored facilitiesRestored : Bool) : Bool :=
  cleaned && landscapeRestored && facilitiesRestored

theorem parkEventOrganizerMustCompleteCleanupAndRestoration
    (cleaned landscape facilities : Bool)
    (compliant : meetsPostEventDuties cleaned landscape facilities = true) :
    (landscape && facilities) = true := by
  cases cleaned <;> cases landscape <;> cases facilities <;>
    simp_all [meetsPostEventDuties]

example : meetsPostEventDuties true true true = true := by decide
example : meetsPostEventDuties true true false = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市城市公园管理条例»
