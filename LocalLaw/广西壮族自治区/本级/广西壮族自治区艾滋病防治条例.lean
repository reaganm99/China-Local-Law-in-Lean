import Std

/- 《广西壮族自治区艾滋病防治条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区艾滋病防治条例»

/- 原文
第八条　文化和旅游、广播电视、新闻出版等部门应当组织协调艾滋病防治宣传教育工作，督促和检查有关媒体的具体执行情况。
广播、电视、报刊、互联网等新闻媒体应当开展艾滋病防治宣传教育，免费播放、刊登艾滋病防治知识和公益广告。
鼓励电影经营单位在放映影片前播放艾滋病防治知识和公益广告。
-/

/- 第二款新闻媒体的宣传义务。广播、电视、报刊、互联网等新闻媒体应开展宣传教育，并免费播放或刊登相应知识和公益广告 -/
def mediaPublicityComplies (education freeKnowledge freeAds : Bool) : Bool :=
  education && freeKnowledge && freeAds

theorem mediaEducationStillRequiresFreePublication (freeKnowledge freeAds : Bool) :
    mediaPublicityComplies true freeKnowledge freeAds = (freeKnowledge && freeAds) := by
  rfl

example : mediaPublicityComplies true true true = true := by decide
example : mediaPublicityComplies true true false = false := by decide
example : mediaPublicityComplies true false true = false := by decide

/- 原文
第十条　县级以上人民政府教育行政部门应当将艾滋病防治知识纳入学校健康教育内容，并规定教学课时。
初级中学、普通高级中学和中等职业学校、高等学校应当落实预防艾滋病健康教育的教学计划，保证教学课时；学校图书馆、阅览室应当有艾滋病防治知识的读物，校园宣传栏应当开设艾滋病防治知识园地。
-/

/- 第二款学校宣传教育义务。所列学校须落实教学计划、保证教学课时，在学校图书馆和阅览室配备相应读物，并在校园宣传栏开设知识园地 -/
def schoolEducationComplies (plan hours libraryReadings readingRoomReadings display : Bool) : Bool :=
  plan && hours && libraryReadings && readingRoomReadings && display

theorem schoolPlanAndReadingsStillRequireHoursAndDisplay (hours display : Bool) :
    schoolEducationComplies true hours true true display = (hours && display) := by
  cases hours <;> rfl

example : schoolEducationComplies true true true true true = true := by decide
example : schoolEducationComplies true false true true true = false := by decide
example : schoolEducationComplies true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区艾滋病防治条例»
