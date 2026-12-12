import Std

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
国家库镜像公布日 2024-09-27，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
-/

namespace LocalLaw.«北京市».«本级».«北京市各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文 · 第十一条
第十一条　规范性文件应当自公布之日起三十日内报送备案。
报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
报送备案材料，应当按照规定格式标准、要求，报送纸质材料一式两份，并通过备案审查信息平台报送电子文本。
-/

/-- 1 号「自公布之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 false 29, daysLeft11 1 false 30, daysLeft11 1 false 31, daysLeft11 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第十二条
第十二条　备案审查工作机构应当自收到报送备案材料之日起十日内进行形式审查。对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
对不属于备案范围的规范性文件，应当以电子指令退回并说明理由。对不符合格式标准、要求的，暂缓备案登记并以电子指令通知制定机关补充报送或者重新报送。制定机关应当自收到电子指令之日起十日内补充报送或者重新报送。
-/

/-- 1 号「自收到报送备案材料之日起十日内」、2 号「自收到电子指令之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft12 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | 2, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue12 (elapsed : Nat) :
    ((∃ r : Int, daysLeft12 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft12 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft12] <;> omega

example : (daysLeft12 1 false 9, daysLeft12 1 false 10, daysLeft12 1 false 11, daysLeft12 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft12 2 false 9, daysLeft12 2 false 10, daysLeft12 2 false 11, daysLeft12 2 true 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第十七条
第十七条　备案审查工作机构对有关机关按照规定移送的规范性文件，应当接收处理。对不属于本级人民代表大会常务委员会审查范围的规范性文件，应当自收到之日起十日内移送有权审查机关处理。移送时，可以提出研究处理的意见和建议。
-/

/-- 1 号「自收到之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft17 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue17 (elapsed : Nat) :
    ((∃ r : Int, daysLeft17 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft17] <;> omega

example : (daysLeft17 1 false 9, daysLeft17 1 false 10, daysLeft17 1 false 11, daysLeft17 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第二十二条
第二十二条　备案审查工作机构对备案登记的规范性文件，应当进行主动审查，并自登记之日起五个工作日内，按照职责分工，分送有关人民代表大会专门委员会、常务委员会工作机构开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送有关人民代表大会专门委员会、常务委员会工作机构审查。
-/

/-- 1 号「自登记之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft22 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue22 (elapsed : Nat) :
    ((∃ r : Int, daysLeft22 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft22] <;> omega

example : (daysLeft22 1 true 4, daysLeft22 1 true 5, daysLeft22 1 true 6, daysLeft22 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第二十五条
第二十五条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前就同一事项已经进行过审查，并有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关已经同意修改或者废止建议审查的规范性文件并提出书面处理计划；
（五）不需要启动审查程序的其他情形。
不启动审查程序的，备案审查工作机构应当自作出决定之日起十日内告知审查建议提起人，并说明理由。
-/

/-- 1 号「自作出决定之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft25 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue25 (elapsed : Nat) :
    ((∃ r : Int, daysLeft25 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft25] <;> omega

example : (daysLeft25 1 false 9, daysLeft25 1 false 10, daysLeft25 1 false 11, daysLeft25 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第三十条
第三十条　制定机关按照书面审查意见、处理计划修改或者废止规范性文件的，应当自修改或者废止之日起三十日内向人民代表大会常务委员会书面报告，并将修改后的规范性文件报送备案。
-/

/-- 1 号「自修改或者废止之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft30 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue30 (elapsed : Nat) :
    ((∃ r : Int, daysLeft30 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft30] <;> omega

example : (daysLeft30 1 false 29, daysLeft30 1 false 30, daysLeft30 1 false 31, daysLeft30 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第四十条
第四十条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作，由常务委员会会议审议。
备案审查工作报告应当包括接收备案、开展审查、对规范性文件的纠正处理、开展备案审查制度和能力建设等内容。
备案审查工作报告及上一年度规范性文件备案目录，应当通过本级人民代表大会常务委员会公报或者网站，向社会公布。
备案审查工作机构应当自备案审查工作报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
-/

/-- 1 号「自备案审查工作报告审议结束之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft40 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue40 (elapsed : Nat) :
    ((∃ r : Int, daysLeft40 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft40] <;> omega

example : (daysLeft40 1 false 29, daysLeft40 1 false 30, daysLeft40 1 false 31, daysLeft40 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市各级人民代表大会常务委员会规范性文件备案审查条例»
