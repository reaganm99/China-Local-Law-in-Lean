import Std

/- 《北京市各级人民代表大会常务委员会监督条例》
国家库镜像公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
-/

namespace LocalLaw.«北京市».«本级».«北京市各级人民代表大会常务委员会监督条例»

/- 原文 · 第五十一条
第五十一条　制定机关应当依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案的机构和人员，加强规范性文件报送备案工作。
制定机关应当自规范性文件公布之日起三十日内，按照规定报送纸质材料一式两份，并通过备案审查信息平台报送电子文本。报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草或者修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。发布规范性文件公告的，应当报送公告。
制定机关应当于每年一月底前，向接受规范性文件备案的常务委员会报送上一年度制定、修改和废止文件的发文目录。
-/

/-- 1 号「自规范性文件公布之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft51 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue51 (elapsed : Nat) :
    ((∃ r : Int, daysLeft51 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft51] <;> omega

example : (daysLeft51 1 false 29, daysLeft51 1 false 30, daysLeft51 1 false 31, daysLeft51 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第五十四条
第五十四条　备案审查工作机构应当自收到报送备案材料之日起十日内进行形式审查。对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。对不符合格式标准、要求的，暂缓备案登记并以电子指令通知制定机关补充报送或者重新报送，制定机关应当自收到电子指令之日起十日内补充报送或者重新报送。对不属于备案范围的，应当以电子指令退回并说明理由。
备案审查工作机构对备案的规范性文件，应当自登记之日起五个工作日内，分送有关专门委员会、常务委员会工作机构开展审查。有关专门委员会、常务委员会工作机构对分送的规范性文件，应当于三十日内向备案审查工作机构反馈书面审查意见。情况复杂需要延长的，应当经相关负责人批准并及时告知备案审查工作机构。延长期限一般不得超过三十日。
备案审查工作机构应当自备案登记之日起三个月内完成审查工作。情况复杂需要延长的，应当经备案审查工作机构负责人批准。延长期限一般不得超过三个月。
-/

/-- 1 号「自收到报送备案材料之日起十日内」、2 号「自收到电子指令之日起十日内」、3 号「自登记之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft54 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | 2, false => some (10 - (elapsed : Int))
  | 3, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue54 (elapsed : Nat) :
    ((∃ r : Int, daysLeft54 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft54 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft54 3 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp [daysLeft54] <;> omega

example : (daysLeft54 1 false 9, daysLeft54 1 false 10, daysLeft54 1 false 11, daysLeft54 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft54 2 false 9, daysLeft54 2 false 10, daysLeft54 2 false 11, daysLeft54 2 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft54 3 true 4, daysLeft54 3 true 5, daysLeft54 3 true 6, daysLeft54 3 false 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第五十六条
第五十六条　书面提出审查要求、审查建议的，应当写明要求或者建议审查的规范性文件名称、审查的事项和理由，以及审查要求或者审查建议提起人的名称、姓名、联系方式等基本信息。对审查要求、审查建议内容不完整的，备案审查工作机构应当自收到之日起五个工作日内告知补充。对不属于规范性文件的，不予登记并告知理由。
备案审查工作机构对属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，应当及时组织研究处理，提出意见。对不属于本级人民代表大会常务委员会审查范围的审查建议，告知审查建议提起人向有权审查的机关提出。
-/

/-- 1 号「自收到之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft56 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue56 (elapsed : Nat) :
    ((∃ r : Int, daysLeft56 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft56] <;> omega

example : (daysLeft56 1 true 4, daysLeft56 1 true 5, daysLeft56 1 true 6, daysLeft56 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第五十七条
第五十七条　审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前就同一事项已经进行过审查，并有审查结论；
（三）建议审查的规范性文件相关规定已经修改或者废止；
（四）制定机关已经同意修改或者废止建议审查的规范性文件并提出书面处理计划；
（五）不需要启动审查程序的其他情形。
不启动审查程序的，备案审查工作机构应当自作出决定之日起十日内告知审查建议提起人，并说明理由。
-/

/-- 1 号「自作出决定之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft57 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue57 (elapsed : Nat) :
    ((∃ r : Int, daysLeft57 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft57] <;> omega

example : (daysLeft57 1 false 9, daysLeft57 1 false 10, daysLeft57 1 false 11, daysLeft57 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第五十九条
第五十九条　备案审查工作机构对有关机关按照规定移送的规范性文件，应当接收处理。对不属于本级人民代表大会常务委员会审查范围的，应当自收到之日起十日内移送有权审查机关处理。移送时，可以提出研究处理的意见和建议。
-/

/-- 1 号「自收到之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft59 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue59 (elapsed : Nat) :
    ((∃ r : Int, daysLeft59 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft59] <;> omega

example : (daysLeft59 1 false 9, daysLeft59 1 false 10, daysLeft59 1 false 11, daysLeft59 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第六十三条
第六十三条　制定机关按照书面审查意见、处理计划修改或者废止规范性文件的，应当自修改或者废止之日起三十日内向常务委员会书面报告，并将修改后的规范性文件报送备案。
制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，备案审查工作机构、专门委员会、常务委员会工作机构可以依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：
（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；
（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；
（三）依法予以撤销。
经常务委员会会议审议，认为规范性文件存在本条例第五十二条所列情形，予以撤销的，常务委员会作出的撤销决定，应当向社会公布；常务委员会要求修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向常务委员会书面报告。
规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
-/

/-- 1 号「自修改或者废止之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft63 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue63 (elapsed : Nat) :
    ((∃ r : Int, daysLeft63 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft63] <;> omega

example : (daysLeft63 1 false 29, daysLeft63 1 false 30, daysLeft63 1 false 31, daysLeft63 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第六十八条
第六十八条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作，由常务委员会会议审议。备案审查工作报告应当包括接收备案、开展审查、对规范性文件的纠正处理、开展备案审查制度和能力建设等内容。
备案审查工作报告及上一年度规范性文件备案目录，应当通过本级人民代表大会常务委员会公报或者网站，向社会公布。
备案审查工作机构应当自备案审查工作报告审议结束之日起三十日内，向上一级人民代表大会常务委员会报告听取和审议备案审查工作报告的情况。
人民政府、监察委员会、人民法院、人民检察院应当每年以适当方式，向本级人民代表大会或者人民代表大会常务委员会报告备案审查工作。
-/

/-- 1 号「自备案审查工作报告审议结束之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft68 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue68 (elapsed : Nat) :
    ((∃ r : Int, daysLeft68 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft68] <;> omega

example : (daysLeft68 1 false 29, daysLeft68 1 false 30, daysLeft68 1 false 31, daysLeft68 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市各级人民代表大会常务委员会监督条例»
