import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第九条（节选）　市、县（市）教育主管部门应当会同自然资源和规划等有关部门，每五年组织开展一次中小学校布局规划实施情况评估。
义务履行逐份记录核对
-/
def check_88fd3e1c00e3_9 : Rule :=
  ⟨"市、县（市）教育主管部门", .duty, "会同自然资源和规划等有关部门，每五年组织开展一次中小学校布局规划实施情况评估"⟩
theorem rule_88fd3e1c00e3_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_88fd3e1c00e3_9 s allSeen xs = positive check_88fd3e1c00e3_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_88fd3e1c00e3_9 x) ∧
    (review check_88fd3e1c00e3_9 s allSeen xs = negative check_88fd3e1c00e3_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_88fd3e1c00e3_9 xs = .no) :=
  ⟨positive_iff check_88fd3e1c00e3_9 s allSeen xs, negative_iff check_88fd3e1c00e3_9 s allSeen xs⟩
example : tests check_88fd3e1c00e3_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十八条（节选）　区、县（市）人民代表大会及其常务委员会可以就地方事务提出立法建议，组织或者参与依法提出立法议案。
可选行为逐份记录核对
-/
def check_bfd4409ecff7_18 : Rule :=
  ⟨"区、县（市）人民代表大会及其常务委员会", .permission, "就地方事务提出立法建议，组织或者参与依法提出立法议案"⟩
theorem rule_bfd4409ecff7_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_bfd4409ecff7_18 s allSeen xs = positive check_bfd4409ecff7_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bfd4409ecff7_18 x) ∧
    (review check_bfd4409ecff7_18 s allSeen xs = negative check_bfd4409ecff7_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bfd4409ecff7_18 xs = .no) :=
  ⟨positive_iff check_bfd4409ecff7_18 s allSeen xs, negative_iff check_bfd4409ecff7_18 s allSeen xs⟩
example : tests check_bfd4409ecff7_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第六十二条（节选）　市、区、县（市）、镇、乡人民政府应当增加镇、村环境卫生基础设施建设投入，逐步完善垃圾收集、运输、处理等环境卫生设施，科学合理设置垃圾消纳处置场。
义务履行逐份记录核对
-/
def check_3dc8d3147aba_62 : Rule :=
  ⟨"市、区、县（市）、镇、乡人民政府", .duty, "增加镇、村环境卫生基础设施建设投入，逐步完善垃圾收集、运输、处理等环境卫生设施，科学合理设置垃圾消纳处置场"⟩
theorem rule_3dc8d3147aba_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_3dc8d3147aba_62 s allSeen xs = positive check_3dc8d3147aba_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3dc8d3147aba_62 x) ∧
    (review check_3dc8d3147aba_62 s allSeen xs = negative check_3dc8d3147aba_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3dc8d3147aba_62 xs = .no) :=
  ⟨positive_iff check_3dc8d3147aba_62 s allSeen xs, negative_iff check_3dc8d3147aba_62 s allSeen xs⟩
example : tests check_3dc8d3147aba_62 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第十九条（节选）　市交通运输行政主管部门应当在核发《经营许可证》和《线路(航线)许可证》后7个工作日内为营运车辆、船只办理《营运证》。
义务履行逐份记录核对
-/
def check_b5fb1aad4ce3_19 : Rule :=
  ⟨"市交通运输行政主管部门", .duty, "在核发《经营许可证》和《线路(航线)许可证》后7个工作日内为营运车辆、船只办理《营运证》"⟩
theorem rule_b5fb1aad4ce3_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5fb1aad4ce3_19 s allSeen xs = positive check_b5fb1aad4ce3_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5fb1aad4ce3_19 x) ∧
    (review check_b5fb1aad4ce3_19 s allSeen xs = negative check_b5fb1aad4ce3_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5fb1aad4ce3_19 xs = .no) :=
  ⟨positive_iff check_b5fb1aad4ce3_19 s allSeen xs, negative_iff check_b5fb1aad4ce3_19 s allSeen xs⟩
example : tests check_b5fb1aad4ce3_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第十九条（节选）　有关管理部门应当依照相关规定及时调查处理。
义务履行逐份记录核对
-/
def check_cad4bcf4d01a_19 : Rule :=
  ⟨"有关管理部门", .duty, "依照相关规定及时调查处理"⟩
theorem rule_cad4bcf4d01a_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_cad4bcf4d01a_19 s allSeen xs = positive check_cad4bcf4d01a_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cad4bcf4d01a_19 x) ∧
    (review check_cad4bcf4d01a_19 s allSeen xs = negative check_cad4bcf4d01a_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cad4bcf4d01a_19 xs = .no) :=
  ⟨positive_iff check_cad4bcf4d01a_19 s allSeen xs, negative_iff check_cad4bcf4d01a_19 s allSeen xs⟩
example : tests check_cad4bcf4d01a_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第十二条（节选）　学校应当每日组织学生进行广播体操、跑步等体育活动；
义务履行逐份记录核对
-/
def check_a8eb9c3d8121_12 : Rule :=
  ⟨"学校", .duty, "每日组织学生进行广播体操、跑步等体育活动"⟩
theorem rule_a8eb9c3d8121_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8eb9c3d8121_12 s allSeen xs = positive check_a8eb9c3d8121_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8eb9c3d8121_12 x) ∧
    (review check_a8eb9c3d8121_12 s allSeen xs = negative check_a8eb9c3d8121_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8eb9c3d8121_12 xs = .no) :=
  ⟨positive_iff check_a8eb9c3d8121_12 s allSeen xs, negative_iff check_a8eb9c3d8121_12 s allSeen xs⟩
example : tests check_a8eb9c3d8121_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三十三条（节选）　教育行政部门、学校应当在班主任及各学科教师岗前培训、业务进修、日常培训等各类培训中，将心理健康教育作为必修内容予以重点安排。
义务履行逐份记录核对
-/
def check_a8eb9c3d8121_33 : Rule :=
  ⟨"教育行政部门、学校", .duty, "在班主任及各学科教师岗前培训、业务进修、日常培训等各类培训中，将心理健康教育作为必修内容予以重点安排"⟩
theorem rule_a8eb9c3d8121_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8eb9c3d8121_33 s allSeen xs = positive check_a8eb9c3d8121_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8eb9c3d8121_33 x) ∧
    (review check_a8eb9c3d8121_33 s allSeen xs = negative check_a8eb9c3d8121_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8eb9c3d8121_33 xs = .no) :=
  ⟨positive_iff check_a8eb9c3d8121_33 s allSeen xs, negative_iff check_a8eb9c3d8121_33 s allSeen xs⟩
example : tests check_a8eb9c3d8121_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十四条（节选）　市、县（市）交通运输部门应当为已进行驾驶员从业资格注册的巡游车驾驶员办理服务监督卡。
义务履行逐份记录核对
-/
def check_cde91cab2cd8_24 : Rule :=
  ⟨"市、县（市）交通运输部门", .duty, "为已进行驾驶员从业资格注册的巡游车驾驶员办理服务监督卡"⟩
theorem rule_cde91cab2cd8_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_cde91cab2cd8_24 s allSeen xs = positive check_cde91cab2cd8_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cde91cab2cd8_24 x) ∧
    (review check_cde91cab2cd8_24 s allSeen xs = negative check_cde91cab2cd8_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cde91cab2cd8_24 xs = .no) :=
  ⟨positive_iff check_cde91cab2cd8_24 s allSeen xs, negative_iff check_cde91cab2cd8_24 s allSeen xs⟩
example : tests check_cde91cab2cd8_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十条（节选）　建设、施工单位应当将使用预拌混凝土价格纳入工程概算、施工图预算、工程量清单报价以及竣工结算。
义务履行逐份记录核对
-/
def check_09fb2516b39b_20 : Rule :=
  ⟨"建设、施工单位", .duty, "将使用预拌混凝土价格纳入工程概算、施工图预算、工程量清单报价以及竣工结算"⟩
theorem rule_09fb2516b39b_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_09fb2516b39b_20 s allSeen xs = positive check_09fb2516b39b_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_09fb2516b39b_20 x) ∧
    (review check_09fb2516b39b_20 s allSeen xs = negative check_09fb2516b39b_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_09fb2516b39b_20 xs = .no) :=
  ⟨positive_iff check_09fb2516b39b_20 s allSeen xs, negative_iff check_09fb2516b39b_20 s allSeen xs⟩
example : tests check_09fb2516b39b_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十一条（节选）　散装水泥、预拌混凝土供应单位，应当依据合同约定按时足量供应散装水泥和预拌混凝土。
义务履行逐份记录核对
-/
def check_09fb2516b39b_21 : Rule :=
  ⟨"散装水泥、预拌混凝土供应单位", .duty, "依据合同约定按时足量供应散装水泥和预拌混凝土"⟩
theorem rule_09fb2516b39b_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_09fb2516b39b_21 s allSeen xs = positive check_09fb2516b39b_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_09fb2516b39b_21 x) ∧
    (review check_09fb2516b39b_21 s allSeen xs = negative check_09fb2516b39b_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_09fb2516b39b_21 xs = .no) :=
  ⟨positive_iff check_09fb2516b39b_21 s allSeen xs, negative_iff check_09fb2516b39b_21 s allSeen xs⟩
example : tests check_09fb2516b39b_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第九条（节选）　建设单位可以根据施工条件的准备情况，就整个建设工程项目或者单项工程申请施工许可。
可选行为逐份记录核对
-/
def check_8b7cb6ae18ec_9 : Rule :=
  ⟨"建设单位", .permission, "根据施工条件的准备情况，就整个建设工程项目或者单项工程申请施工许可"⟩
theorem rule_8b7cb6ae18ec_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b7cb6ae18ec_9 s allSeen xs = positive check_8b7cb6ae18ec_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b7cb6ae18ec_9 x) ∧
    (review check_8b7cb6ae18ec_9 s allSeen xs = negative check_8b7cb6ae18ec_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b7cb6ae18ec_9 xs = .no) :=
  ⟨positive_iff check_8b7cb6ae18ec_9 s allSeen xs, negative_iff check_8b7cb6ae18ec_9 s allSeen xs⟩
example : tests check_8b7cb6ae18ec_9 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十八条（节选）　房地产经纪从业人员应当以执业的房地产经纪机构名义发布房源信息。
义务履行逐份记录核对
-/
def check_149080b38a14_18 : Rule :=
  ⟨"房地产经纪从业人员", .duty, "以执业的房地产经纪机构名义发布房源信息"⟩
theorem rule_149080b38a14_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_149080b38a14_18 s allSeen xs = positive check_149080b38a14_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_149080b38a14_18 x) ∧
    (review check_149080b38a14_18 s allSeen xs = negative check_149080b38a14_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_149080b38a14_18 xs = .no) :=
  ⟨positive_iff check_149080b38a14_18 s allSeen xs, negative_iff check_149080b38a14_18 s allSeen xs⟩
example : tests check_149080b38a14_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十七条（节选）　市人民政府和沿江区、县人民政府应当引导利用符合条件的工业遗存、老旧厂房等，开发具有科普教育、文化展示、工艺演示、产品体验、休闲娱乐等功能的工业旅游产品和线路。
义务履行逐份记录核对
-/
def check_f97717d27600_17 : Rule :=
  ⟨"市人民政府和沿江区、县人民政府", .duty, "引导利用符合条件的工业遗存、老旧厂房等，开发具有科普教育、文化展示、工艺演示、产品体验、休闲娱乐等功能的工业旅游产品和线路"⟩
theorem rule_f97717d27600_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_f97717d27600_17 s allSeen xs = positive check_f97717d27600_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f97717d27600_17 x) ∧
    (review check_f97717d27600_17 s allSeen xs = negative check_f97717d27600_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f97717d27600_17 xs = .no) :=
  ⟨positive_iff check_f97717d27600_17 s allSeen xs, negative_iff check_f97717d27600_17 s allSeen xs⟩
example : tests check_f97717d27600_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十九条（节选）　市和区、县（市）人民政府应当根据年度水生态评价报告调整水功能区，科学配置水资源，保障生活和生产用水安全。
义务履行逐份记录核对
-/
def check_06f057ae29d9_19 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "根据年度水生态评价报告调整水功能区，科学配置水资源，保障生活和生产用水安全"⟩
theorem rule_06f057ae29d9_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_06f057ae29d9_19 s allSeen xs = positive check_06f057ae29d9_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_06f057ae29d9_19 x) ∧
    (review check_06f057ae29d9_19 s allSeen xs = negative check_06f057ae29d9_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_06f057ae29d9_19 xs = .no) :=
  ⟨positive_iff check_06f057ae29d9_19 s allSeen xs, negative_iff check_06f057ae29d9_19 s allSeen xs⟩
example : tests check_06f057ae29d9_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第三十三条（节选）　有关单位和人员应当予以配合。
义务履行逐份记录核对
-/
def check_11efe21df3fe_33 : Rule :=
  ⟨"有关单位和人员", .duty, "予以配合"⟩
theorem rule_11efe21df3fe_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_11efe21df3fe_33 s allSeen xs = positive check_11efe21df3fe_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11efe21df3fe_33 x) ∧
    (review check_11efe21df3fe_33 s allSeen xs = negative check_11efe21df3fe_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11efe21df3fe_33 xs = .no) :=
  ⟨positive_iff check_11efe21df3fe_33 s allSeen xs, negative_iff check_11efe21df3fe_33 s allSeen xs⟩
example : tests check_11efe21df3fe_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第九条（节选）　市、区县（市）人民政府应当将国民经济和社会发展计划、政府工作报告中关于经济社会发展目标及民生项目的完成情况在下一年度政府工作报告中予以说明。
义务履行逐份记录核对
-/
def check_94544702489d_9 : Rule :=
  ⟨"市、区县（市）人民政府", .duty, "将国民经济和社会发展计划、政府工作报告中关于经济社会发展目标及民生项目的完成情况在下一年度政府工作报告中予以说明"⟩
theorem rule_94544702489d_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_94544702489d_9 s allSeen xs = positive check_94544702489d_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94544702489d_9 x) ∧
    (review check_94544702489d_9 s allSeen xs = negative check_94544702489d_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94544702489d_9 xs = .no) :=
  ⟨positive_iff check_94544702489d_9 s allSeen xs, negative_iff check_94544702489d_9 s allSeen xs⟩
example : tests check_94544702489d_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
