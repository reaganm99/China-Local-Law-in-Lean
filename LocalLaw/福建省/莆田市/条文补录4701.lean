import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第四条（节选）　市、县（区）人民政府负责历史文化名城的保护与管理工作，将历史文化名城保护纳入国民经济和社会发展规划，完善体制机制和政策保障，加强部门协同和区域协作。
层级职责核对
-/
def check_13d559671429_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "历史文化名城的保护与管理工作，将历史文化名城保护纳入国民经济和社会发展规划，完善体制机制和政策保障，加强部门协同和区域协作"⟩
theorem rule_13d559671429_4 (e : Evidence) :
    review check_13d559671429_4 e = .differentLevel ↔
    (e check_13d559671429_4).area = .yes ∧ ∃ k, (e check_13d559671429_4).category = some k ∧
      k ∉ check_13d559671429_4.named := other_level_iff check_13d559671429_4 e
example : tests check_13d559671429_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十四条（节选）　市、县（区）人民政府应当按照保护规划要求对历史城区、历史文化街区、名镇、名村、传统村落开展环境整治和修缮维护，改善道路、供水、排水、排污、电力、消防等基础设施，完善周边停车场、游客服务中心等配套设施。
层级履行核对
-/
def check_13d559671429_14 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照保护规划要求对历史城区、历史文化街区、名镇、名村、传统村落开展环境整治和修缮维护，改善道路、供水、排水、排污、电力、消防等基础设施，完善周边停车场、游客服务中心等配套设施"⟩
theorem rule_13d559671429_14 (e : Evidence) :
    review check_13d559671429_14 e = .differentLevel ↔
    (e check_13d559671429_14).area = .yes ∧ ∃ k, (e check_13d559671429_14).category = some k ∧
      k ∉ check_13d559671429_14.named := other_level_iff check_13d559671429_14 e
example : tests check_13d559671429_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第四条（节选）　区人民政府负责落实绿心保护年度计划，组织开展绿心生态环境、历史文化遗产等保护工作。
层级职责核对
-/
def check_f705b891eeef_4 : Rule :=
  ⟨"区人民政府", [.district], none, false, .assignment, "落实绿心保护年度计划，组织开展绿心生态环境、历史文化遗产等保护工作"⟩
theorem rule_f705b891eeef_4 (e : Evidence) :
    review check_f705b891eeef_4 e = .differentLevel ↔
    (e check_f705b891eeef_4).area = .yes ∧ ∃ k, (e check_f705b891eeef_4).category = some k ∧
      k ∉ check_f705b891eeef_4.named := other_level_iff check_f705b891eeef_4 e
example : tests check_f705b891eeef_4 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十三条（节选）　市、县（区）人民政府应当扶持莆仙戏艺术创作，鼓励新编原创和整理改编优秀剧本，支持各类演出院团、从业人员参加各级专业赛事，对项目获奖者和获奖剧目，按照国家、省市有关规定给予扶持和奖励。
层级履行核对
-/
def check_17ec0f94fb37_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "扶持莆仙戏艺术创作，鼓励新编原创和整理改编优秀剧本，支持各类演出院团、从业人员参加各级专业赛事，对项目获奖者和获奖剧目，按照国家、省市有关规定给予扶持和奖励"⟩
theorem rule_17ec0f94fb37_13 (e : Evidence) :
    review check_17ec0f94fb37_13 e = .differentLevel ↔
    (e check_17ec0f94fb37_13).area = .yes ∧ ∃ k, (e check_17ec0f94fb37_13).category = some k ∧
      k ∉ check_17ec0f94fb37_13.named := other_level_iff check_17ec0f94fb37_13 e
example : tests check_17ec0f94fb37_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
