import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十八条（节选）　市、县（区）人民政府应当支持各类职业学校（含技工院校）开设客家文化技艺传承相关专业或者课程，培养河源客家山歌、紫金花朝戏、和平墩头蓝纺织技艺、龙川杂技、忠信花灯等非物质文化遗产传承人和客家围屋、文庙书院、廊桥古道等传统建筑维护修缮专业人才。
层级履行核对
-/
def check_f33efc3ecf96_18 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持各类职业学校（含技工院校）开设客家文化技艺传承相关专业或者课程，培养河源客家山歌、紫金花朝戏、和平墩头蓝纺织技艺、龙川杂技、忠信花灯等非物质文化遗产传承人和客家围屋、文庙书院、廊桥古道等传统建筑维护修缮专业人才"⟩
theorem rule_f33efc3ecf96_18 (e : Evidence) :
    review check_f33efc3ecf96_18 e = .differentLevel ↔
    (e check_f33efc3ecf96_18).area = .yes ∧ ∃ k, (e check_f33efc3ecf96_18).category = some k ∧
      k ∉ check_f33efc3ecf96_18.named := other_level_iff check_f33efc3ecf96_18 e
example : tests check_f33efc3ecf96_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十八条（节选）　市、县（区）人民政府应当依法合理开发利用恐龙地质遗迹资源，通过招商引资、合作开发等措施建设恐龙地质遗迹的科普教育基地、研学旅游基地。
层级履行核对
-/
def check_ba3344b437b2_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依法合理开发利用恐龙地质遗迹资源，通过招商引资、合作开发等措施建设恐龙地质遗迹的科普教育基地、研学旅游基地"⟩
theorem rule_ba3344b437b2_28 (e : Evidence) :
    review check_ba3344b437b2_28 e = .differentLevel ↔
    (e check_ba3344b437b2_28).area = .yes ∧ ∃ k, (e check_ba3344b437b2_28).category = some k ∧
      k ∉ check_ba3344b437b2_28.named := other_level_iff check_ba3344b437b2_28 e
example : tests check_ba3344b437b2_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第四条（节选）　市、县（区）人民政府负责暴雨灾害预警与响应工作的组织、领导和协调，组织制定本辖区内的防汛应急预案，统筹暴雨灾害预警与响应基础设施建设，建立健全暴雨灾害风险隐患排查整治机制，完善暴雨灾害防御、信息共享机制及应急联动体系，将暴雨灾害预警与响应工作纳入本级国民经济和社会发展相关专项规划，所需经费纳入本级财政预算。
层级职责核对
-/
def check_6d983bd94006_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "暴雨灾害预警与响应工作的组织、领导和协调，组织制定本辖区内的防汛应急预案，统筹暴雨灾害预警与响应基础设施建设，建立健全暴雨灾害风险隐患排查整治机制，完善暴雨灾害防御、信息共享机制及应急联动体系，将暴雨灾害预警与响应工作纳入本级国民经济和社会发展相关专项规划，所需经费纳入本级财政预算"⟩
theorem rule_6d983bd94006_4 (e : Evidence) :
    review check_6d983bd94006_4 e = .differentLevel ↔
    (e check_6d983bd94006_4).area = .yes ∧ ∃ k, (e check_6d983bd94006_4).category = some k ∧
      k ∉ check_6d983bd94006_4.named := other_level_iff check_6d983bd94006_4 e
example : tests check_6d983bd94006_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内革命旧址的保护，建立联席会议制度，将革命旧址的保护纳入国民经济和社会发展相关规划，所需经费列入本级财政预算。
层级职责核对
-/
def check_3639ae57cd04_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内革命旧址的保护，建立联席会议制度，将革命旧址的保护纳入国民经济和社会发展相关规划，所需经费列入本级财政预算"⟩
theorem rule_3639ae57cd04_5 (e : Evidence) :
    review check_3639ae57cd04_5 e = .differentLevel ↔
    (e check_3639ae57cd04_5).area = .yes ∧ ∃ k, (e check_3639ae57cd04_5).category = some k ∧
      k ∉ check_3639ae57cd04_5.named := other_level_iff check_3639ae57cd04_5 e
example : tests check_3639ae57cd04_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
