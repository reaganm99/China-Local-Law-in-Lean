import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十三条（节选）　住宅专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，可以建立维修资金统筹分账，
同一记录可选事项核对
-/
def check_b8e68550ffb2_63 : Rule :=
  ⟨"住宅专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，可以", true, .actBuild, "维修资金统筹分账"⟩
theorem rule_b8e68550ffb2_63 (e : Evidence) :
    review check_b8e68550ffb2_63 e = .matched ↔ backed check_b8e68550ffb2_63 e :=
  matched_iff check_b8e68550ffb2_63 e
example : tests check_b8e68550ffb2_63 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开全体会议，
同一记录可选事项核对
-/
def check_35f278c2ae71_46 : Rule :=
  ⟨"常务委员会审议地方性法规案时，根据需要，可以", true, .actConvene, "全体会议"⟩
theorem rule_35f278c2ae71_46 (e : Evidence) :
    review check_35f278c2ae71_46 e = .matched ↔ backed check_35f278c2ae71_46 e :=
  matched_iff check_35f278c2ae71_46 e
example : tests check_35f278c2ae71_46 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，法制工作委员会可以组织对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
同一记录可选事项核对
-/
def check_35f278c2ae71_51 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，法制工作委员会可以", true, .actOrganize, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_35f278c2ae71_51 (e : Evidence) :
    review check_35f278c2ae71_51 e = .matched ↔ backed check_35f278c2ae71_51 e :=
  matched_iff check_35f278c2ae71_51 e
example : tests check_35f278c2ae71_51 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三条（节选）　历史文化名城的保护应当遵循政府主导、各方参与、保护优先、合理利用的原则，
同一记录办理事项核对
-/
def check_b939f66f4944_3 : Rule :=
  ⟨"历史文化名城的保护应当", false, .actFollow, "政府主导、各方参与、保护优先、合理利用的原则"⟩
theorem rule_b939f66f4944_3 (e : Evidence) :
    review check_b939f66f4944_3 e = .matched ↔ backed check_b939f66f4944_3 e :=
  matched_iff check_b939f66f4944_3 e
example : tests check_b939f66f4944_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十五条（节选）　涉及历史城区、历史文化名镇、历史文化名村、中国传统村落和历史建筑等保护内容的控制性详细规划或者村庄规划，应当制定历史文化保护专篇。
同一记录办理事项核对
-/
def check_b939f66f4944_25 : Rule :=
  ⟨"涉及历史城区、历史文化名镇、历史文化名村、中国传统村落和历史建筑等保护内容的控制性详细规划或者村庄规划，应当", false, .actMake, "历史文化保护专篇"⟩
theorem rule_b939f66f4944_25 (e : Evidence) :
    review check_b939f66f4944_25 e = .matched ↔ backed check_b939f66f4944_25 e :=
  matched_iff check_b939f66f4944_25 e
example : tests check_b939f66f4944_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第八条（节选）　相关机关、团体、企业事业单位、村民委员会、居民委员会等应当开展天目湖保护的宣传教育工作，
同一记录办理事项核对
-/
def check_766cd8f4d8c7_8 : Rule :=
  ⟨"相关机关、团体、企业事业单位、村民委员会、居民委员会等应当", false, .actCarryOut, "天目湖保护的宣传教育工作"⟩
theorem rule_766cd8f4d8c7_8 (e : Evidence) :
    review check_766cd8f4d8c7_8 e = .matched ↔ backed check_766cd8f4d8c7_8 e :=
  matched_iff check_766cd8f4d8c7_8 e
example : tests check_766cd8f4d8c7_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三条（节选）　本市旅游业发展应当遵循社会效益、经济效益、生态效益相统一的原则，
同一记录办理事项核对
-/
def check_e3a47bcb1548_3 : Rule :=
  ⟨"本市旅游业发展应当", false, .actFollow, "社会效益、经济效益、生态效益相统一的原则"⟩
theorem rule_e3a47bcb1548_3 (e : Evidence) :
    review check_e3a47bcb1548_3 e = .matched ↔ backed check_e3a47bcb1548_3 e :=
  matched_iff check_e3a47bcb1548_3 e
example : tests check_e3a47bcb1548_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十九条（节选）　市、县级市（区）人民政府应当建立水生态环境保护联席会议制度。
同一记录办理事项核对
-/
def check_16696d088346_49 : Rule :=
  ⟨"市、县级市（区）人民政府应当", false, .actBuild, "水生态环境保护联席会议制度"⟩
theorem rule_16696d088346_49 (e : Evidence) :
    review check_16696d088346_49 e = .matched ↔ backed check_16696d088346_49 e :=
  matched_iff check_16696d088346_49 e
example : tests check_16696d088346_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第六条（节选）　本市各级人民政府及其相关部门、新闻媒体应当开展河道保护管理的宣传教育，
同一记录办理事项核对
-/
def check_9009cfd5370c_6 : Rule :=
  ⟨"本市各级人民政府及其相关部门、新闻媒体应当", false, .actCarryOut, "河道保护管理的宣传教育"⟩
theorem rule_9009cfd5370c_6 (e : Evidence) :
    review check_9009cfd5370c_6 e = .matched ↔ backed check_9009cfd5370c_6 e :=
  matched_iff check_9009cfd5370c_6 e
example : tests check_9009cfd5370c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十四条（节选）　广播、电视、报刊、网站等媒体应当开展生活垃圾分类和污染防治知识的公益宣传，
同一记录办理事项核对
-/
def check_677d81819e91_44 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当", false, .actCarryOut, "生活垃圾分类和污染防治知识的公益宣传"⟩
theorem rule_677d81819e91_44 (e : Evidence) :
    review check_677d81819e91_44 e = .matched ↔ backed check_677d81819e91_44 e :=
  matched_iff check_677d81819e91_44 e
example : tests check_677d81819e91_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立科学分类、多维度的科技创新人才评价机制，
同一记录办理事项核对
-/
def check_b13862ed2e0b_41 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门应当", false, .actBuild, "科学分类、多维度的科技创新人才评价机制"⟩
theorem rule_b13862ed2e0b_41 (e : Evidence) :
    review check_b13862ed2e0b_41 e = .matched ↔ backed check_b13862ed2e0b_41 e :=
  matched_iff check_b13862ed2e0b_41 e
example : tests check_b13862ed2e0b_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十一条（节选）　轨道交通地下空间、出入口、通风亭、冷却塔、无障碍电梯等设施需要与周边建筑结合建设的，周边建筑的所有权人、使用权人应当提供必要的便利。
同一记录办理事项核对
-/
def check_29712bb6cde3_11 : Rule :=
  ⟨"轨道交通地下空间、出入口、通风亭、冷却塔、无障碍电梯等设施需要与周边建筑结合建设的，周边建筑的所有权人、使用权人应当", false, .actSupply, "必要的便利"⟩
theorem rule_29712bb6cde3_11 (e : Evidence) :
    review check_29712bb6cde3_11 e = .matched ↔ backed check_29712bb6cde3_11 e :=
  matched_iff check_29712bb6cde3_11 e
example : tests check_29712bb6cde3_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
