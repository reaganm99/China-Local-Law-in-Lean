import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十二条（节选）　公建民营的养老机构应当在保障特殊困难老年人养老服务需求的基础上，优先满足中低收入老年人的养老服务需求。
义务履行逐份记录核对
-/
def check_9f28d338bd12_32 : Rule :=
  ⟨"公建民营的养老机构", .duty, "在保障特殊困难老年人养老服务需求的基础上，优先满足中低收入老年人的养老服务需求"⟩
theorem rule_9f28d338bd12_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_9f28d338bd12_32 s allSeen xs = positive check_9f28d338bd12_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9f28d338bd12_32 x) ∧
    (review check_9f28d338bd12_32 s allSeen xs = negative check_9f28d338bd12_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9f28d338bd12_32 xs = .no) :=
  ⟨positive_iff check_9f28d338bd12_32 s allSeen xs, negative_iff check_9f28d338bd12_32 s allSeen xs⟩
example : tests check_9f28d338bd12_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第五十条（节选）　市、旗区人民政府可以依据本条例，制定具体实施细则。
可选行为逐份记录核对
-/
def check_1a31f5ffe9b1_50 : Rule :=
  ⟨"市、旗区人民政府", .permission, "依据本条例，制定具体实施细则"⟩
theorem rule_1a31f5ffe9b1_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a31f5ffe9b1_50 s allSeen xs = positive check_1a31f5ffe9b1_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a31f5ffe9b1_50 x) ∧
    (review check_1a31f5ffe9b1_50 s allSeen xs = negative check_1a31f5ffe9b1_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a31f5ffe9b1_50 xs = .no) :=
  ⟨positive_iff check_1a31f5ffe9b1_50 s allSeen xs, negative_iff check_1a31f5ffe9b1_50 s allSeen xs⟩
example : tests check_1a31f5ffe9b1_50 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第三十条（节选）　市、旗区人民政府应当持续优化营商环境，建立健全民营经济服务体系，为民营经济组织提供政策咨询、人才培训、技术支持和对接投资融资、知识产权、财会税务、法律咨询等服务。
义务履行逐份记录核对
-/
def check_031a5ec38e46_30 : Rule :=
  ⟨"市、旗区人民政府", .duty, "持续优化营商环境，建立健全民营经济服务体系，为民营经济组织提供政策咨询、人才培训、技术支持和对接投资融资、知识产权、财会税务、法律咨询等服务"⟩
theorem rule_031a5ec38e46_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_031a5ec38e46_30 s allSeen xs = positive check_031a5ec38e46_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_031a5ec38e46_30 x) ∧
    (review check_031a5ec38e46_30 s allSeen xs = negative check_031a5ec38e46_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_031a5ec38e46_30 xs = .no) :=
  ⟨positive_iff check_031a5ec38e46_30 s allSeen xs, negative_iff check_031a5ec38e46_30 s allSeen xs⟩
example : tests check_031a5ec38e46_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十三条（节选）　市、旗区人民政府应当将从非常规水综合利用工程或者污水处理厂等取用的非常规水纳入计划用水管理。
义务履行逐份记录核对
-/
def check_50b22565abb8_33 : Rule :=
  ⟨"市、旗区人民政府", .duty, "将从非常规水综合利用工程或者污水处理厂等取用的非常规水纳入计划用水管理"⟩
theorem rule_50b22565abb8_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_50b22565abb8_33 s allSeen xs = positive check_50b22565abb8_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50b22565abb8_33 x) ∧
    (review check_50b22565abb8_33 s allSeen xs = negative check_50b22565abb8_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50b22565abb8_33 xs = .no) :=
  ⟨positive_iff check_50b22565abb8_33 s allSeen xs, negative_iff check_50b22565abb8_33 s allSeen xs⟩
example : tests check_50b22565abb8_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十六条（节选）　市、旗区人民政府应当培育非常规水交易市场，增强相关经营主体开发利用非常规水的内生动力。
义务履行逐份记录核对
-/
def check_50b22565abb8_36 : Rule :=
  ⟨"市、旗区人民政府", .duty, "培育非常规水交易市场，增强相关经营主体开发利用非常规水的内生动力"⟩
theorem rule_50b22565abb8_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_50b22565abb8_36 s allSeen xs = positive check_50b22565abb8_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50b22565abb8_36 x) ∧
    (review check_50b22565abb8_36 s allSeen xs = negative check_50b22565abb8_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50b22565abb8_36 xs = .no) :=
  ⟨positive_iff check_50b22565abb8_36 s allSeen xs, negative_iff check_50b22565abb8_36 s allSeen xs⟩
example : tests check_50b22565abb8_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十二条（节选）　市、旗区人民政府应当为海绵城市建设管理提供人才、技术、工艺、产品等支持，完善产业扶持和创新支持政策，引导和鼓励社会公众参与海绵城市建设。
义务履行逐份记录核对
-/
def check_3c3d3079b2da_22 : Rule :=
  ⟨"市、旗区人民政府", .duty, "为海绵城市建设管理提供人才、技术、工艺、产品等支持，完善产业扶持和创新支持政策，引导和鼓励社会公众参与海绵城市建设"⟩
theorem rule_3c3d3079b2da_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c3d3079b2da_22 s allSeen xs = positive check_3c3d3079b2da_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c3d3079b2da_22 x) ∧
    (review check_3c3d3079b2da_22 s allSeen xs = negative check_3c3d3079b2da_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c3d3079b2da_22 xs = .no) :=
  ⟨positive_iff check_3c3d3079b2da_22 s allSeen xs, negative_iff check_3c3d3079b2da_22 s allSeen xs⟩
example : tests check_3c3d3079b2da_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十八条（节选）　煤炭、石油、天然气开发单位应当在开发范围内因地制宜植树种草，保护和改善生态环境。
义务履行逐份记录核对
-/
def check_acf0f3999ed2_28 : Rule :=
  ⟨"煤炭、石油、天然气开发单位", .duty, "在开发范围内因地制宜植树种草，保护和改善生态环境"⟩
theorem rule_acf0f3999ed2_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_acf0f3999ed2_28 s allSeen xs = positive check_acf0f3999ed2_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_acf0f3999ed2_28 x) ∧
    (review check_acf0f3999ed2_28 s allSeen xs = negative check_acf0f3999ed2_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_acf0f3999ed2_28 xs = .no) :=
  ⟨positive_iff check_acf0f3999ed2_28 s allSeen xs, negative_iff check_acf0f3999ed2_28 s allSeen xs⟩
example : tests check_acf0f3999ed2_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第七条（节选）　市、旗区人民政府及其相关部门应当广泛宣传绿色矿山建设，提高群众对绿色矿山建设的认识水平和参与程度，营造良好的舆论宣传氛围。
义务履行逐份记录核对
-/
def check_4a2dd4f781f3_7 : Rule :=
  ⟨"市、旗区人民政府及其相关部门", .duty, "广泛宣传绿色矿山建设，提高群众对绿色矿山建设的认识水平和参与程度，营造良好的舆论宣传氛围"⟩
theorem rule_4a2dd4f781f3_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_4a2dd4f781f3_7 s allSeen xs = positive check_4a2dd4f781f3_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4a2dd4f781f3_7 x) ∧
    (review check_4a2dd4f781f3_7 s allSeen xs = negative check_4a2dd4f781f3_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4a2dd4f781f3_7 xs = .no) :=
  ⟨positive_iff check_4a2dd4f781f3_7 s allSeen xs, negative_iff check_4a2dd4f781f3_7 s allSeen xs⟩
example : tests check_4a2dd4f781f3_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
