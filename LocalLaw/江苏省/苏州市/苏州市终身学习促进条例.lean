import Std

/- 《苏州市终身学习促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市终身学习促进条例»

/- 原文
第二十七条　各级各类学校在教育教学中，应当培养学生终身学习的理念、兴趣、习惯、方法，提升自主学习能力。
各级各类学校应当发挥师资、科研、课程开发、场地、教学设备等方面的优势，在不影响正常教育教学和学校安全的情况下，为开展终身学习提供服务。
-/

/- 第二款学校提供终身学习服务。各级各类学校在不影响正常教育教学和学校安全的情况下，为开展终身学习提供服务。 -/
def schoolServiceDutyApplies (disruptsTeaching affectsSafety : Bool) : Bool :=
  !disruptsTeaching && !affectsSafety

theorem disruptionDefeatsSchoolServiceCondition (disruptsTeaching affectsSafety : Bool)
    (impact : disruptsTeaching = true ∨ affectsSafety = true) :
    schoolServiceDutyApplies disruptsTeaching affectsSafety = false := by
  rcases impact with teaching | safety
  · simp [schoolServiceDutyApplies, teaching]
  · simp [schoolServiceDutyApplies, safety]

example : schoolServiceDutyApplies false false = true := by decide
example : schoolServiceDutyApplies true false = false := by decide
example : schoolServiceDutyApplies false true = false := by decide

/- 原文
第二十九条　机关、人民团体、企业事业单位和社会组织应当根据自身特点和条件，设立相应的图书馆、阅览室或者图书报刊架等，提供多种学习载体，开展经常性学习活动。
新建、改建和扩建住宅区配套建设的公共文化设施中应当设置公共阅读服务场所，为市民终身学习提供便利。
-/

/- 第二款住宅区配套设施中的公共阅读空间。新建、改建和扩建住宅区配套建设的公共文化设施中应当设置公共阅读服务场所。 -/
def readingSpaceRequired
    (newBuild reconstruction expansion supportingPublicCultureFacility : Bool) : Bool :=
  (newBuild || reconstruction || expansion) && supportingPublicCultureFacility

theorem residentialProjectRequiresReadingSpace
    (newBuild reconstruction expansion supportingPublicCultureFacility : Bool) :
    readingSpaceRequired newBuild reconstruction expansion supportingPublicCultureFacility = true ↔
      (newBuild = true ∨ reconstruction = true ∨ expansion = true) ∧
        supportingPublicCultureFacility = true := by
  simp [readingSpaceRequired, or_assoc]

example : readingSpaceRequired false true false true = true := by decide
example : readingSpaceRequired false false true false = false := by decide
example : readingSpaceRequired false false false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市终身学习促进条例»
