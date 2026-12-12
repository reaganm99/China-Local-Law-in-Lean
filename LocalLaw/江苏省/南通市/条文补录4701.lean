import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当整合人才服务资源，简化人才服务流程，加强人才工作队伍建设，建立健全人才利益诉求反馈机制。
层级履行核对
-/
def check_dc288d5eb02b_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合人才服务资源，简化人才服务流程，加强人才工作队伍建设，建立健全人才利益诉求反馈机制"⟩
theorem rule_dc288d5eb02b_33 (e : Evidence) :
    review check_dc288d5eb02b_33 e = .differentLevel ↔
    (e check_dc288d5eb02b_33).area = .yes ∧ ∃ k, (e check_dc288d5eb02b_33).category = some k ∧
      k ∉ check_dc288d5eb02b_33.named := other_level_iff check_dc288d5eb02b_33 e
example : tests check_dc288d5eb02b_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当完善创新创业扶持政策和激励措施，统筹安排各类支持创新创业的资金，降低市场主体创新创业成本。
层级履行核对
-/
def check_2def7840c361_49 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善创新创业扶持政策和激励措施，统筹安排各类支持创新创业的资金，降低市场主体创新创业成本"⟩
theorem rule_2def7840c361_49 (e : Evidence) :
    review check_2def7840c361_49 e = .differentLevel ↔
    (e check_2def7840c361_49).area = .yes ∧ ∃ k, (e check_2def7840c361_49).category = some k ∧
      k ∉ check_2def7840c361_49.named := other_level_iff check_2def7840c361_49 e
example : tests check_2def7840c361_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十八条（节选）　市、县级人民政府应当挖掘张謇历史文化价值，利用南通博物苑、通海垦牧公司旧址、张謇纪念馆、张謇企业家学院等资源，开发旅游线路，传承和弘扬爱国企业家文化。
层级履行核对
-/
def check_b5ae21e98051_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "挖掘张謇历史文化价值，利用南通博物苑、通海垦牧公司旧址、张謇纪念馆、张謇企业家学院等资源，开发旅游线路，传承和弘扬爱国企业家文化"⟩
theorem rule_b5ae21e98051_18 (e : Evidence) :
    review check_b5ae21e98051_18 e = .differentLevel ↔
    (e check_b5ae21e98051_18).area = .yes ∧ ∃ k, (e check_b5ae21e98051_18).category = some k ∧
      k ∉ check_b5ae21e98051_18.named := other_level_iff check_b5ae21e98051_18 e
example : tests check_b5ae21e98051_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十一条（节选）　市、县级人民政府应当结合城市更新，推动文化活动、旅游景点与商圈、街区、酒店、餐饮等有机融合，鼓励举办音乐节、演唱会、民俗演艺、灯会等活动，打造沉浸式休闲空间。
层级履行核对
-/
def check_b5ae21e98051_21 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合城市更新，推动文化活动、旅游景点与商圈、街区、酒店、餐饮等有机融合，鼓励举办音乐节、演唱会、民俗演艺、灯会等活动，打造沉浸式休闲空间"⟩
theorem rule_b5ae21e98051_21 (e : Evidence) :
    review check_b5ae21e98051_21 e = .differentLevel ↔
    (e check_b5ae21e98051_21).area = .yes ∧ ∃ k, (e check_b5ae21e98051_21).category = some k ∧
      k ∉ check_b5ae21e98051_21.named := other_level_iff check_b5ae21e98051_21 e
example : tests check_b5ae21e98051_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十六条（节选）　市、县级人民政府应当加快建设南通江海游（邮）轮港，推动开发长江、湖泊、运河、近海等水上精品旅游线路，打造江海特色的水上旅游品牌。
层级履行核对
-/
def check_b5ae21e98051_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快建设南通江海游（邮）轮港，推动开发长江、湖泊、运河、近海等水上精品旅游线路，打造江海特色的水上旅游品牌"⟩
theorem rule_b5ae21e98051_26 (e : Evidence) :
    review check_b5ae21e98051_26 e = .differentLevel ↔
    (e check_b5ae21e98051_26).area = .yes ∧ ∃ k, (e check_b5ae21e98051_26).category = some k ∧
      k ∉ check_b5ae21e98051_26.named := other_level_iff check_b5ae21e98051_26 e
example : tests check_b5ae21e98051_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十三条（节选）　市、县级人民政府应当支持和引导文旅企业加强旅游品牌建设，丰富高品质旅游产品供给，推进旅游资源整合、共享，提高企业竞争力，实现文旅融合、产业融合创新发展。
层级履行核对
-/
def check_b5ae21e98051_43 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "支持和引导文旅企业加强旅游品牌建设，丰富高品质旅游产品供给，推进旅游资源整合、共享，提高企业竞争力，实现文旅融合、产业融合创新发展"⟩
theorem rule_b5ae21e98051_43 (e : Evidence) :
    review check_b5ae21e98051_43 e = .differentLevel ↔
    (e check_b5ae21e98051_43).area = .yes ∧ ∃ k, (e check_b5ae21e98051_43).category = some k ∧
      k ∉ check_b5ae21e98051_43.named := other_level_iff check_b5ae21e98051_43 e
example : tests check_b5ae21e98051_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十五条（节选）　市、县级人民政府应当采取措施统筹发展银发经济，推进养老事业和养老产业深度融合，重点发展养老护理、智慧养老、老年用品、老年宜居等养老产业，扩大多层次、多样化、个性化养老服务和产品供给。
层级履行核对
-/
def check_0b0128ef2a8e_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施统筹发展银发经济，推进养老事业和养老产业深度融合，重点发展养老护理、智慧养老、老年用品、老年宜居等养老产业，扩大多层次、多样化、个性化养老服务和产品供给"⟩
theorem rule_0b0128ef2a8e_45 (e : Evidence) :
    review check_0b0128ef2a8e_45 e = .differentLevel ↔
    (e check_0b0128ef2a8e_45).area = .yes ∧ ∃ k, (e check_0b0128ef2a8e_45).category = some k ∧
      k ∉ check_0b0128ef2a8e_45.named := other_level_iff check_0b0128ef2a8e_45 e
example : tests check_0b0128ef2a8e_45 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作作为精神文明建设的重要内容，纳入国民经济和社会发展规划以及年度计划，明确工作目标和职责，建立保障机制，加强相关基础设施的规划、建设和管理，推动文明行为促进工作与经济社会协调发展。
层级履行核对
-/
def check_1aff33edb91e_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将文明行为促进工作作为精神文明建设的重要内容，纳入国民经济和社会发展规划以及年度计划，明确工作目标和职责，建立保障机制，加强相关基础设施的规划、建设和管理，推动文明行为促进工作与经济社会协调发展"⟩
theorem rule_1aff33edb91e_4 (e : Evidence) :
    review check_1aff33edb91e_4 e = .differentLevel ↔
    (e check_1aff33edb91e_4).area = .yes ∧ ∃ k, (e check_1aff33edb91e_4).category = some k ∧
      k ∉ check_1aff33edb91e_4.named := other_level_iff check_1aff33edb91e_4 e
example : tests check_1aff33edb91e_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加快解决老旧小区停车难问题，制定年度工作计划，分步开展综合改造，因地制宜新建、改建、扩建停车场。
层级履行核对
-/
def check_ce0b4a0c23b1_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快解决老旧小区停车难问题，制定年度工作计划，分步开展综合改造，因地制宜新建、改建、扩建停车场"⟩
theorem rule_ce0b4a0c23b1_19 (e : Evidence) :
    review check_ce0b4a0c23b1_19 e = .differentLevel ↔
    (e check_ce0b4a0c23b1_19).area = .yes ∧ ∃ k, (e check_ce0b4a0c23b1_19).category = some k ∧
      k ∉ check_ce0b4a0c23b1_19.named := other_level_iff check_ce0b4a0c23b1_19 e
example : tests check_ce0b4a0c23b1_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当拓宽停车场投资建设渠道，按照谁投资、谁受益原则，鼓励社会资本投资建设公共停车场。
层级履行核对
-/
def check_ce0b4a0c23b1_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "拓宽停车场投资建设渠道，按照谁投资、谁受益原则，鼓励社会资本投资建设公共停车场"⟩
theorem rule_ce0b4a0c23b1_38 (e : Evidence) :
    review check_ce0b4a0c23b1_38 e = .differentLevel ↔
    (e check_ce0b4a0c23b1_38).area = .yes ∧ ∃ k, (e check_ce0b4a0c23b1_38).category = some k ∧
      k ∉ check_ce0b4a0c23b1_38.named := other_level_iff check_ce0b4a0c23b1_38 e
example : tests check_ce0b4a0c23b1_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当对具有历史文化价值的水利工程，按照其原有的功能、建筑特点和历史风貌，加强管理和保护。
层级履行核对
-/
def check_39f3af7ad3ce_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对具有历史文化价值的水利工程，按照其原有的功能、建筑特点和历史风貌，加强管理和保护"⟩
theorem rule_39f3af7ad3ce_26 (e : Evidence) :
    review check_39f3af7ad3ce_26 e = .differentLevel ↔
    (e check_39f3af7ad3ce_26).area = .yes ∧ ∃ k, (e check_39f3af7ad3ce_26).category = some k ∧
      k ∉ check_39f3af7ad3ce_26.named := other_level_iff check_39f3af7ad3ce_26 e
example : tests check_39f3af7ad3ce_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三条（节选）　市、县级人民政府负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划及年度计划，保证消防经费投入，保障消防工作与经济社会发展相适应。
层级职责核对
-/
def check_499aab650e6e_3 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划及年度计划，保证消防经费投入，保障消防工作与经济社会发展相适应"⟩
theorem rule_499aab650e6e_3 (e : Evidence) :
    review check_499aab650e6e_3 e = .differentLevel ↔
    (e check_499aab650e6e_3).area = .yes ∧ ∃ k, (e check_499aab650e6e_3).category = some k ∧
      k ∉ check_499aab650e6e_3.named := other_level_iff check_499aab650e6e_3 e
example : tests check_499aab650e6e_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十二条（节选）　市、县（市、区）人民政府应当围绕民生改善的重大科技需求，在生命健康、生态环保、公共安全和基本公共服务等领域强化关键技术集成应用与综合示范。
层级履行核对
-/
def check_84f95c50e780_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕民生改善的重大科技需求，在生命健康、生态环保、公共安全和基本公共服务等领域强化关键技术集成应用与综合示范"⟩
theorem rule_84f95c50e780_12 (e : Evidence) :
    review check_84f95c50e780_12 e = .differentLevel ↔
    (e check_84f95c50e780_12).area = .yes ∧ ∃ k, (e check_84f95c50e780_12).category = some k ∧
      k ∉ check_84f95c50e780_12.named := other_level_iff check_84f95c50e780_12 e
example : tests check_84f95c50e780_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十五条（节选）　市、县（市、区）人民政府应当坚持以科技创新质量、绩效、贡献为核心的评价导向，加快引导第三方评价主体建立符合科技创新规律的多维度、分类评价机制，鼓励评价结果多领域推广应用。
层级履行核对
-/
def check_84f95c50e780_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持以科技创新质量、绩效、贡献为核心的评价导向，加快引导第三方评价主体建立符合科技创新规律的多维度、分类评价机制，鼓励评价结果多领域推广应用"⟩
theorem rule_84f95c50e780_15 (e : Evidence) :
    review check_84f95c50e780_15 e = .differentLevel ↔
    (e check_84f95c50e780_15).area = .yes ∧ ∃ k, (e check_84f95c50e780_15).category = some k ∧
      k ∉ check_84f95c50e780_15.named := other_level_iff check_84f95c50e780_15 e
example : tests check_84f95c50e780_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当聚焦本地重点产业领域，建立科技招商工作机制，加强科技招商队伍、专业化科创载体、科技服务体系建设，组织开展招商活动。
层级履行核对
-/
def check_84f95c50e780_46 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "聚焦本地重点产业领域，建立科技招商工作机制，加强科技招商队伍、专业化科创载体、科技服务体系建设，组织开展招商活动"⟩
theorem rule_84f95c50e780_46 (e : Evidence) :
    review check_84f95c50e780_46 e = .differentLevel ↔
    (e check_84f95c50e780_46).area = .yes ∧ ∃ k, (e check_84f95c50e780_46).category = some k ∧
      k ∉ check_84f95c50e780_46.named := other_level_iff check_84f95c50e780_46 e
example : tests check_84f95c50e780_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
