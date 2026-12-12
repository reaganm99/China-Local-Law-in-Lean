import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十七条（节选）　市、区人民政府应当按照管辖权限，开展山体保护范围内既有建设情况的调查和建档工作，根据山体保护专项规划，对不符合相关规划要求的既有建设项目，制定分类处置方案，组织逐步迁出或者拆除，并依法给予补偿。
层级履行核对
-/
def check_351d3dfb8959_27 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照管辖权限，开展山体保护范围内既有建设情况的调查和建档工作，根据山体保护专项规划，对不符合相关规划要求的既有建设项目，制定分类处置方案，组织逐步迁出或者拆除，并依法给予补偿"⟩
theorem rule_351d3dfb8959_27 (e : Evidence) :
    review check_351d3dfb8959_27 e = .differentLevel ↔
    (e check_351d3dfb8959_27).area = .yes ∧ ∃ k, (e check_351d3dfb8959_27).category = some k ∧
      k ∉ check_351d3dfb8959_27.named := other_level_iff check_351d3dfb8959_27 e
example : tests check_351d3dfb8959_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第五条（节选）　市、县（区）人民政府负责辖区内农贸市场规划建设和监督管理，建立综合协调机制，解决农贸市场建设和管理中的重大问题。
层级职责核对
-/
def check_1ad7fd2212c1_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "辖区内农贸市场规划建设和监督管理，建立综合协调机制，解决农贸市场建设和管理中的重大问题"⟩
theorem rule_1ad7fd2212c1_5 (e : Evidence) :
    review check_1ad7fd2212c1_5 e = .differentLevel ↔
    (e check_1ad7fd2212c1_5).area = .yes ∧ ∃ k, (e check_1ad7fd2212c1_5).category = some k ∧
      k ∉ check_1ad7fd2212c1_5.named := other_level_iff check_1ad7fd2212c1_5 e
example : tests check_1ad7fd2212c1_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第十条（节选）　市、县（区）人民政府应当拓展城市公园、绿地、绿道、特色街区、文化馆、博物馆、图书馆、城市书房等公共活动空间的旅游服务功能。
层级履行核对
-/
def check_7794bf47bbd3_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "拓展城市公园、绿地、绿道、特色街区、文化馆、博物馆、图书馆、城市书房等公共活动空间的旅游服务功能"⟩
theorem rule_7794bf47bbd3_10 (e : Evidence) :
    review check_7794bf47bbd3_10 e = .differentLevel ↔
    (e check_7794bf47bbd3_10).area = .yes ∧ ∃ k, (e check_7794bf47bbd3_10).category = some k ∧
      k ∉ check_7794bf47bbd3_10.named := other_level_iff check_7794bf47bbd3_10 e
example : tests check_7794bf47bbd3_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十九条（节选）　市、县（区）人民政府应当将生活垃圾分类管理和污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告。
层级履行核对
-/
def check_9ddc0d9a03f8_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将生活垃圾分类管理和污染防治情况纳入环境状况和环境保护目标完成情况年度报告，向本级人民代表大会或者人民代表大会常务委员会报告"⟩
theorem rule_9ddc0d9a03f8_29 (e : Evidence) :
    review check_9ddc0d9a03f8_29 e = .differentLevel ↔
    (e check_9ddc0d9a03f8_29).area = .yes ∧ ∃ k, (e check_9ddc0d9a03f8_29).category = some k ∧
      k ∉ check_9ddc0d9a03f8_29.named := other_level_iff check_9ddc0d9a03f8_29 e
example : tests check_9ddc0d9a03f8_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十六条（节选）　市人民政府应当在城乡规划和建设中融入白酒历史文化元素，营造酒城文化氛围；
层级履行核对
-/
def check_98c468a8704c_36 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在城乡规划和建设中融入白酒历史文化元素，营造酒城文化氛围"⟩
theorem rule_98c468a8704c_36 (e : Evidence) :
    review check_98c468a8704c_36 e = .differentLevel ↔
    (e check_98c468a8704c_36).area = .yes ∧ ∃ k, (e check_98c468a8704c_36).category = some k ∧
      k ∉ check_98c468a8704c_36.named := other_level_iff check_98c468a8704c_36 e
example : tests check_98c468a8704c_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第六条（节选）　市、县（区）人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划；
层级职责核对
-/
def check_4236045c0ac9_6 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划"⟩
theorem rule_4236045c0ac9_6 (e : Evidence) :
    review check_4236045c0ac9_6 e = .differentLevel ↔
    (e check_4236045c0ac9_6).area = .yes ∧ ∃ k, (e check_4236045c0ac9_6).category = some k ∧
      k ∉ check_4236045c0ac9_6.named := other_level_iff check_4236045c0ac9_6 e
example : tests check_4236045c0ac9_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十五条（节选）　市、县（区）人民政府有关部门应当加强监督检查，对相关保护责任人不履行或者不正确履行保护责任的，通过警示提醒、约谈等方式督促履行。
层级履行核对
-/
def check_4236045c0ac9_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "加强监督检查，对相关保护责任人不履行或者不正确履行保护责任的，通过警示提醒、约谈等方式督促履行"⟩
theorem rule_4236045c0ac9_25 (e : Evidence) :
    review check_4236045c0ac9_25 e = .differentLevel ↔
    (e check_4236045c0ac9_25).area = .yes ∧ ∃ k, (e check_4236045c0ac9_25).category = some k ∧
      k ∉ check_4236045c0ac9_25.named := other_level_iff check_4236045c0ac9_25 e
example : tests check_4236045c0ac9_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十九条（节选）　市、县（区）人民政府应当发挥本地红色资源优势，将红色文化纳入公共文化服务体系，推动长征精神、老区精神等传承弘扬。
层级履行核对
-/
def check_4236045c0ac9_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "发挥本地红色资源优势，将红色文化纳入公共文化服务体系，推动长征精神、老区精神等传承弘扬"⟩
theorem rule_4236045c0ac9_29 (e : Evidence) :
    review check_4236045c0ac9_29 e = .differentLevel ↔
    (e check_4236045c0ac9_29).area = .yes ∧ ∃ k, (e check_4236045c0ac9_29).category = some k ∧
      k ∉ check_4236045c0ac9_29.named := other_level_iff check_4236045c0ac9_29 e
example : tests check_4236045c0ac9_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第四十条（节选）　市、县（区）人民政府应当依托长征国家文化公园建设、成渝地区双城经济圈建设、革命老区振兴发展等，加强跨区域交流合作推广。
层级履行核对
-/
def check_4236045c0ac9_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托长征国家文化公园建设、成渝地区双城经济圈建设、革命老区振兴发展等，加强跨区域交流合作推广"⟩
theorem rule_4236045c0ac9_40 (e : Evidence) :
    review check_4236045c0ac9_40 e = .differentLevel ↔
    (e check_4236045c0ac9_40).area = .yes ∧ ∃ k, (e check_4236045c0ac9_40).category = some k ∧
      k ∉ check_4236045c0ac9_40.named := other_level_iff check_4236045c0ac9_40 e
example : tests check_4236045c0ac9_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
