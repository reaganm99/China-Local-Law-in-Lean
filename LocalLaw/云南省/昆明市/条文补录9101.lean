import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十九条（节选）　常委会、有关专门委员会，应当对市人民代表大会或者常委会通过的代表议案的决议或者决定的贯彻落实情况进行监督检查。
义务履行逐份记录核对
-/
def check_d6e0292b4402_19 : Rule :=
  ⟨"常委会、有关专门委员会", .duty, "对市人民代表大会或者常委会通过的代表议案的决议或者决定的贯彻落实情况进行监督检查"⟩
theorem rule_d6e0292b4402_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_d6e0292b4402_19 s allSeen xs = positive check_d6e0292b4402_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d6e0292b4402_19 x) ∧
    (review check_d6e0292b4402_19 s allSeen xs = negative check_d6e0292b4402_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d6e0292b4402_19 xs = .no) :=
  ⟨positive_iff check_d6e0292b4402_19 s allSeen xs, negative_iff check_d6e0292b4402_19 s allSeen xs⟩
example : tests check_d6e0292b4402_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十一条（节选）　市人民代表大会常务委员会组成人员必须从市人民代表大会代表中提名产生。
义务履行逐份记录核对
-/
def check_2a43a59234a9_51 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员", .duty, "从市人民代表大会代表中提名产生"⟩
theorem rule_2a43a59234a9_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_2a43a59234a9_51 s allSeen xs = positive check_2a43a59234a9_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2a43a59234a9_51 x) ∧
    (review check_2a43a59234a9_51 s allSeen xs = negative check_2a43a59234a9_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2a43a59234a9_51 xs = .no) :=
  ⟨positive_iff check_2a43a59234a9_51 s allSeen xs, negative_iff check_2a43a59234a9_51 s allSeen xs⟩
example : tests check_2a43a59234a9_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十三条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当加快养老机构提质改造，设置护理型床位，开设失能老年人照护单元。
义务履行逐份记录核对
-/
def check_314241a8136c_13 : Rule :=
  ⟨"市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", .duty, "加快养老机构提质改造，设置护理型床位，开设失能老年人照护单元"⟩
theorem rule_314241a8136c_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_314241a8136c_13 s allSeen xs = positive check_314241a8136c_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_314241a8136c_13 x) ∧
    (review check_314241a8136c_13 s allSeen xs = negative check_314241a8136c_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_314241a8136c_13 xs = .no) :=
  ⟨positive_iff check_314241a8136c_13 s allSeen xs, negative_iff check_314241a8136c_13 s allSeen xs⟩
example : tests check_314241a8136c_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第五条（节选）　人大街道工委下设办公室，可以与街道党政综合办公室合署办公，并配备相应的专职工作人员。
可选行为逐份记录核对
-/
def check_40cac6144dfc_5 : Rule :=
  ⟨"人大街道工委下设办公室", .permission, "与街道党政综合办公室合署办公，并配备相应的专职工作人员"⟩
theorem rule_40cac6144dfc_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_40cac6144dfc_5 s allSeen xs = positive check_40cac6144dfc_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40cac6144dfc_5 x) ∧
    (review check_40cac6144dfc_5 s allSeen xs = negative check_40cac6144dfc_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40cac6144dfc_5 xs = .no) :=
  ⟨positive_iff check_40cac6144dfc_5 s allSeen xs, negative_iff check_40cac6144dfc_5 s allSeen xs⟩
example : tests check_40cac6144dfc_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第六条（节选）　工会应当成立工会劳动法律监督委员会。
义务履行逐份记录核对
-/
def check_34dc228e38ec_6 : Rule :=
  ⟨"工会", .duty, "成立工会劳动法律监督委员会"⟩
theorem rule_34dc228e38ec_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_34dc228e38ec_6 s allSeen xs = positive check_34dc228e38ec_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34dc228e38ec_6 x) ∧
    (review check_34dc228e38ec_6 s allSeen xs = negative check_34dc228e38ec_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34dc228e38ec_6 xs = .no) :=
  ⟨positive_iff check_34dc228e38ec_6 s allSeen xs, negative_iff check_34dc228e38ec_6 s allSeen xs⟩
example : tests check_34dc228e38ec_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十条（节选）　居民委员会、村民委员会、行业协会及其他社会组织，应当在居民公约、村规民约、行业服务规范中对文明行为相关内容进行约定。
义务履行逐份记录核对
-/
def check_7299504fe63b_20 : Rule :=
  ⟨"居民委员会、村民委员会、行业协会及其他社会组织", .duty, "在居民公约、村规民约、行业服务规范中对文明行为相关内容进行约定"⟩
theorem rule_7299504fe63b_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_7299504fe63b_20 s allSeen xs = positive check_7299504fe63b_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7299504fe63b_20 x) ∧
    (review check_7299504fe63b_20 s allSeen xs = negative check_7299504fe63b_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7299504fe63b_20 xs = .no) :=
  ⟨positive_iff check_7299504fe63b_20 s allSeen xs, negative_iff check_7299504fe63b_20 s allSeen xs⟩
example : tests check_7299504fe63b_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第五条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当指导、支持和帮助村民委员会、村民小组开展村务公开工作，提供必要的经费保障，建立检查、考评、奖惩制度。
义务履行逐份记录核对
-/
def check_b486ba50a4e7_5 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .duty, "指导、支持和帮助村民委员会、村民小组开展村务公开工作，提供必要的经费保障，建立检查、考评、奖惩制度"⟩
theorem rule_b486ba50a4e7_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_b486ba50a4e7_5 s allSeen xs = positive check_b486ba50a4e7_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b486ba50a4e7_5 x) ∧
    (review check_b486ba50a4e7_5 s allSeen xs = negative check_b486ba50a4e7_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b486ba50a4e7_5 xs = .no) :=
  ⟨positive_iff check_b486ba50a4e7_5 s allSeen xs, negative_iff check_b486ba50a4e7_5 s allSeen xs⟩
example : tests check_b486ba50a4e7_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十一条（节选）　清真肉食制品的加工经营单位和个人，应当在清真定点屠宰厂（场）采购畜禽产品。
义务履行逐份记录核对
-/
def check_9134a8b2eaa8_21 : Rule :=
  ⟨"清真肉食制品的加工经营单位和个人", .duty, "在清真定点屠宰厂（场）采购畜禽产品"⟩
theorem rule_9134a8b2eaa8_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_9134a8b2eaa8_21 s allSeen xs = positive check_9134a8b2eaa8_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9134a8b2eaa8_21 x) ∧
    (review check_9134a8b2eaa8_21 s allSeen xs = negative check_9134a8b2eaa8_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9134a8b2eaa8_21 xs = .no) :=
  ⟨positive_iff check_9134a8b2eaa8_21 s allSeen xs, negative_iff check_9134a8b2eaa8_21 s allSeen xs⟩
example : tests check_9134a8b2eaa8_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第四条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当坚持人民健康优先发展的战略思想，将爱国卫生工作纳入国民经济和社会发展中长期规划和年度计划，将爱国卫生工作经费纳入财政预算予以保障。
义务履行逐份记录核对
-/
def check_52a38d29d67c_4 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .duty, "坚持人民健康优先发展的战略思想，将爱国卫生工作纳入国民经济和社会发展中长期规划和年度计划，将爱国卫生工作经费纳入财政预算予以保障"⟩
theorem rule_52a38d29d67c_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_52a38d29d67c_4 s allSeen xs = positive check_52a38d29d67c_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52a38d29d67c_4 x) ∧
    (review check_52a38d29d67c_4 s allSeen xs = negative check_52a38d29d67c_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52a38d29d67c_4 xs = .no) :=
  ⟨positive_iff check_52a38d29d67c_4 s allSeen xs, negative_iff check_52a38d29d67c_4 s allSeen xs⟩
example : tests check_52a38d29d67c_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十一条（节选）　市场监管、商务、农业农村等部门应当积极推行净菜上市和洁净农副产品进城。
义务履行逐份记录核对
-/
def check_8e05d4791ce3_21 : Rule :=
  ⟨"市场监管、商务、农业农村等部门", .duty, "积极推行净菜上市和洁净农副产品进城"⟩
theorem rule_8e05d4791ce3_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_8e05d4791ce3_21 s allSeen xs = positive check_8e05d4791ce3_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8e05d4791ce3_21 x) ∧
    (review check_8e05d4791ce3_21 s allSeen xs = negative check_8e05d4791ce3_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8e05d4791ce3_21 xs = .no) :=
  ⟨positive_iff check_8e05d4791ce3_21 s allSeen xs, negative_iff check_8e05d4791ce3_21 s allSeen xs⟩
example : tests check_8e05d4791ce3_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
