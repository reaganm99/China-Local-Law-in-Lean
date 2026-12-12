import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十三条（节选）　市、县级人民政府应当支持鼓励传统地方戏剧演出团体和个人参加重大艺术赛事、重大活动，支持开展国内外巡演、展演、交流活动，展示优秀创作成果，扩大传统地方戏剧影响。
层级履行核对
-/
def check_16727c12d46f_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持鼓励传统地方戏剧演出团体和个人参加重大艺术赛事、重大活动，支持开展国内外巡演、展演、交流活动，展示优秀创作成果，扩大传统地方戏剧影响"⟩
theorem rule_16727c12d46f_23 (e : Evidence) :
    review check_16727c12d46f_23 e = .differentLevel ↔
    (e check_16727c12d46f_23).area = .yes ∧ ∃ k, (e check_16727c12d46f_23).category = some k ∧
      k ∉ check_16727c12d46f_23.named := other_level_iff check_16727c12d46f_23 e
example : tests check_16727c12d46f_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第六条（节选）　市、县级人民政府应当组建由建筑、规划、文物、历史、文化、土地、消防、经济、民族、宗教和法律等领域专家组成的咨询专家库，对重大事项、重大政策和保护利用措施等进行论证或者评审，提供专业咨询意见。
层级履行核对
-/
def check_35a9ae37604f_6 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组建由建筑、规划、文物、历史、文化、土地、消防、经济、民族、宗教和法律等领域专家组成的咨询专家库，对重大事项、重大政策和保护利用措施等进行论证或者评审，提供专业咨询意见"⟩
theorem rule_35a9ae37604f_6 (e : Evidence) :
    review check_35a9ae37604f_6 e = .differentLevel ↔
    (e check_35a9ae37604f_6).area = .yes ∧ ∃ k, (e check_35a9ae37604f_6).category = some k ∧
      k ∉ check_35a9ae37604f_6.named := other_level_iff check_35a9ae37604f_6 e
example : tests check_35a9ae37604f_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四条（节选）　市人民政府负责领导、统筹、协调全市城市更新工作。
层级职责核对
-/
def check_6e7ba13f4f1d_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "领导、统筹、协调全市城市更新工作"⟩
theorem rule_6e7ba13f4f1d_4 (e : Evidence) :
    review check_6e7ba13f4f1d_4 e = .differentLevel ↔
    (e check_6e7ba13f4f1d_4).area = .yes ∧ ∃ k, (e check_6e7ba13f4f1d_4).category = some k ∧
      k ∉ check_6e7ba13f4f1d_4.named := other_level_iff check_6e7ba13f4f1d_4 e
example : tests check_6e7ba13f4f1d_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第五条（节选）　县级人民政府应当明确具体部门主管本辖区的城市更新工作。
层级履行核对
-/
def check_6e7ba13f4f1d_5 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "明确具体部门主管本辖区的城市更新工作"⟩
theorem rule_6e7ba13f4f1d_5 (e : Evidence) :
    review check_6e7ba13f4f1d_5 e = .differentLevel ↔
    (e check_6e7ba13f4f1d_5).area = .yes ∧ ∃ k, (e check_6e7ba13f4f1d_5).category = some k ∧
      k ∉ check_6e7ba13f4f1d_5.named := other_level_iff check_6e7ba13f4f1d_5 e
example : tests check_6e7ba13f4f1d_5 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十五条（节选）　市、县级人民政府及其有关部门应当畅通公众监督参与渠道。
层级履行核对
-/
def check_6e7ba13f4f1d_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "畅通公众监督参与渠道"⟩
theorem rule_6e7ba13f4f1d_45 (e : Evidence) :
    review check_6e7ba13f4f1d_45 e = .differentLevel ↔
    (e check_6e7ba13f4f1d_45).area = .yes ∧ ∃ k, (e check_6e7ba13f4f1d_45).category = some k ∧
      k ∉ check_6e7ba13f4f1d_45.named := other_level_iff check_6e7ba13f4f1d_45 e
example : tests check_6e7ba13f4f1d_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据大气污染物排放控制标准和排放状况，优化产业布局，制定实施重污染企业搬迁改造或者关闭退出计划。
层级履行核对
-/
def check_fe6e45bc579f_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据大气污染物排放控制标准和排放状况，优化产业布局，制定实施重污染企业搬迁改造或者关闭退出计划"⟩
theorem rule_fe6e45bc579f_9 (e : Evidence) :
    review check_fe6e45bc579f_9 e = .differentLevel ↔
    (e check_fe6e45bc579f_9).area = .yes ∧ ∃ k, (e check_fe6e45bc579f_9).category = some k ∧
      k ∉ check_fe6e45bc579f_9.named := other_level_iff check_fe6e45bc579f_9 e
example : tests check_fe6e45bc579f_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十九条（节选）　乡镇人民政府应当对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反法律、法规和国家政策规定，侵害妇女合法权益的内容责令改正。
层级履行核对
-/
def check_b5fa0ed35a9c_19 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "对村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定进行指导，对其中违反法律、法规和国家政策规定，侵害妇女合法权益的内容责令改正"⟩
theorem rule_b5fa0ed35a9c_19 (e : Evidence) :
    review check_b5fa0ed35a9c_19 e = .differentLevel ↔
    (e check_b5fa0ed35a9c_19).area = .yes ∧ ∃ k, (e check_b5fa0ed35a9c_19).category = some k ∧
      k ∉ check_b5fa0ed35a9c_19.named := other_level_iff check_b5fa0ed35a9c_19 e
example : tests check_b5fa0ed35a9c_19 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第六条（节选）　市、县（市、区）人民政府应当对在村庄建设中成绩突出的单位或者个人给予奖励。
层级履行核对
-/
def check_77217e2e99d3_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在村庄建设中成绩突出的单位或者个人给予奖励"⟩
theorem rule_77217e2e99d3_6 (e : Evidence) :
    review check_77217e2e99d3_6 e = .differentLevel ↔
    (e check_77217e2e99d3_6).area = .yes ∧ ∃ k, (e check_77217e2e99d3_6).category = some k ∧
      k ∉ check_77217e2e99d3_6.named := other_level_iff check_77217e2e99d3_6 e
example : tests check_77217e2e99d3_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十条（节选）　市、县级人民政府应当建设气象灾害监测、预警、信息传播、应急处置、紧急避难等气象灾害防御基础设施。
层级履行核对
-/
def check_f1b305a135e4_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设气象灾害监测、预警、信息传播、应急处置、紧急避难等气象灾害防御基础设施"⟩
theorem rule_f1b305a135e4_10 (e : Evidence) :
    review check_f1b305a135e4_10 e = .differentLevel ↔
    (e check_f1b305a135e4_10).area = .yes ∧ ∃ k, (e check_f1b305a135e4_10).category = some k ∧
      k ∉ check_f1b305a135e4_10.named := other_level_iff check_f1b305a135e4_10 e
example : tests check_f1b305a135e4_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第六条（节选）　市和县（市、区）人民政府应当对在水资源开发、利用、节约、保护和管理工作中，做出显著成绩的单位和个人给予表彰、奖励。
层级履行核对
-/
def check_f0d16e0372f3_6 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在水资源开发、利用、节约、保护和管理工作中，做出显著成绩的单位和个人给予表彰、奖励"⟩
theorem rule_f0d16e0372f3_6 (e : Evidence) :
    review check_f0d16e0372f3_6 e = .differentLevel ↔
    (e check_f0d16e0372f3_6).area = .yes ∧ ∃ k, (e check_f0d16e0372f3_6).category = some k ∧
      k ∉ check_f0d16e0372f3_6.named := other_level_iff check_f0d16e0372f3_6 e
example : tests check_f0d16e0372f3_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第四条（节选）　市、县级人民政府负责烈士纪念设施的保护和管理，将其纳入本地国民经济和社会发展规划、国土空间规划，所需日常保护管理和维修改造经费列入本级财政预算。
层级职责核对
-/
def check_25cd46befd3f_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "烈士纪念设施的保护和管理，将其纳入本地国民经济和社会发展规划、国土空间规划，所需日常保护管理和维修改造经费列入本级财政预算"⟩
theorem rule_25cd46befd3f_4 (e : Evidence) :
    review check_25cd46befd3f_4 e = .differentLevel ↔
    (e check_25cd46befd3f_4).area = .yes ∧ ∃ k, (e check_25cd46befd3f_4).category = some k ∧
      k ∉ check_25cd46befd3f_4.named := other_level_iff check_25cd46befd3f_4 e
example : tests check_25cd46befd3f_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第十九条（节选）　市人民政府应当向列入磁州窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选。
层级履行核对
-/
def check_d3dc80683c58_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "向列入磁州窑文化资源保护名录的技艺代表人颁发证书，在同等条件下，将其作为认定或者推荐各级非物质文化遗产项目代表性传承人的优先人选"⟩
theorem rule_d3dc80683c58_19 (e : Evidence) :
    review check_d3dc80683c58_19 e = .differentLevel ↔
    (e check_d3dc80683c58_19).area = .yes ∧ ∃ k, (e check_d3dc80683c58_19).category = some k ∧
      k ∉ check_d3dc80683c58_19.named := other_level_iff check_d3dc80683c58_19 e
example : tests check_d3dc80683c58_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第四条（节选）　市和县（市、区）人民政府应当鼓励、支持和促进职业教育校企合作，建立政府主导、校企互动、行业指导的校企合作运行机制，统筹协调本地区校企合作的发展规划、资源配置、经费保障、监督指导等工作，表彰、奖励在促进职业教育校企合作中做出显著成绩的单位和个人。
层级履行核对
-/
def check_68c7473b2872_4 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励、支持和促进职业教育校企合作，建立政府主导、校企互动、行业指导的校企合作运行机制，统筹协调本地区校企合作的发展规划、资源配置、经费保障、监督指导等工作，表彰、奖励在促进职业教育校企合作中做出显著成绩的单位和个人"⟩
theorem rule_68c7473b2872_4 (e : Evidence) :
    review check_68c7473b2872_4 e = .differentLevel ↔
    (e check_68c7473b2872_4).area = .yes ∧ ∃ k, (e check_68c7473b2872_4).category = some k ∧
      k ∉ check_68c7473b2872_4.named := other_level_iff check_68c7473b2872_4 e
example : tests check_68c7473b2872_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
