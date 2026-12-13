import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第八条（节选）　开展人工影响天气作业应当投保安全生产责任保险。
适用语境与履行义务
-/
def check_db1af6d6b201_8 : Rule :=
  ⟨"开展人工影响天气作业", "开展人工影响天气作业", "", "投保安全生产责任保险", .duty⟩
theorem rule_db1af6d6b201_8 (e : Evidence) :
    review check_db1af6d6b201_8 e = outcome check_db1af6d6b201_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_db1af6d6b201_8.context = .yes ∧ e.party check_db1af6d6b201_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db1af6d6b201_8.action = .yes ∧ qualification check_db1af6d6b201_8 e = .yes :=
  review_iff check_db1af6d6b201_8 e
example : tests check_db1af6d6b201_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十五条（节选）　各级人民政府和社会各界应当重视、珍惜老年人的知识、经验和技能。
适用语境与履行义务
-/
def check_a7c6648bb08a_25 : Rule :=
  ⟨"各级人民政府和社会各界", "各级人民政府和社会各界", "", "重视、珍惜老年人的知识、经验和技能", .duty⟩
theorem rule_a7c6648bb08a_25 (e : Evidence) :
    review check_a7c6648bb08a_25 e = outcome check_a7c6648bb08a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7c6648bb08a_25.context = .yes ∧ e.party check_a7c6648bb08a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7c6648bb08a_25.action = .yes ∧ qualification check_a7c6648bb08a_25 e = .yes :=
  review_iff check_a7c6648bb08a_25 e
example : tests check_a7c6648bb08a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十六条（节选）　免费停放的情形应当在停车区域予以公示。
适用语境与履行义务
-/
def check_097c51d32d21_36 : Rule :=
  ⟨"免费停放的情形", "免费停放的情形", "", "在停车区域予以公示", .duty⟩
theorem rule_097c51d32d21_36 (e : Evidence) :
    review check_097c51d32d21_36 e = outcome check_097c51d32d21_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_097c51d32d21_36.context = .yes ∧ e.party check_097c51d32d21_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097c51d32d21_36.action = .yes ∧ qualification check_097c51d32d21_36 e = .yes :=
  review_iff check_097c51d32d21_36 e
example : tests check_097c51d32d21_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十五条（节选）　经营者应当记录、保存预付卡的交易资料。
适用语境与履行义务
-/
def check_d69e5555fb81_15 : Rule :=
  ⟨"经营者", "经营者", "", "记录、保存预付卡的交易资料", .duty⟩
theorem rule_d69e5555fb81_15 (e : Evidence) :
    review check_d69e5555fb81_15 e = outcome check_d69e5555fb81_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d69e5555fb81_15.context = .yes ∧ e.party check_d69e5555fb81_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d69e5555fb81_15.action = .yes ∧ qualification check_d69e5555fb81_15 e = .yes :=
  review_iff check_d69e5555fb81_15 e
example : tests check_d69e5555fb81_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十七条（节选）　城市轨道交通经营单位应当按照有关标准，采取降噪、减振、防尘等措施，减少对周边环境的影响。
适用语境与履行义务
-/
def check_43b306a64e48_17 : Rule :=
  ⟨"城市轨道交通经营单位", "城市轨道交通经营单位", "", "按照有关标准，采取降噪、减振、防尘等措施，减少对周边环境的影响", .duty⟩
theorem rule_43b306a64e48_17 (e : Evidence) :
    review check_43b306a64e48_17 e = outcome check_43b306a64e48_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_43b306a64e48_17.context = .yes ∧ e.party check_43b306a64e48_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43b306a64e48_17.action = .yes ∧ qualification check_43b306a64e48_17 e = .yes :=
  review_iff check_43b306a64e48_17 e
example : tests check_43b306a64e48_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十八条（节选）　国家机关招考公务员、国有企业事业单位招聘人员、学校招生时，对符合规定的志愿者可以优先录（聘）用、录取。
适用语境与选择办理
-/
def check_11dc18d790f9_28 : Rule :=
  ⟨"国家机关招考公务员、国有企业事业单位招聘人员、学校招生时", "对符合规定的志愿者", "", "优先录（聘）用、录取", .choice⟩
theorem rule_11dc18d790f9_28 (e : Evidence) :
    review check_11dc18d790f9_28 e = outcome check_11dc18d790f9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_11dc18d790f9_28.context = .yes ∧ e.party check_11dc18d790f9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11dc18d790f9_28.action = .yes ∧ qualification check_11dc18d790f9_28 e = .yes :=
  review_iff check_11dc18d790f9_28 e
example : tests check_11dc18d790f9_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十二条（节选）　机动车、非道路移动机械及其发动机不得超过标准排放大气污染物。
适用语境与禁止行为
-/
def check_e93ddb2ef599_12 : Rule :=
  ⟨"机动车、非道路移动机械及其发动机", "机动车、非道路移动机械及其发动机", "", "超过标准排放大气污染物", .ban⟩
theorem rule_e93ddb2ef599_12 (e : Evidence) :
    review check_e93ddb2ef599_12 e = outcome check_e93ddb2ef599_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e93ddb2ef599_12.context = .yes ∧ e.party check_e93ddb2ef599_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e93ddb2ef599_12.action = .yes ∧ qualification check_e93ddb2ef599_12 e = .yes :=
  review_iff check_e93ddb2ef599_12 e
example : tests check_e93ddb2ef599_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十条（节选）　市、区县人民政府以及有关部门应当与周边地区人民政府以及有关部门加强气象信息共享、灾害防御、科研科普等方面的协同协作，推动建立跨区域联防联动机制。
适用语境与履行义务
-/
def check_556720ee47d8_10 : Rule :=
  ⟨"市、区县人民政府以及有关部门", "市、区县人民政府以及有关部门", "", "与周边地区人民政府以及有关部门加强气象信息共享、灾害防御、科研科普等方面的协同协作，推动建立跨区域联防联动机制", .duty⟩
theorem rule_556720ee47d8_10 (e : Evidence) :
    review check_556720ee47d8_10 e = outcome check_556720ee47d8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_556720ee47d8_10.context = .yes ∧ e.party check_556720ee47d8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_556720ee47d8_10.action = .yes ∧ qualification check_556720ee47d8_10 e = .yes :=
  review_iff check_556720ee47d8_10 e
example : tests check_556720ee47d8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十六条（节选）　水土保持设施所有权人、使用权人或者有关管理单位应当负责水土保持设施的管理与维护，保障其正常运行。
适用语境与履行义务
-/
def check_3c9b7394c1ce_26 : Rule :=
  ⟨"水土保持设施所有权人、使用权人或者有关管理单位", "水土保持设施所有权人、使用权人或者有关管理单位", "", "负责水土保持设施的管理与维护，保障其正常运行", .duty⟩
theorem rule_3c9b7394c1ce_26 (e : Evidence) :
    review check_3c9b7394c1ce_26 e = outcome check_3c9b7394c1ce_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c9b7394c1ce_26.context = .yes ∧ e.party check_3c9b7394c1ce_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c9b7394c1ce_26.action = .yes ∧ qualification check_3c9b7394c1ce_26 e = .yes :=
  review_iff check_3c9b7394c1ce_26 e
example : tests check_3c9b7394c1ce_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十五条（节选）　开发建设项目应当尽量减少地表硬化，广场、露天停车场、庭院、人行道、隔离带等应采取有利于雨洪入渗的措施。
适用语境与履行义务
-/
def check_6dd2040e348e_15 : Rule :=
  ⟨"开发建设项目", "开发建设项目", "", "尽量减少地表硬化，广场、露天停车场、庭院、人行道、隔离带等应采取有利于雨洪入渗的措施", .duty⟩
theorem rule_6dd2040e348e_15 (e : Evidence) :
    review check_6dd2040e348e_15 e = outcome check_6dd2040e348e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd2040e348e_15.context = .yes ∧ e.party check_6dd2040e348e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd2040e348e_15.action = .yes ∧ qualification check_6dd2040e348e_15 e = .yes :=
  review_iff check_6dd2040e348e_15 e
example : tests check_6dd2040e348e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十七条（节选）　市、区县年度取用水总量不得超过本行政区域取用水总量控制指标。
适用语境与禁止行为
-/
def check_c2dd07cbd482_27 : Rule :=
  ⟨"市、区县年度取用水总量", "市、区县年度取用水总量", "", "超过本行政区域取用水总量控制指标", .ban⟩
theorem rule_c2dd07cbd482_27 (e : Evidence) :
    review check_c2dd07cbd482_27 e = outcome check_c2dd07cbd482_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2dd07cbd482_27.context = .yes ∧ e.party check_c2dd07cbd482_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2dd07cbd482_27.action = .yes ∧ qualification check_c2dd07cbd482_27 e = .yes :=
  review_iff check_c2dd07cbd482_27 e
example : tests check_c2dd07cbd482_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十条（节选）　物业管理区域内业主共有部分的维修费用可以从住宅专项维修资金中列支。
适用语境与选择办理
-/
def check_6a0924ef5b6d_70 : Rule :=
  ⟨"物业管理区域内业主共有部分的维修费用", "物业管理区域内业主共有部分的维修费用", "", "从住宅专项维修资金中列支", .choice⟩
theorem rule_6a0924ef5b6d_70 (e : Evidence) :
    review check_6a0924ef5b6d_70 e = outcome check_6a0924ef5b6d_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a0924ef5b6d_70.context = .yes ∧ e.party check_6a0924ef5b6d_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a0924ef5b6d_70.action = .yes ∧ qualification check_6a0924ef5b6d_70 e = .yes :=
  review_iff check_6a0924ef5b6d_70 e
example : tests check_6a0924ef5b6d_70 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十三条（节选）　在符合环保要求的情况下，可以对炉渣、飞灰等综合利用。
适用语境与选择办理
-/
def check_5792722dfe78_33 : Rule :=
  ⟨"在符合环保要求的情况下", "在符合环保要求的情况下", "", "对炉渣、飞灰等综合利用", .choice⟩
theorem rule_5792722dfe78_33 (e : Evidence) :
    review check_5792722dfe78_33 e = outcome check_5792722dfe78_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5792722dfe78_33.context = .yes ∧ e.party check_5792722dfe78_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5792722dfe78_33.action = .yes ∧ qualification check_5792722dfe78_33 e = .yes :=
  review_iff check_5792722dfe78_33 e
example : tests check_5792722dfe78_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三条（节选）　绿化工作应当坚持科学规划、因地制宜、政府主导、社会参与的原则，注重生态、景观、文化协调统一，统筹城乡绿化发展，体现泉城风貌特色。
适用语境与履行义务
-/
def check_d875caf8823f_3 : Rule :=
  ⟨"绿化工作", "绿化工作", "", "坚持科学规划、因地制宜、政府主导、社会参与的原则，注重生态、景观、文化协调统一，统筹城乡绿化发展，体现泉城风貌特色", .duty⟩
theorem rule_d875caf8823f_3 (e : Evidence) :
    review check_d875caf8823f_3 e = outcome check_d875caf8823f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d875caf8823f_3.context = .yes ∧ e.party check_d875caf8823f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d875caf8823f_3.action = .yes ∧ qualification check_d875caf8823f_3 e = .yes :=
  review_iff check_d875caf8823f_3 e
example : tests check_d875caf8823f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第六条（节选）　钢结构建筑应用应当坚持生态环保发展理念，注重改革创新，鼓励科技研发，严格质量安全标准，培育龙头企业，拓宽应用领域，加快创新科技成果转化，促进建筑业转型升级。
适用语境与履行义务
-/
def check_f3f9f3acdb3d_6 : Rule :=
  ⟨"钢结构建筑应用", "钢结构建筑应用", "", "坚持生态环保发展理念，注重改革创新，鼓励科技研发，严格质量安全标准，培育龙头企业，拓宽应用领域，加快创新科技成果转化，促进建筑业转型升级", .duty⟩
theorem rule_f3f9f3acdb3d_6 (e : Evidence) :
    review check_f3f9f3acdb3d_6 e = outcome check_f3f9f3acdb3d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3f9f3acdb3d_6.context = .yes ∧ e.party check_f3f9f3acdb3d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3f9f3acdb3d_6.action = .yes ∧ qualification check_f3f9f3acdb3d_6 e = .yes :=
  review_iff check_f3f9f3acdb3d_6 e
example : tests check_f3f9f3acdb3d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十五条（节选）　地震观测环境保护范围应当依法纳入土地利用总体规划和城乡规划。
适用语境与履行义务
-/
def check_6130f85cc416_15 : Rule :=
  ⟨"地震观测环境保护范围", "地震观测环境保护范围", "", "依法纳入土地利用总体规划和城乡规划", .duty⟩
theorem rule_6130f85cc416_15 (e : Evidence) :
    review check_6130f85cc416_15 e = outcome check_6130f85cc416_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6130f85cc416_15.context = .yes ∧ e.party check_6130f85cc416_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6130f85cc416_15.action = .yes ∧ qualification check_6130f85cc416_15 e = .yes :=
  review_iff check_6130f85cc416_15 e
example : tests check_6130f85cc416_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五条（节选）　高新区应当以科技创新为基础，建设成为科技创新示范、科技成果孵化和辐射、高新技术产业化、出口创汇以及创新人才培育的基地，实现高新技术成果的商品化、产业化和国际化。
适用语境与履行义务
-/
def check_83f3af86cb9d_5 : Rule :=
  ⟨"高新区", "高新区", "", "以科技创新为基础，建设成为科技创新示范、科技成果孵化和辐射、高新技术产业化、出口创汇以及创新人才培育的基地，实现高新技术成果的商品化、产业化和国际化", .duty⟩
theorem rule_83f3af86cb9d_5 (e : Evidence) :
    review check_83f3af86cb9d_5 e = outcome check_83f3af86cb9d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_83f3af86cb9d_5.context = .yes ∧ e.party check_83f3af86cb9d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83f3af86cb9d_5.action = .yes ∧ qualification check_83f3af86cb9d_5 e = .yes :=
  review_iff check_83f3af86cb9d_5 e
example : tests check_83f3af86cb9d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
