import Std

/- 《河北省国防教育条例》
河北省人民代表大会常务委员会 · 索引公布日 2005-07-18
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
-/

namespace LocalLaw.«河北省».«本级».«河北省国防教育条例»

/- 原文
第十三条　国防教育基地由省人民政府批准命名。
国防教育基地应当对有组织的中小学生免费开放，在全民国防教育日（每年9月的第三个星期六）向社会免费开放。
未被命名为国防教育基地的烈士陵园、革命遗址和其他具有国防教育功能的博物馆、纪念馆、科技馆、文化馆、青少年宫等场所，应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费。
-/

/- 场馆免费开放。经命名的教育基地对有组织的中小学生免费开放，指定教育日也对社会免费开放。 -/
def namedSiteFreeAccess (namedSite organizedSchoolVisit educationDay : Bool) : Bool :=
  namedSite && (organizedSchoolVisit || educationDay)

theorem either_access_condition_suffices_at_named_site
    (organizedSchoolVisit educationDay : Bool) :
    namedSiteFreeAccess true organizedSchoolVisit educationDay = true ↔
      organizedSchoolVisit = true ∨ educationDay = true := by
  cases organizedSchoolVisit <;> cases educationDay <;> decide

example : namedSiteFreeAccess true true false = true := by decide
example : namedSiteFreeAccess true false true = true := by decide
example : namedSiteFreeAccess true false false = false := by decide

/- 原文
第二十二条　各级人民政府和国防教育领导机构对在国防教育中做出显著成绩或者突出贡献的单位和个人，应当给予表彰和奖励。
-/

/- 教育表彰与奖励。教育工作有显著成绩或者突出贡献的单位和个人应获表彰和奖励。 -/
def recognitionRequired (significantAchievement outstandingContribution : Bool) : Bool :=
  significantAchievement || outstandingContribution

theorem either_merit_condition_triggers_recognition
    (significantAchievement outstandingContribution : Bool) :
    recognitionRequired significantAchievement outstandingContribution = true ↔
      significantAchievement = true ∨ outstandingContribution = true := by
  cases significantAchievement <;> cases outstandingContribution <;> decide

example : recognitionRequired false true = true := by decide
example : recognitionRequired false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省国防教育条例»
