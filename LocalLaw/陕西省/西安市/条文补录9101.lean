import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十二条（节选）　文物行政部门和开发区管理委员会可以从一般不可移动文物中，选择具有较高历史、艺术、科学价值的依法申报为文物保护单位。
可选行为逐份记录核对
-/
def check_01dfc3440344_32 : Rule :=
  ⟨"文物行政部门和开发区管理委员会", .permission, "从一般不可移动文物中，选择具有较高历史、艺术、科学价值的依法申报为文物保护单位"⟩
theorem rule_01dfc3440344_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_01dfc3440344_32 s allSeen xs = positive check_01dfc3440344_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01dfc3440344_32 x) ∧
    (review check_01dfc3440344_32 s allSeen xs = negative check_01dfc3440344_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01dfc3440344_32 xs = .no) :=
  ⟨positive_iff check_01dfc3440344_32 s allSeen xs, negative_iff check_01dfc3440344_32 s allSeen xs⟩
example : tests check_01dfc3440344_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十二条（节选）　居家养老服务中心（站）、老年人日间照料中心等居家社区养老服务组织应当具备与服务内容相适应的场所、设施设备和工作人员；
义务履行逐份记录核对
-/
def check_9d9c457ca49c_22 : Rule :=
  ⟨"居家养老服务中心（站）、老年人日间照料中心等居家社区养老服务组织", .duty, "具备与服务内容相适应的场所、设施设备和工作人员"⟩
theorem rule_9d9c457ca49c_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d9c457ca49c_22 s allSeen xs = positive check_9d9c457ca49c_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d9c457ca49c_22 x) ∧
    (review check_9d9c457ca49c_22 s allSeen xs = negative check_9d9c457ca49c_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d9c457ca49c_22 xs = .no) :=
  ⟨positive_iff check_9d9c457ca49c_22 s allSeen xs, negative_iff check_9d9c457ca49c_22 s allSeen xs⟩
example : tests check_9d9c457ca49c_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第三十条（节选）　市、区县人民政府应当有计划、分层级、分类别推动养老机构建设，满足老年人多样化的养老服务需求。
义务履行逐份记录核对
-/
def check_9d9c457ca49c_30 : Rule :=
  ⟨"市、区县人民政府", .duty, "有计划、分层级、分类别推动养老机构建设，满足老年人多样化的养老服务需求"⟩
theorem rule_9d9c457ca49c_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d9c457ca49c_30 s allSeen xs = positive check_9d9c457ca49c_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d9c457ca49c_30 x) ∧
    (review check_9d9c457ca49c_30 s allSeen xs = negative check_9d9c457ca49c_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d9c457ca49c_30 xs = .no) :=
  ⟨positive_iff check_9d9c457ca49c_30 s allSeen xs, negative_iff check_9d9c457ca49c_30 s allSeen xs⟩
example : tests check_9d9c457ca49c_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十一条（节选）　养老机构可以通过设立多个服务网点，或者运营管理社区养老服务设施等形式，为邻近居住的老年人提供养老服务。
可选行为逐份记录核对
-/
def check_9d9c457ca49c_41 : Rule :=
  ⟨"养老机构", .permission, "通过设立多个服务网点，或者运营管理社区养老服务设施等形式，为邻近居住的老年人提供养老服务"⟩
theorem rule_9d9c457ca49c_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d9c457ca49c_41 s allSeen xs = positive check_9d9c457ca49c_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d9c457ca49c_41 x) ∧
    (review check_9d9c457ca49c_41 s allSeen xs = negative check_9d9c457ca49c_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d9c457ca49c_41 xs = .no) :=
  ⟨positive_iff check_9d9c457ca49c_41 s allSeen xs, negative_iff check_9d9c457ca49c_41 s allSeen xs⟩
example : tests check_9d9c457ca49c_41 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第八条（节选）　遗址所在地的村民委员会、居民委员会应当成立群众性的遗址保护组织，宣传文物保护法律、法规，协助有关部门做好遗址保护管理工作。
义务履行逐份记录核对
-/
def check_ae25c5f531da_8 : Rule :=
  ⟨"遗址所在地的村民委员会、居民委员会", .duty, "成立群众性的遗址保护组织，宣传文物保护法律、法规，协助有关部门做好遗址保护管理工作"⟩
theorem rule_ae25c5f531da_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_ae25c5f531da_8 s allSeen xs = positive check_ae25c5f531da_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ae25c5f531da_8 x) ∧
    (review check_ae25c5f531da_8 s allSeen xs = negative check_ae25c5f531da_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ae25c5f531da_8 xs = .no) :=
  ⟨positive_iff check_ae25c5f531da_8 s allSeen xs, negative_iff check_ae25c5f531da_8 s allSeen xs⟩
example : tests check_ae25c5f531da_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十五条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_3c64ec771c33_85 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会"⟩
theorem rule_3c64ec771c33_85 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c64ec771c33_85 s allSeen xs = positive check_3c64ec771c33_85.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c64ec771c33_85 x) ∧
    (review check_3c64ec771c33_85 s allSeen xs = negative check_3c64ec771c33_85.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c64ec771c33_85 xs = .no) :=
  ⟨positive_iff check_3c64ec771c33_85 s allSeen xs, negative_iff check_3c64ec771c33_85 s allSeen xs⟩
example : tests check_3c64ec771c33_85 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十四条（节选）　企业工会应当针对企业特点组织职工学习文化、技术、经济和法律知识，协助企业进行职工培训。
义务履行逐份记录核对
-/
def check_8c883f548e4a_24 : Rule :=
  ⟨"企业工会", .duty, "针对企业特点组织职工学习文化、技术、经济和法律知识，协助企业进行职工培训"⟩
theorem rule_8c883f548e4a_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c883f548e4a_24 s allSeen xs = positive check_8c883f548e4a_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c883f548e4a_24 x) ∧
    (review check_8c883f548e4a_24 s allSeen xs = negative check_8c883f548e4a_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c883f548e4a_24 xs = .no) :=
  ⟨positive_iff check_8c883f548e4a_24 s allSeen xs, negative_iff check_8c883f548e4a_24 s allSeen xs⟩
example : tests check_8c883f548e4a_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十五条（节选）　市人民政府各部门和有关区、县人民政府应当支持、配合开发区管理委员会的工作。
义务履行逐份记录核对
-/
def check_55d766e71e23_15 : Rule :=
  ⟨"市人民政府各部门和有关区、县人民政府", .duty, "支持、配合开发区管理委员会的工作"⟩
theorem rule_55d766e71e23_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_55d766e71e23_15 s allSeen xs = positive check_55d766e71e23_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_55d766e71e23_15 x) ∧
    (review check_55d766e71e23_15 s allSeen xs = negative check_55d766e71e23_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_55d766e71e23_15 xs = .no) :=
  ⟨positive_iff check_55d766e71e23_15 s allSeen xs, negative_iff check_55d766e71e23_15 s allSeen xs⟩
example : tests check_55d766e71e23_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十二条（节选）　预拌混凝土和预拌砂浆生产企业、水泥制品生产企业应当全部使用散装水泥。
义务履行逐份记录核对
-/
def check_dda4074896c1_12 : Rule :=
  ⟨"预拌混凝土和预拌砂浆生产企业、水泥制品生产企业", .duty, "全部使用散装水泥"⟩
theorem rule_dda4074896c1_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_dda4074896c1_12 s allSeen xs = positive check_dda4074896c1_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dda4074896c1_12 x) ∧
    (review check_dda4074896c1_12 s allSeen xs = negative check_dda4074896c1_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dda4074896c1_12 xs = .no) :=
  ⟨positive_iff check_dda4074896c1_12 s allSeen xs, negative_iff check_dda4074896c1_12 s allSeen xs⟩
example : tests check_dda4074896c1_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第二十一条（节选）　市、区县人民政府和开发区管理委员会应当发挥历史文化资源优势，丰富旅游载体，发展历史文化旅游。
义务履行逐份记录核对
-/
def check_14146639e4df_21 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会", .duty, "发挥历史文化资源优势，丰富旅游载体，发展历史文化旅游"⟩
theorem rule_14146639e4df_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_14146639e4df_21 s allSeen xs = positive check_14146639e4df_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14146639e4df_21 x) ∧
    (review check_14146639e4df_21 s allSeen xs = negative check_14146639e4df_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14146639e4df_21 xs = .no) :=
  ⟨positive_iff check_14146639e4df_21 s allSeen xs, negative_iff check_14146639e4df_21 s allSeen xs⟩
example : tests check_14146639e4df_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十四条（节选）　西安市人民政府应依据国家有关规定和本条例，制定涉案物品价格鉴证办法。
义务履行逐份记录核对
-/
def check_c82fa09f88f7_24 : Rule :=
  ⟨"西安市人民政府", .duty, "依据国家有关规定和本条例，制定涉案物品价格鉴证办法"⟩
theorem rule_c82fa09f88f7_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_c82fa09f88f7_24 s allSeen xs = positive check_c82fa09f88f7_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c82fa09f88f7_24 x) ∧
    (review check_c82fa09f88f7_24 s allSeen xs = negative check_c82fa09f88f7_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c82fa09f88f7_24 xs = .no) :=
  ⟨positive_iff check_c82fa09f88f7_24 s allSeen xs, negative_iff check_c82fa09f88f7_24 s allSeen xs⟩
example : tests check_c82fa09f88f7_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十条（节选）　市城市管理部门应当通过公开招标等市场竞争方式选择具备特许经营条件的厨余垃圾收集、运输、处理单位。
义务履行逐份记录核对
-/
def check_bd90f033091b_40 : Rule :=
  ⟨"市城市管理部门", .duty, "通过公开招标等市场竞争方式选择具备特许经营条件的厨余垃圾收集、运输、处理单位"⟩
theorem rule_bd90f033091b_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_bd90f033091b_40 s allSeen xs = positive check_bd90f033091b_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bd90f033091b_40 x) ∧
    (review check_bd90f033091b_40 s allSeen xs = negative check_bd90f033091b_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bd90f033091b_40 xs = .no) :=
  ⟨positive_iff check_bd90f033091b_40 s allSeen xs, negative_iff check_bd90f033091b_40 s allSeen xs⟩
example : tests check_bd90f033091b_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第三十五条（节选）　市、区县人民政府应当以科技创新推动传统产业技术升级、设备更新和流程再造，加强数字赋能和智能化改造，促进产业高端化、智能化、绿色化。
义务履行逐份记录核对
-/
def check_545fe7bb1520_35 : Rule :=
  ⟨"市、区县人民政府", .duty, "以科技创新推动传统产业技术升级、设备更新和流程再造，加强数字赋能和智能化改造，促进产业高端化、智能化、绿色化"⟩
theorem rule_545fe7bb1520_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_545fe7bb1520_35 s allSeen xs = positive check_545fe7bb1520_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_545fe7bb1520_35 x) ∧
    (review check_545fe7bb1520_35 s allSeen xs = negative check_545fe7bb1520_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_545fe7bb1520_35 xs = .no) :=
  ⟨positive_iff check_545fe7bb1520_35 s allSeen xs, negative_iff check_545fe7bb1520_35 s allSeen xs⟩
example : tests check_545fe7bb1520_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十一条（节选）　市、相关区县人民政府应当规划和调整产业布局、规模、结构，降低污染物排放量、扩大秦岭生态环境容量，推进绿色发展、循环发展、低碳发展。
义务履行逐份记录核对
-/
def check_d3c2dd0ec7f5_61 : Rule :=
  ⟨"市、相关区县人民政府", .duty, "规划和调整产业布局、规模、结构，降低污染物排放量、扩大秦岭生态环境容量，推进绿色发展、循环发展、低碳发展"⟩
theorem rule_d3c2dd0ec7f5_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3c2dd0ec7f5_61 s allSeen xs = positive check_d3c2dd0ec7f5_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3c2dd0ec7f5_61 x) ∧
    (review check_d3c2dd0ec7f5_61 s allSeen xs = negative check_d3c2dd0ec7f5_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3c2dd0ec7f5_61 xs = .no) :=
  ⟨positive_iff check_d3c2dd0ec7f5_61 s allSeen xs, negative_iff check_d3c2dd0ec7f5_61 s allSeen xs⟩
example : tests check_d3c2dd0ec7f5_61 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十一条（节选）　农家乐、民宿经营者应当依照有关法律法规取得相关审批手续。
义务履行逐份记录核对
-/
def check_d3c2dd0ec7f5_71 : Rule :=
  ⟨"农家乐、民宿经营者", .duty, "依照有关法律法规取得相关审批手续"⟩
theorem rule_d3c2dd0ec7f5_71 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3c2dd0ec7f5_71 s allSeen xs = positive check_d3c2dd0ec7f5_71.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3c2dd0ec7f5_71 x) ∧
    (review check_d3c2dd0ec7f5_71 s allSeen xs = negative check_d3c2dd0ec7f5_71.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3c2dd0ec7f5_71 xs = .no) :=
  ⟨positive_iff check_d3c2dd0ec7f5_71 s allSeen xs, negative_iff check_d3c2dd0ec7f5_71 s allSeen xs⟩
example : tests check_d3c2dd0ec7f5_71 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十二条（节选）　统计人员应保持相对稳定。
义务履行逐份记录核对
-/
def check_96b0e35bfeda_12 : Rule :=
  ⟨"统计人员", .duty, "保持相对稳定"⟩
theorem rule_96b0e35bfeda_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_96b0e35bfeda_12 s allSeen xs = positive check_96b0e35bfeda_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96b0e35bfeda_12 x) ∧
    (review check_96b0e35bfeda_12 s allSeen xs = negative check_96b0e35bfeda_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96b0e35bfeda_12 xs = .no) :=
  ⟨positive_iff check_96b0e35bfeda_12 s allSeen xs, negative_iff check_96b0e35bfeda_12 s allSeen xs⟩
example : tests check_96b0e35bfeda_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第八条（节选）　市、区县人民政府及有关部门应当鼓励和发展节水产业。
义务履行逐份记录核对
-/
def check_4cd559c5f47e_8 : Rule :=
  ⟨"市、区县人民政府及有关部门", .duty, "鼓励和发展节水产业"⟩
theorem rule_4cd559c5f47e_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_4cd559c5f47e_8 s allSeen xs = positive check_4cd559c5f47e_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4cd559c5f47e_8 x) ∧
    (review check_4cd559c5f47e_8 s allSeen xs = negative check_4cd559c5f47e_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4cd559c5f47e_8 xs = .no) :=
  ⟨positive_iff check_4cd559c5f47e_8 s allSeen xs, negative_iff check_4cd559c5f47e_8 s allSeen xs⟩
example : tests check_4cd559c5f47e_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十二条（节选）　行政审批服务部门应当依据委托人满意度评价信息、中介服务机构信用信息、行业主管部门监管信息等，完善综合评价体系，相关评价结果在网上中介服务平台公布。
义务履行逐份记录核对
-/
def check_9e51e4e5653c_12 : Rule :=
  ⟨"行政审批服务部门", .duty, "依据委托人满意度评价信息、中介服务机构信用信息、行业主管部门监管信息等，完善综合评价体系，相关评价结果在网上中介服务平台公布"⟩
theorem rule_9e51e4e5653c_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_9e51e4e5653c_12 s allSeen xs = positive check_9e51e4e5653c_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9e51e4e5653c_12 x) ∧
    (review check_9e51e4e5653c_12 s allSeen xs = negative check_9e51e4e5653c_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9e51e4e5653c_12 xs = .no) :=
  ⟨positive_iff check_9e51e4e5653c_12 s allSeen xs, negative_iff check_9e51e4e5653c_12 s allSeen xs⟩
example : tests check_9e51e4e5653c_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十七条（节选）　市政府财政、审计部门应当在市人大常委会举行会议审查和批准本级决算草案的三十日前，将有关材料提交市人大财经委员会。
义务履行逐份记录核对
-/
def check_e4794d8d1fb3_27 : Rule :=
  ⟨"市政府财政、审计部门", .duty, "在市人大常委会举行会议审查和批准本级决算草案的三十日前，将有关材料提交市人大财经委员会"⟩
theorem rule_e4794d8d1fb3_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_e4794d8d1fb3_27 s allSeen xs = positive check_e4794d8d1fb3_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e4794d8d1fb3_27 x) ∧
    (review check_e4794d8d1fb3_27 s allSeen xs = negative check_e4794d8d1fb3_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e4794d8d1fb3_27 xs = .no) :=
  ⟨positive_iff check_e4794d8d1fb3_27 s allSeen xs, negative_iff check_e4794d8d1fb3_27 s allSeen xs⟩
example : tests check_e4794d8d1fb3_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
