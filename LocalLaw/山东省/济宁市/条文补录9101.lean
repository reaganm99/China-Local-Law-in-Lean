import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十五条（节选）　农村生活污水治理设施覆盖范围内的村民以及其他排放农村生活污水的单位和个人，应当将生活污水排入污水治理设施。
义务履行逐份记录核对
-/
def check_83908b107ac3_25 : Rule :=
  ⟨"农村生活污水治理设施覆盖范围内的村民以及其他排放农村生活污水的单位和个人", .duty, "将生活污水排入污水治理设施"⟩
theorem rule_83908b107ac3_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_83908b107ac3_25 s allSeen xs = positive check_83908b107ac3_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83908b107ac3_25 x) ∧
    (review check_83908b107ac3_25 s allSeen xs = negative check_83908b107ac3_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83908b107ac3_25 xs = .no) :=
  ⟨positive_iff check_83908b107ac3_25 s allSeen xs, negative_iff check_83908b107ac3_25 s allSeen xs⟩
example : tests check_83908b107ac3_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第五十六条（节选）　环境卫生设施的所有人或者管理人应当对破损、陈旧的设施及时修复或者更新，保持完好、整洁。
义务履行逐份记录核对
-/
def check_4142b0dcd456_56 : Rule :=
  ⟨"环境卫生设施的所有人或者管理人", .duty, "对破损、陈旧的设施及时修复或者更新，保持完好、整洁"⟩
theorem rule_4142b0dcd456_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_4142b0dcd456_56 s allSeen xs = positive check_4142b0dcd456_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4142b0dcd456_56 x) ∧
    (review check_4142b0dcd456_56 s allSeen xs = negative check_4142b0dcd456_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4142b0dcd456_56 xs = .no) :=
  ⟨positive_iff check_4142b0dcd456_56 s allSeen xs, negative_iff check_4142b0dcd456_56 s allSeen xs⟩
example : tests check_4142b0dcd456_56 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十八条（节选）　公民应当崇尚科学，抵制邪教，反对封建迷信；
义务履行逐份记录核对
-/
def check_cc49fe915bac_18 : Rule :=
  ⟨"公民", .duty, "崇尚科学，抵制邪教，反对封建迷信"⟩
theorem rule_cc49fe915bac_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_cc49fe915bac_18 s allSeen xs = positive check_cc49fe915bac_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cc49fe915bac_18 x) ∧
    (review check_cc49fe915bac_18 s allSeen xs = negative check_cc49fe915bac_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cc49fe915bac_18 xs = .no) :=
  ⟨positive_iff check_cc49fe915bac_18 s allSeen xs, negative_iff check_cc49fe915bac_18 s allSeen xs⟩
example : tests check_cc49fe915bac_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第四十三条（节选）　市、县（市、区）人民政府办公室应当扩大电子政务网络覆盖范围，建设全市一体化的政务协同办公系统。
义务履行逐份记录核对
-/
def check_9749cb09df81_43 : Rule :=
  ⟨"市、县（市、区）人民政府办公室", .duty, "扩大电子政务网络覆盖范围，建设全市一体化的政务协同办公系统"⟩
theorem rule_9749cb09df81_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_9749cb09df81_43 s allSeen xs = positive check_9749cb09df81_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9749cb09df81_43 x) ∧
    (review check_9749cb09df81_43 s allSeen xs = negative check_9749cb09df81_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9749cb09df81_43 xs = .no) :=
  ⟨positive_iff check_9749cb09df81_43 s allSeen xs, negative_iff check_9749cb09df81_43 s allSeen xs⟩
example : tests check_9749cb09df81_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十五条（节选）　市、沿河县（市、区）人民政府水务部门应当在泗河干流、大中型水库取引水口，安装水量计量设施，进行实时监督管理。
义务履行逐份记录核对
-/
def check_e4bb4907277a_35 : Rule :=
  ⟨"市、沿河县（市、区）人民政府水务部门", .duty, "在泗河干流、大中型水库取引水口，安装水量计量设施，进行实时监督管理"⟩
theorem rule_e4bb4907277a_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_e4bb4907277a_35 s allSeen xs = positive check_e4bb4907277a_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e4bb4907277a_35 x) ∧
    (review check_e4bb4907277a_35 s allSeen xs = negative check_e4bb4907277a_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e4bb4907277a_35 xs = .no) :=
  ⟨positive_iff check_e4bb4907277a_35 s allSeen xs, negative_iff check_e4bb4907277a_35 s allSeen xs⟩
example : tests check_e4bb4907277a_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
