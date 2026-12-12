import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内的传统村落保护工作，将传统村落保护纳入本级国民经济和社会发展规划以及国土空间规划，保护所需经费列入本级财政预算。
层级职责核对
-/
def check_dae0d98ef92d_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内的传统村落保护工作，将传统村落保护纳入本级国民经济和社会发展规划以及国土空间规划，保护所需经费列入本级财政预算"⟩
theorem rule_dae0d98ef92d_5 (e : Evidence) :
    review check_dae0d98ef92d_5 e = .differentLevel ↔
    (e check_dae0d98ef92d_5).area = .yes ∧ ∃ k, (e check_dae0d98ef92d_5).category = some k ∧
      k ∉ check_dae0d98ef92d_5.named := other_level_iff check_dae0d98ef92d_5 e
example : tests check_dae0d98ef92d_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十一条（节选）　市人民政府应当加强与安阳市、新乡市、焦作市、濮阳市人民政府在生态保护、灾害防治、产业发展、应急联动、联合执法等方面的区域协作；
层级履行核对
-/
def check_856b8d6d6417_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "加强与安阳市、新乡市、焦作市、濮阳市人民政府在生态保护、灾害防治、产业发展、应急联动、联合执法等方面的区域协作"⟩
theorem rule_856b8d6d6417_11 (e : Evidence) :
    review check_856b8d6d6417_11 e = .differentLevel ↔
    (e check_856b8d6d6417_11).area = .yes ∧ ∃ k, (e check_856b8d6d6417_11).category = some k ∧
      k ∉ check_856b8d6d6417_11.named := other_level_iff check_856b8d6d6417_11 e
example : tests check_856b8d6d6417_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第九条（节选）　市人民政府生态环境主管部门负责组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测。
层级职责核对
-/
def check_1b642e31db52_9 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域的大气环境质量和大气污染源监测网络，开展大气环境质量和大气污染源监测"⟩
theorem rule_1b642e31db52_9 (e : Evidence) :
    review check_1b642e31db52_9 e = .differentLevel ↔
    (e check_1b642e31db52_9).area = .yes ∧ ∃ k, (e check_1b642e31db52_9).category = some k ∧
      k ∉ check_1b642e31db52_9.named := other_level_iff check_1b642e31db52_9 e
example : tests check_1b642e31db52_9 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三条（节选）　市、县（区）人民政府负责制定鼓励和支持本行政区域内循环经济发展的产业政策，调整产业结构，落实部门责任，并建立循环经济生态城市建设联席会议制度，协调解决循环经济生态城市建设中的重大问题，促进循环经济生态城市发展。
层级职责核对
-/
def check_815670e9a2aa_3 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "制定鼓励和支持本行政区域内循环经济发展的产业政策，调整产业结构，落实部门责任，并建立循环经济生态城市建设联席会议制度，协调解决循环经济生态城市建设中的重大问题，促进循环经济生态城市发展"⟩
theorem rule_815670e9a2aa_3 (e : Evidence) :
    review check_815670e9a2aa_3 e = .differentLevel ↔
    (e check_815670e9a2aa_3).area = .yes ∧ ∃ k, (e check_815670e9a2aa_3).category = some k ∧
      k ∉ check_815670e9a2aa_3.named := other_level_iff check_815670e9a2aa_3 e
example : tests check_815670e9a2aa_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十条（节选）　市、县（区）人民政府应当采取委托、指定或者购买服务等方式，建立综合性循环经济生态城市建设信息平台，向社会提供信息和技术服务。
层级履行核对
-/
def check_815670e9a2aa_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "采取委托、指定或者购买服务等方式，建立综合性循环经济生态城市建设信息平台，向社会提供信息和技术服务"⟩
theorem rule_815670e9a2aa_10 (e : Evidence) :
    review check_815670e9a2aa_10 e = .differentLevel ↔
    (e check_815670e9a2aa_10).area = .yes ∧ ∃ k, (e check_815670e9a2aa_10).category = some k ∧
      k ∉ check_815670e9a2aa_10.named := other_level_iff check_815670e9a2aa_10 e
example : tests check_815670e9a2aa_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十一条（节选）　市、县（区）人民政府应当建立互利共生的循环产业生态网，引导鼓励各类产业园区内企业采用废弃物交换、循环利用和清洁生产等循环经济手段，重点完善清洁能源与新材料、绿色食品、镁精深加工等行业产业并形成生态工业链条，促进绿色循环经济发展。
层级履行核对
-/
def check_815670e9a2aa_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立互利共生的循环产业生态网，引导鼓励各类产业园区内企业采用废弃物交换、循环利用和清洁生产等循环经济手段，重点完善清洁能源与新材料、绿色食品、镁精深加工等行业产业并形成生态工业链条，促进绿色循环经济发展"⟩
theorem rule_815670e9a2aa_11 (e : Evidence) :
    review check_815670e9a2aa_11 e = .differentLevel ↔
    (e check_815670e9a2aa_11).area = .yes ∧ ∃ k, (e check_815670e9a2aa_11).category = some k ∧
      k ∉ check_815670e9a2aa_11.named := other_level_iff check_815670e9a2aa_11 e
example : tests check_815670e9a2aa_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第三条（节选）　市、县、区人民政府应当保障各类市场主体公平参与市场竞争，营造公平的市场环境、政策环境、法治环境，确保权利平等、机会平等、规则平等。
层级履行核对
-/
def check_ca5b4197d59e_3 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "保障各类市场主体公平参与市场竞争，营造公平的市场环境、政策环境、法治环境，确保权利平等、机会平等、规则平等"⟩
theorem rule_ca5b4197d59e_3 (e : Evidence) :
    review check_ca5b4197d59e_3 e = .differentLevel ↔
    (e check_ca5b4197d59e_3).area = .yes ∧ ∃ k, (e check_ca5b4197d59e_3).category = some k ∧
      k ∉ check_ca5b4197d59e_3.named := other_level_iff check_ca5b4197d59e_3 e
example : tests check_ca5b4197d59e_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
