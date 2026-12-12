import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第九条（节选）　市、县（市、区）人民政府应当按照规定对在全域旅游发展中做出突出贡献的单位和个人给予表彰、奖励。
层级履行核对
-/
def check_0c77b42616b3_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照规定对在全域旅游发展中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_0c77b42616b3_9 (e : Evidence) :
    review check_0c77b42616b3_9 e = .differentLevel ↔
    (e check_0c77b42616b3_9).area = .yes ∧ ∃ k, (e check_0c77b42616b3_9).category = some k ∧
      k ∉ check_0c77b42616b3_9.named := other_level_iff check_0c77b42616b3_9 e
example : tests check_0c77b42616b3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加快南太行旅游通道、沿黄旅游通道等交通基础设施建设，为全域旅游发展提供交通便利。
层级履行核对
-/
def check_0c77b42616b3_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快南太行旅游通道、沿黄旅游通道等交通基础设施建设，为全域旅游发展提供交通便利"⟩
theorem rule_0c77b42616b3_15 (e : Evidence) :
    review check_0c77b42616b3_15 e = .differentLevel ↔
    (e check_0c77b42616b3_15).area = .yes ∧ ∃ k, (e check_0c77b42616b3_15).category = some k ∧
      k ∉ check_0c77b42616b3_15.named := other_level_iff check_0c77b42616b3_15 e
example : tests check_0c77b42616b3_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当围绕乡村振兴战略，加强规划引领，完善基础设施，优化乡村旅游环境，打造旅游特色村镇，促进乡村旅游可持续发展。
层级履行核对
-/
def check_0c77b42616b3_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕乡村振兴战略，加强规划引领，完善基础设施，优化乡村旅游环境，打造旅游特色村镇，促进乡村旅游可持续发展"⟩
theorem rule_0c77b42616b3_31 (e : Evidence) :
    review check_0c77b42616b3_31 e = .differentLevel ↔
    (e check_0c77b42616b3_31).area = .yes ∧ ∃ k, (e check_0c77b42616b3_31).category = some k ∧
      k ∉ check_0c77b42616b3_31.named := other_level_iff check_0c77b42616b3_31 e
example : tests check_0c77b42616b3_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第八条（节选）　市、县（市）、区人民政府应当将养老服务设施建设作为城市更新的重要内容，利用现有社区综合服务设施、社会公共服务设施和社会福利设施，就近为老年人提供养老服务，避免重复建设和浪费。
层级履行核对
-/
def check_fcbba564cc12_8 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将养老服务设施建设作为城市更新的重要内容，利用现有社区综合服务设施、社会公共服务设施和社会福利设施，就近为老年人提供养老服务，避免重复建设和浪费"⟩
theorem rule_fcbba564cc12_8 (e : Evidence) :
    review check_fcbba564cc12_8 e = .differentLevel ↔
    (e check_fcbba564cc12_8).area = .yes ∧ ∃ k, (e check_fcbba564cc12_8).category = some k ∧
      k ∉ check_fcbba564cc12_8.named := other_level_iff check_fcbba564cc12_8 e
example : tests check_fcbba564cc12_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十四条（节选）　市、县（市）人民政府应当依托国土空间基础信息平台，建立建设项目审批事项协调机制，统筹协调建设项目前期准备、项目性质、项目投资、项目建设条件、市政管线布局、用地指标等事项，并与相关政务服务平台进行衔接，实现信息资源共享互通，提升审批服务效能。
层级履行核对
-/
def check_ad3f4c51018f_24 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "依托国土空间基础信息平台，建立建设项目审批事项协调机制，统筹协调建设项目前期准备、项目性质、项目投资、项目建设条件、市政管线布局、用地指标等事项，并与相关政务服务平台进行衔接，实现信息资源共享互通，提升审批服务效能"⟩
theorem rule_ad3f4c51018f_24 (e : Evidence) :
    review check_ad3f4c51018f_24 e = .differentLevel ↔
    (e check_ad3f4c51018f_24).area = .yes ∧ ∃ k, (e check_ad3f4c51018f_24).category = some k ∧
      k ∉ check_ad3f4c51018f_24.named := other_level_iff check_ad3f4c51018f_24 e
example : tests check_ad3f4c51018f_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第九条（节选）　市、县（市）人民政府应当将城乡社区综合服务设施建设纳入本级国土空间规划予以保障。
层级履行核对
-/
def check_0adaa575d7d1_9 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "将城乡社区综合服务设施建设纳入本级国土空间规划予以保障"⟩
theorem rule_0adaa575d7d1_9 (e : Evidence) :
    review check_0adaa575d7d1_9 e = .differentLevel ↔
    (e check_0adaa575d7d1_9).area = .yes ∧ ∃ k, (e check_0adaa575d7d1_9).category = some k ∧
      k ∉ check_0adaa575d7d1_9.named := other_level_iff check_0adaa575d7d1_9 e
example : tests check_0adaa575d7d1_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在城市市容和环境卫生管理工作中做出突出贡献的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_207f9aafe634_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在城市市容和环境卫生管理工作中做出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_207f9aafe634_7 (e : Evidence) :
    review check_207f9aafe634_7 e = .differentLevel ↔
    (e check_207f9aafe634_7).area = .yes ∧ ∃ k, (e check_207f9aafe634_7).category = some k ∧
      k ∉ check_207f9aafe634_7.named := other_level_iff check_207f9aafe634_7 e
example : tests check_207f9aafe634_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当注重对沿山绿地、沿河湿地、南水北调生态廊道、采煤塌陷地绿带等生态功能区的保护与修复，构建城市绿色生态屏障。
层级履行核对
-/
def check_49d37d16ddd2_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "注重对沿山绿地、沿河湿地、南水北调生态廊道、采煤塌陷地绿带等生态功能区的保护与修复，构建城市绿色生态屏障"⟩
theorem rule_49d37d16ddd2_17 (e : Evidence) :
    review check_49d37d16ddd2_17 e = .differentLevel ↔
    (e check_49d37d16ddd2_17).area = .yes ∧ ∃ k, (e check_49d37d16ddd2_17).category = some k ∧
      k ∉ check_49d37d16ddd2_17.named := other_level_iff check_49d37d16ddd2_17 e
example : tests check_49d37d16ddd2_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十八条（节选）　市、县（市、区）人民政府应当依托城市道路、水系、公园绿地、防护绿地等，建设连接公园、游园、历史古迹等的绿色廊道，为公众提供便捷舒适的慢行、健身、休闲空间。
层级履行核对
-/
def check_49d37d16ddd2_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托城市道路、水系、公园绿地、防护绿地等，建设连接公园、游园、历史古迹等的绿色廊道，为公众提供便捷舒适的慢行、健身、休闲空间"⟩
theorem rule_49d37d16ddd2_18 (e : Evidence) :
    review check_49d37d16ddd2_18 e = .differentLevel ↔
    (e check_49d37d16ddd2_18).area = .yes ∧ ∃ k, (e check_49d37d16ddd2_18).category = some k ∧
      k ∉ check_49d37d16ddd2_18.named := other_level_iff check_49d37d16ddd2_18 e
example : tests check_49d37d16ddd2_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第十二条（节选）　市、县（市、区）人民政府应当调整优化产业结构、能源结构、运输结构、用地结构，对工业、燃煤、机动车船、非道路移动机械、扬尘、农业等大气污染开展综合防治。
层级履行核对
-/
def check_0abe56a7124d_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "调整优化产业结构、能源结构、运输结构、用地结构，对工业、燃煤、机动车船、非道路移动机械、扬尘、农业等大气污染开展综合防治"⟩
theorem rule_0abe56a7124d_12 (e : Evidence) :
    review check_0abe56a7124d_12 e = .differentLevel ↔
    (e check_0abe56a7124d_12).area = .yes ∧ ∃ k, (e check_0abe56a7124d_12).category = some k ∧
      k ∉ check_0abe56a7124d_12.named := other_level_iff check_0abe56a7124d_12 e
example : tests check_0abe56a7124d_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第八条（节选）　市、县（市）、区人民政府及其有关部门应当利用文化和自然遗产日、全民健身日和本市太极拳保护宣传周等重要时间节点，组织开展太极拳宣传推广活动，提高太极拳保护意识，促进太极拳文化传承。
层级履行核对
-/
def check_39c6edf11b33_8 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用文化和自然遗产日、全民健身日和本市太极拳保护宣传周等重要时间节点，组织开展太极拳宣传推广活动，提高太极拳保护意识，促进太极拳文化传承"⟩
theorem rule_39c6edf11b33_8 (e : Evidence) :
    review check_39c6edf11b33_8 e = .differentLevel ↔
    (e check_39c6edf11b33_8).area = .yes ∧ ∃ k, (e check_39c6edf11b33_8).category = some k ∧
      k ∉ check_39c6edf11b33_8.named := other_level_iff check_39c6edf11b33_8 e
example : tests check_39c6edf11b33_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当设立公益性太极拳传习场所，组织编制简单易学、统一规范的太极拳推广套路，通过政府购买服务、社会资助、公益演出等方式，支持开展太极拳进机关、进企业、进学校、进社区、进农村等活动。
层级履行核对
-/
def check_39c6edf11b33_23 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立公益性太极拳传习场所，组织编制简单易学、统一规范的太极拳推广套路，通过政府购买服务、社会资助、公益演出等方式，支持开展太极拳进机关、进企业、进学校、进社区、进农村等活动"⟩
theorem rule_39c6edf11b33_23 (e : Evidence) :
    review check_39c6edf11b33_23 e = .differentLevel ↔
    (e check_39c6edf11b33_23).area = .yes ∧ ∃ k, (e check_39c6edf11b33_23).category = some k ∧
      k ∉ check_39c6edf11b33_23.named := other_level_iff check_39c6edf11b33_23 e
example : tests check_39c6edf11b33_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十五条（节选）　市、县（市）、区人民政府应当充分挖掘太极拳文化，完善太极拳文化旅游、传承实践配套设施，推动开发太极拳体验、休闲、研学、寻根等文化旅游项目，促进太极拳文旅文创产业融合发展。
层级履行核对
-/
def check_39c6edf11b33_25 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "充分挖掘太极拳文化，完善太极拳文化旅游、传承实践配套设施，推动开发太极拳体验、休闲、研学、寻根等文化旅游项目，促进太极拳文旅文创产业融合发展"⟩
theorem rule_39c6edf11b33_25 (e : Evidence) :
    review check_39c6edf11b33_25 e = .differentLevel ↔
    (e check_39c6edf11b33_25).area = .yes ∧ ∃ k, (e check_39c6edf11b33_25).category = some k ∧
      k ∉ check_39c6edf11b33_25.named := other_level_iff check_39c6edf11b33_25 e
example : tests check_39c6edf11b33_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当依托焦作山水、民宿集群等资源优势，发挥太极拳学拳明理、修身养性和强身健体等功能，建设集健康养生和文化传承等为一体的康养目的地。
层级履行核对
-/
def check_39c6edf11b33_28 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托焦作山水、民宿集群等资源优势，发挥太极拳学拳明理、修身养性和强身健体等功能，建设集健康养生和文化传承等为一体的康养目的地"⟩
theorem rule_39c6edf11b33_28 (e : Evidence) :
    review check_39c6edf11b33_28 e = .differentLevel ↔
    (e check_39c6edf11b33_28).area = .yes ∧ ∃ k, (e check_39c6edf11b33_28).category = some k ∧
      k ∉ check_39c6edf11b33_28.named := other_level_iff check_39c6edf11b33_28 e
example : tests check_39c6edf11b33_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当对在生活垃圾分类管理工作中做出显著成绩的单位和个人，按照国家、省有关规定给予表彰、奖励。
层级履行核对
-/
def check_a155eacb85eb_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在生活垃圾分类管理工作中做出显著成绩的单位和个人，按照国家、省有关规定给予表彰、奖励"⟩
theorem rule_a155eacb85eb_43 (e : Evidence) :
    review check_a155eacb85eb_43 e = .differentLevel ↔
    (e check_a155eacb85eb_43).area = .yes ∧ ∃ k, (e check_a155eacb85eb_43).category = some k ∧
      k ∉ check_a155eacb85eb_43.named := other_level_iff check_a155eacb85eb_43 e
example : tests check_a155eacb85eb_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
