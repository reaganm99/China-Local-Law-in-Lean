import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第十八条（节选）　市生态环境、水行政、自然资源、农业农村等部门以及区人民政府应当与中山市人民政府有关部门、有关镇人民政府协商解决前山河流域保护的有关事项；
义务履行逐份记录核对
-/
def check_c3a431782db0_18 : Rule :=
  ⟨"市生态环境、水行政、自然资源、农业农村等部门以及区人民政府", .duty, "与中山市人民政府有关部门、有关镇人民政府协商解决前山河流域保护的有关事项"⟩
theorem rule_c3a431782db0_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3a431782db0_18 s allSeen xs = positive check_c3a431782db0_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3a431782db0_18 x) ∧
    (review check_c3a431782db0_18 s allSeen xs = negative check_c3a431782db0_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3a431782db0_18 xs = .no) :=
  ⟨positive_iff check_c3a431782db0_18 s allSeen xs, negative_iff check_c3a431782db0_18 s allSeen xs⟩
example : tests check_c3a431782db0_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第三十六条（节选）　大型活动的主办、承办单位应当将文明保障内容纳入活动方案中，完善相应保障措施，加强对参加人员的文明宣传和教育。
义务履行逐份记录核对
-/
def check_a7368e6db50d_36 : Rule :=
  ⟨"大型活动的主办、承办单位", .duty, "将文明保障内容纳入活动方案中，完善相应保障措施，加强对参加人员的文明宣传和教育"⟩
theorem rule_a7368e6db50d_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7368e6db50d_36 s allSeen xs = positive check_a7368e6db50d_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7368e6db50d_36 x) ∧
    (review check_a7368e6db50d_36 s allSeen xs = negative check_a7368e6db50d_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7368e6db50d_36 xs = .no) :=
  ⟨positive_iff check_a7368e6db50d_36 s allSeen xs, negative_iff check_a7368e6db50d_36 s allSeen xs⟩
example : tests check_a7368e6db50d_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十九条（节选）　市海上搜救中心办公室应当设置并公布海上遇险求救专用电话,保持二十四小时值班。
义务履行逐份记录核对
-/
def check_3c4dcfe661fa_39 : Rule :=
  ⟨"市海上搜救中心办公室", .duty, "设置并公布海上遇险求救专用电话,保持二十四小时值班"⟩
theorem rule_3c4dcfe661fa_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c4dcfe661fa_39 s allSeen xs = positive check_3c4dcfe661fa_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c4dcfe661fa_39 x) ∧
    (review check_3c4dcfe661fa_39 s allSeen xs = negative check_3c4dcfe661fa_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c4dcfe661fa_39 xs = .no) :=
  ⟨positive_iff check_3c4dcfe661fa_39 s allSeen xs, negative_iff check_3c4dcfe661fa_39 s allSeen xs⟩
example : tests check_3c4dcfe661fa_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
