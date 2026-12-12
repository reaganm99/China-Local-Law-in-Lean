import Std

/- 《扬州市非物质文化遗产保护条例》
扬州市人民代表大会常务委员会 · 索引公布日 2018-11-29，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市非物质文化遗产保护条例»

/- 原文
第十一条　对中国雕版印刷技艺（扬州雕版印刷技艺）、古琴艺术（广陵琴派）、中国剪纸（扬州剪纸）等列入联合国教科文组织“人类非物质文化遗产代表作名录”的项目，严格按照我国加入的相关国际条约的要求实行保护。
对扬州刺绣、扬州“三把刀”等列入国家级、省级非物质文化遗产代表性项目名录的项目，实行重点保护。保护单位应当设立开展传承、展示活动的场所，为代表性传承人开展传承、展示活动提供便利条件。
-/

/- 国家级、省级代表性项目的重点保护。对列入国家级或省级名录的项目，保护单位应当设立传承、展示活动场所并为代表性传承人开展相关活动提供便利。 -/
def meetsVenueDuty (nationalListing provincialListing venue facilitation : Bool) : Bool :=
  !(nationalListing || provincialListing) || (venue && facilitation)

theorem provincialListingRequiresAccess (facilitation : Bool) :
    meetsVenueDuty false true true facilitation = facilitation := rfl

example : meetsVenueDuty false true true true = true := by decide
example : meetsVenueDuty true false true false = false := by decide
example : meetsVenueDuty false true false true = false := by decide

/- 原文
第十二条　文化主管部门应当会同有关部门，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护：
（一）对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，应当列入记忆性项目保护名录，通过开展调查、建立档案、记录保存等方式，实行记忆性保护；
（二）对濒临消失、活态传承困难的代表性项目，应当列入濒危项目保护名录，通过制定抢救保护方案，对传承人给予重点扶持、安排或者招募人员学艺、提供和改善传承条件、记录并保存传承人技艺和项目技艺流程，实行抢救性保护；
（三）对传承条件较好，原材料、实物或者场所以及其他元素能够集中体现的代表性项目，应当建立集成性项目保护目录，通过设立集聚区、文化产业园、戏曲园等方式，实行集成性保护；
（四）对存续状态较好，能够转化为文化产品和文化服务的代表性项目，应当建立生产性项目保护目录，通过培育和开发市场、完善和创新产品或者服务等方式，实行生产性保护；
（五）对非物质文化遗产资源丰富和代表性项目集中、形式和内涵完整、自然生态和人文环境较好的村镇、街区或者特定区域，实行区域性整体保护。
-/

/- 文化主管部门会同有关部门实行记忆性、抢救性分类保护。已丧失传承人且客观存续条件消失或基本消失的，列入记忆性项目保护名录。濒临消失且活态传承困难的，列入濒危项目保护名录。 -/
def memoryListingRequired (noInheritor conditionsLost conditionsNearlyLost : Bool) : Bool :=
  noInheritor && (conditionsLost || conditionsNearlyLost)

def endangeredListingRequired (nearDisappearance livingTransmissionDifficult : Bool) : Bool :=
  nearDisappearance && livingTransmissionDifficult

theorem nearLossQualifiesWithNoInheritor (conditionsLost : Bool) :
    memoryListingRequired true conditionsLost true = true := by
  cases conditionsLost <;> rfl

example : memoryListingRequired true false true = true := by decide
example : memoryListingRequired false true true = false := by decide
example : endangeredListingRequired true true = true := by decide
example : endangeredListingRequired true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市非物质文化遗产保护条例»
