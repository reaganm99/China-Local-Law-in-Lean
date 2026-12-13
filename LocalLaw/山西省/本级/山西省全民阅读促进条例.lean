import Std

/- 《山西省全民阅读促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
-/

namespace LocalLaw.«山西省».«本级».«山西省全民阅读促进条例»

/- 原文
第十条　国家机关、企业事业单位和社会团体应当设立职工书屋、图书（阅览）室或者书报刊架等，为本单位人员提供阅读服务，可以结合工作性质、特点，向公众开放。
-/

/- 职工阅读服务。适用单位应设置阅读载体并为本单位人员提供阅读服务，向公众开放属于可选事项。 -/
def employeeReadingService (hasStaffLibrary hasReadingRoom hasPeriodicalRack
    hasOtherReadingFacility servesStaff : Bool) : Bool :=
  (hasStaffLibrary || hasReadingRoom || hasPeriodicalRack || hasOtherReadingFacility) &&
    servesStaff

theorem employeeReadingServiceWithRack (library room other : Bool) :
    employeeReadingService library room true other true = true := by
  cases library <;> cases room <;> rfl

example : employeeReadingService false true false false true = true := by decide
example : employeeReadingService true false false false false = false := by decide
example : employeeReadingService false false false false true = false := by decide

/- 原文
第十七条　每年7月至9月为"书香三晋·文化山西"全民读书季。
新闻出版、教育、科技、农业农村、文化和旅游等有关部门，社会团体、公共图书馆、实体书店和其他阅读服务组织应当通过主题论坛、图书展览、优秀读物推介、阅读品牌展示等形式，在"书香三晋·文化山西"全民读书季，组织开展具有地方、行业特色的公益性、普惠性阅读活动。
-/

/- 全民读书季活动。所列组织在每年七至九月开展兼具公益性和普惠性，并具有地方或行业特色的阅读活动。 -/
def readingSeasonEvent (month : Nat) (publicInterest inclusive localFeature
    industryFeature : Bool) : Bool :=
  decide (7 ≤ month ∧ month ≤ 9) && publicInterest && inclusive &&
    (localFeature || industryFeature)

theorem industryReadingEventInSeptember (localFeature : Bool) :
    readingSeasonEvent 9 true true localFeature true = true := by
  cases localFeature <;> rfl

example : readingSeasonEvent 7 true true true false = true := by decide
example : readingSeasonEvent 10 true true true true = false := by decide
example : readingSeasonEvent 8 true false true true = false := by decide
example : readingSeasonEvent 8 true true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省全民阅读促进条例»
