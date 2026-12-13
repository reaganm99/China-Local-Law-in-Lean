import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十八条（节选）　市、县（市、区）人民政府住房和城乡建设、文物行政主管部门应当为历史文化名城、名镇、名村的保护提供信息和技术指导。
义务履行逐份记录核对
-/
def check_4b5aa0d8d87f_28 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设、文物行政主管部门", .duty, "为历史文化名城、名镇、名村的保护提供信息和技术指导"⟩
theorem rule_4b5aa0d8d87f_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_4b5aa0d8d87f_28 s allSeen xs = positive check_4b5aa0d8d87f_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4b5aa0d8d87f_28 x) ∧
    (review check_4b5aa0d8d87f_28 s allSeen xs = negative check_4b5aa0d8d87f_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4b5aa0d8d87f_28 xs = .no) :=
  ⟨positive_iff check_4b5aa0d8d87f_28 s allSeen xs, negative_iff check_4b5aa0d8d87f_28 s allSeen xs⟩
example : tests check_4b5aa0d8d87f_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第九条（节选）　房屋承租人等使用人应当按照法律法规的规定以及合同约定安全使用房屋，承担相应的房屋安全责任。
义务履行逐份记录核对
-/
def check_f75dcba1fc6f_9 : Rule :=
  ⟨"房屋承租人等使用人", .duty, "按照法律法规的规定以及合同约定安全使用房屋，承担相应的房屋安全责任"⟩
theorem rule_f75dcba1fc6f_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f75dcba1fc6f_9 s allSeen xs = positive check_f75dcba1fc6f_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f75dcba1fc6f_9 x) ∧
    (review check_f75dcba1fc6f_9 s allSeen xs = negative check_f75dcba1fc6f_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f75dcba1fc6f_9 xs = .no) :=
  ⟨positive_iff check_f75dcba1fc6f_9 s allSeen xs, negative_iff check_f75dcba1fc6f_9 s allSeen xs⟩
example : tests check_f75dcba1fc6f_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关单位应当整合公共服务资源，建立和完善文明行为实践组织体系，在市、县（市、区）、乡镇（街道）、村（社区）建立文明实践活动平台。
义务履行逐份记录核对
-/
def check_d2315485ce1c_24 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关单位", .duty, "整合公共服务资源，建立和完善文明行为实践组织体系，在市、县（市、区）、乡镇（街道）、村（社区）建立文明实践活动平台"⟩
theorem rule_d2315485ce1c_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_d2315485ce1c_24 s allSeen xs = positive check_d2315485ce1c_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d2315485ce1c_24 x) ∧
    (review check_d2315485ce1c_24 s allSeen xs = negative check_d2315485ce1c_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d2315485ce1c_24 xs = .no) :=
  ⟨positive_iff check_d2315485ce1c_24 s allSeen xs, negative_iff check_d2315485ce1c_24 s allSeen xs⟩
example : tests check_d2315485ce1c_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第二十八条（节选）　国家机关、社会团体应当结合自身特点制定单位内部文明行为促进措施，开展相关文明礼仪培训。
义务履行逐份记录核对
-/
def check_d2315485ce1c_28 : Rule :=
  ⟨"国家机关、社会团体", .duty, "结合自身特点制定单位内部文明行为促进措施，开展相关文明礼仪培训"⟩
theorem rule_d2315485ce1c_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_d2315485ce1c_28 s allSeen xs = positive check_d2315485ce1c_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d2315485ce1c_28 x) ∧
    (review check_d2315485ce1c_28 s allSeen xs = negative check_d2315485ce1c_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d2315485ce1c_28 xs = .no) :=
  ⟨positive_iff check_d2315485ce1c_28 s allSeen xs, negative_iff check_d2315485ce1c_28 s allSeen xs⟩
example : tests check_d2315485ce1c_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十六条（节选）　市人民政府以及北湖区人民政府、苏仙区人民政府应当在苏仙岭―万华岩风景名胜区范围外合理安排苏仙岭―万华岩风景名胜区范围内居（村）民所需的公益性公墓。
义务履行逐份记录核对
-/
def check_2e11101802d3_26 : Rule :=
  ⟨"市人民政府以及北湖区人民政府、苏仙区人民政府", .duty, "在苏仙岭―万华岩风景名胜区范围外合理安排苏仙岭―万华岩风景名胜区范围内居（村）民所需的公益性公墓"⟩
theorem rule_2e11101802d3_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_2e11101802d3_26 s allSeen xs = positive check_2e11101802d3_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2e11101802d3_26 x) ∧
    (review check_2e11101802d3_26 s allSeen xs = negative check_2e11101802d3_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2e11101802d3_26 xs = .no) :=
  ⟨positive_iff check_2e11101802d3_26 s allSeen xs, negative_iff check_2e11101802d3_26 s allSeen xs⟩
example : tests check_2e11101802d3_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
