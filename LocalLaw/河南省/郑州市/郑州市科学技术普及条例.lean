import Std

/- 《郑州市科学技术普及条例》
郑州市人民代表大会常务委员会 · 索引公布日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市科学技术普及条例»

/- 原文
第八条　科普工作的对象是全体公民，重点是青少年、农民、工人、国家机关工作人员以及企事业单位管理人员。
-/

/- 科普工作的重点对象。全体公民是科普对象，青少年、农民、工人、国家机关工作人员和企事业单位管理人员是重点。 -/
def scienceOutreachPriorityApplies (youth farmer worker governmentStaff organizationManager : Bool) : Bool :=
  youth || farmer || worker || governmentStaff || organizationManager

theorem scienceOutreachPriority (youth farmer worker staff : Bool) : scienceOutreachPriorityApplies youth farmer worker staff true = true := by
  simp [scienceOutreachPriorityApplies]

example : scienceOutreachPriorityApplies false true false false false = true := by decide
example : scienceOutreachPriorityApplies false false false false false = false := by decide

/- 原文
第十五条　大专院校、科研单位应当结合自身特点，组织开展科普活动，有条件的教育科研设施、科研基地、实验室应当有组织地向社会开放。
-/

/- 高校科研单位的科普和开放义务。高校和科研单位应结合自身特点组织科普，有条件的教育科研设施、基地及实验室应有组织向社会开放。 -/
def organizedResearchOpeningApplies (listedFacility suitableForOpening : Bool) : Bool :=
  listedFacility && suitableForOpening

theorem organizedResearchOpening (facility : Bool) : organizedResearchOpeningApplies facility false = false := by
  simp [organizedResearchOpeningApplies]

example : organizedResearchOpeningApplies true true = true := by decide
example : organizedResearchOpeningApplies true false = false := by decide

/- 原文
第二十二条　每年11月11日所属的一周为本市"科普活动周"。社会各界应根据"科普活动周"确定的主题开展科普活动。
-/

/- 科普活动周主题义务。十一月十一日所在周是科普活动周，社会各界应按该周确定的主题开展科普活动。 -/
-- 日期归属采用当年的周历。核对活动主题时不另加举办日期条件。
def scienceWeek (calendarWeek : Nat → Nat → Nat) (week : Nat) : Bool :=
  decide (week = calendarWeek 11 11)

def scienceOutreachWeekThemeApplies (heldActivity followsSelectedTheme : Bool) : Bool :=
  heldActivity && followsSelectedTheme

theorem scienceOutreachWeekTheme (held follows : Bool) :
    scienceOutreachWeekThemeApplies held follows = true ↔ held = true ∧ follows = true := by
  simp [scienceOutreachWeekThemeApplies]

example : scienceWeek (fun m d => if m = 11 ∧ d = 11 then 46 else 45) 46 = true := by decide
example : scienceWeek (fun _ _ => 46) 45 = false := by decide
example : scienceOutreachWeekThemeApplies true true = true := by decide
example : scienceOutreachWeekThemeApplies true false = false := by decide
example : scienceOutreachWeekThemeApplies false true = false := by decide

/- 原文
第三十二条　科普工作者依法抵制反科学、伪科学，同封建迷信、愚昧落后现象作斗争的行为受法律保护。
-/

/- 科普工作者行为保护。科普工作者依法实施所列抵制行为时受到法律保护。 -/
def lawfulScienceOutreachProtectionApplies (scienceOutreachWorker listedConduct lawful : Bool) : Bool :=
  scienceOutreachWorker && listedConduct && lawful

theorem lawfulScienceOutreachProtection (worker conduct : Bool) : lawfulScienceOutreachProtectionApplies worker conduct false = false := by
  simp [lawfulScienceOutreachProtectionApplies]

example : lawfulScienceOutreachProtectionApplies true true true = true := by decide
example : lawfulScienceOutreachProtectionApplies true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市科学技术普及条例»
