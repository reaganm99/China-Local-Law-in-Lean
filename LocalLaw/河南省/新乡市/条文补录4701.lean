import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第五条（节选）　市、县（市、区）人民政府应当将不可移动文物保护事业纳入本级国民经济和社会发展规划，加强不可移动文物保护能力建设，将规划编制、文物普查、文物考古、修缮保养、科学研究、安全防护、宣传教育、专家咨询等所需经费列入本级财政预算。
层级履行核对
-/
def check_0b76e1a64b9a_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将不可移动文物保护事业纳入本级国民经济和社会发展规划，加强不可移动文物保护能力建设，将规划编制、文物普查、文物考古、修缮保养、科学研究、安全防护、宣传教育、专家咨询等所需经费列入本级财政预算"⟩
theorem rule_0b76e1a64b9a_5 (e : Evidence) :
    review check_0b76e1a64b9a_5 e = .differentLevel ↔
    (e check_0b76e1a64b9a_5).area = .yes ∧ ∃ k, (e check_0b76e1a64b9a_5).category = some k ∧
      k ∉ check_0b76e1a64b9a_5.named := other_level_iff check_0b76e1a64b9a_5 e
example : tests check_0b76e1a64b9a_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第六条（节选）　市、县（市、区）人民政府文物保护管理委员会负责协调、解决不可移动文物保护工作的重大问题，建立文物保护专家库，为不可移动文物保护工作提供决策咨询。
层级职责核对
-/
def check_0b76e1a64b9a_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文物保护管理委员会"), false, .assignment, "协调、解决不可移动文物保护工作的重大问题，建立文物保护专家库，为不可移动文物保护工作提供决策咨询"⟩
theorem rule_0b76e1a64b9a_6 (e : Evidence) :
    review check_0b76e1a64b9a_6 e = .differentLevel ↔
    (e check_0b76e1a64b9a_6).area = .yes ∧ ∃ k, (e check_0b76e1a64b9a_6).category = some k ∧
      k ∉ check_0b76e1a64b9a_6.named := other_level_iff check_0b76e1a64b9a_6 e
example : tests check_0b76e1a64b9a_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立不可移动文物检查评估制度，每年对不可移动文物保护情况开展一次检查评估，发现问题及时整改。
层级履行核对
-/
def check_0b76e1a64b9a_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立不可移动文物检查评估制度，每年对不可移动文物保护情况开展一次检查评估，发现问题及时整改"⟩
theorem rule_0b76e1a64b9a_22 (e : Evidence) :
    review check_0b76e1a64b9a_22 e = .differentLevel ↔
    (e check_0b76e1a64b9a_22).area = .yes ∧ ∃ k, (e check_0b76e1a64b9a_22).category = some k ∧
      k ∉ check_0b76e1a64b9a_22.named := other_level_iff check_0b76e1a64b9a_22 e
example : tests check_0b76e1a64b9a_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第十二条（节选）　市、县（市）人民政府教育行政主管部门应当会同城乡规划、住房和城乡建设、国土资源等部门，至少每三年对中小学校、幼儿园专项规划实施情况进行评估，采取论证会、听证会或者其他方式征求公众意见，形成评估报告并附具征求意见情况，在本地主要媒体上向社会公布。
层级履行核对
-/
def check_bc5d833a08e2_12 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], (some "教育行政主管部门"), false, .duty, "会同城乡规划、住房和城乡建设、国土资源等部门，至少每三年对中小学校、幼儿园专项规划实施情况进行评估，采取论证会、听证会或者其他方式征求公众意见，形成评估报告并附具征求意见情况，在本地主要媒体上向社会公布"⟩
theorem rule_bc5d833a08e2_12 (e : Evidence) :
    review check_bc5d833a08e2_12 e = .differentLevel ↔
    (e check_bc5d833a08e2_12).area = .yes ∧ ∃ k, (e check_bc5d833a08e2_12).category = some k ∧
      k ∉ check_bc5d833a08e2_12.named := other_level_iff check_bc5d833a08e2_12 e
example : tests check_bc5d833a08e2_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十条（节选）　市、县（市）、区人民政府及有关部门应当将传统村落保护发展与乡村全面振兴相融合，在延续传统生产生活方式的基础上，支持发展特色种植养殖、农产品加工、文化创意、文旅康养等相关产业。
层级履行核对
-/
def check_1cb0576e86c9_20 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "将传统村落保护发展与乡村全面振兴相融合，在延续传统生产生活方式的基础上，支持发展特色种植养殖、农产品加工、文化创意、文旅康养等相关产业"⟩
theorem rule_1cb0576e86c9_20 (e : Evidence) :
    review check_1cb0576e86c9_20 e = .differentLevel ↔
    (e check_1cb0576e86c9_20).area = .yes ∧ ∃ k, (e check_1cb0576e86c9_20).category = some k ∧
      k ∉ check_1cb0576e86c9_20.named := other_level_iff check_1cb0576e86c9_20 e
example : tests check_1cb0576e86c9_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十一条（节选）　市、县（市）、区人民政府及有关部门应当扶持有条件的传统村落发展休闲农业、乡村研学、乡村民宿等乡村旅游相关产业，推动旅游景区建设与传统村落旅游开发有机衔接。
层级履行核对
-/
def check_1cb0576e86c9_21 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "扶持有条件的传统村落发展休闲农业、乡村研学、乡村民宿等乡村旅游相关产业，推动旅游景区建设与传统村落旅游开发有机衔接"⟩
theorem rule_1cb0576e86c9_21 (e : Evidence) :
    review check_1cb0576e86c9_21 e = .differentLevel ↔
    (e check_1cb0576e86c9_21).area = .yes ∧ ∃ k, (e check_1cb0576e86c9_21).category = some k ∧
      k ∉ check_1cb0576e86c9_21.named := other_level_iff check_1cb0576e86c9_21 e
example : tests check_1cb0576e86c9_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强散煤使用管理，制定奖励或者补贴政策，建设清洁低碳能源项目，推广清洁低碳能源的使用。
层级履行核对
-/
def check_91996095d3f3_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强散煤使用管理，制定奖励或者补贴政策，建设清洁低碳能源项目，推广清洁低碳能源的使用"⟩
theorem rule_91996095d3f3_16 (e : Evidence) :
    review check_91996095d3f3_16 e = .differentLevel ↔
    (e check_91996095d3f3_16).area = .yes ∧ ∃ k, (e check_91996095d3f3_16).category = some k ∧
      k ∉ check_91996095d3f3_16.named := other_level_iff check_91996095d3f3_16 e
example : tests check_91996095d3f3_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三十条（节选）　市人民政府应当整合非紧急类政务服务热线，完善12345政务服务便民热线平台，实行一号对外，集中受理、分类处置、分级负责、归口办理、限时办结、及时反馈、督查考核的工作机制；
层级履行核对
-/
def check_2ddb49be5c22_30 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "整合非紧急类政务服务热线，完善12345政务服务便民热线平台，实行一号对外，集中受理、分类处置、分级负责、归口办理、限时办结、及时反馈、督查考核的工作机制"⟩
theorem rule_2ddb49be5c22_30 (e : Evidence) :
    review check_2ddb49be5c22_30 e = .differentLevel ↔
    (e check_2ddb49be5c22_30).area = .yes ∧ ∃ k, (e check_2ddb49be5c22_30).category = some k ∧
      k ∉ check_2ddb49be5c22_30.named := other_level_iff check_2ddb49be5c22_30 e
example : tests check_2ddb49be5c22_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十五条（节选）　市、县（市）、区人民政府及有关部门应当在保障河道防洪、排涝、供水、生态安全的基础上，科学开发拓展河道的社会服务功能，满足居民休闲、健身、娱乐、旅游等需求。
层级履行核对
-/
def check_1804721f0bae_35 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在保障河道防洪、排涝、供水、生态安全的基础上，科学开发拓展河道的社会服务功能，满足居民休闲、健身、娱乐、旅游等需求"⟩
theorem rule_1804721f0bae_35 (e : Evidence) :
    review check_1804721f0bae_35 e = .differentLevel ↔
    (e check_1804721f0bae_35).area = .yes ∧ ∃ k, (e check_1804721f0bae_35).category = some k ∧
      k ∉ check_1804721f0bae_35.named := other_level_iff check_1804721f0bae_35 e
example : tests check_1804721f0bae_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十二条（节选）　市、县（市）、区人民政府应当对不符合建筑节能强制性标准的既有建筑逐步改造，推进既有建筑供热设施建设，逐步实现分户控制、分户计量。
层级履行核对
-/
def check_31d9dd2d0ee7_12 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对不符合建筑节能强制性标准的既有建筑逐步改造，推进既有建筑供热设施建设，逐步实现分户控制、分户计量"⟩
theorem rule_31d9dd2d0ee7_12 (e : Evidence) :
    review check_31d9dd2d0ee7_12 e = .differentLevel ↔
    (e check_31d9dd2d0ee7_12).area = .yes ∧ ∃ k, (e check_31d9dd2d0ee7_12).category = some k ∧
      k ∉ check_31d9dd2d0ee7_12.named := other_level_iff check_31d9dd2d0ee7_12 e
example : tests check_31d9dd2d0ee7_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
