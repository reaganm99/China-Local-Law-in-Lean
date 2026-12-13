import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十九条（节选）　学校应根据绿化的有关标准搞好校园的美化和绿化。
义务履行逐份记录核对
-/
def check_ee55bc2ed5d7_19 : Rule :=
  ⟨"学校", .duty, "根据绿化的有关标准搞好校园的美化和绿化"⟩
theorem rule_ee55bc2ed5d7_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee55bc2ed5d7_19 s allSeen xs = positive check_ee55bc2ed5d7_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee55bc2ed5d7_19 x) ∧
    (review check_ee55bc2ed5d7_19 s allSeen xs = negative check_ee55bc2ed5d7_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee55bc2ed5d7_19 xs = .no) :=
  ⟨positive_iff check_ee55bc2ed5d7_19 s allSeen xs, negative_iff check_ee55bc2ed5d7_19 s allSeen xs⟩
example : tests check_ee55bc2ed5d7_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第十九条（节选）　重点工业用能单位应当建立能源管理体系，设立能源管理机构；
义务履行逐份记录核对
-/
def check_0939d49d0a2d_19 : Rule :=
  ⟨"重点工业用能单位", .duty, "建立能源管理体系，设立能源管理机构"⟩
theorem rule_0939d49d0a2d_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_0939d49d0a2d_19 s allSeen xs = positive check_0939d49d0a2d_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0939d49d0a2d_19 x) ∧
    (review check_0939d49d0a2d_19 s allSeen xs = negative check_0939d49d0a2d_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0939d49d0a2d_19 xs = .no) :=
  ⟨positive_iff check_0939d49d0a2d_19 s allSeen xs, negative_iff check_0939d49d0a2d_19 s allSeen xs⟩
example : tests check_0939d49d0a2d_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第六条（节选）　市、县（市）区人民政府应当将文明行为促进工作作为推进文化建设、社会建设的重要内容，纳入本级国民经济和社会发展规划；
义务履行逐份记录核对
-/
def check_043e2d3e4340_6 : Rule :=
  ⟨"市、县（市）区人民政府", .duty, "将文明行为促进工作作为推进文化建设、社会建设的重要内容，纳入本级国民经济和社会发展规划"⟩
theorem rule_043e2d3e4340_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_043e2d3e4340_6 s allSeen xs = positive check_043e2d3e4340_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_043e2d3e4340_6 x) ∧
    (review check_043e2d3e4340_6 s allSeen xs = negative check_043e2d3e4340_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_043e2d3e4340_6 xs = .no) :=
  ⟨positive_iff check_043e2d3e4340_6 s allSeen xs, negative_iff check_043e2d3e4340_6 s allSeen xs⟩
example : tests check_043e2d3e4340_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十七条（节选）　城市绿化主管部门应按城市绿化需求建立苗圃、花圃和草圃，引进和培育优良品种。
义务履行逐份记录核对
-/
def check_97a3e3e7b107_17 : Rule :=
  ⟨"城市绿化主管部门", .duty, "按城市绿化需求建立苗圃、花圃和草圃，引进和培育优良品种"⟩
theorem rule_97a3e3e7b107_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a3e3e7b107_17 s allSeen xs = positive check_97a3e3e7b107_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a3e3e7b107_17 x) ∧
    (review check_97a3e3e7b107_17 s allSeen xs = negative check_97a3e3e7b107_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a3e3e7b107_17 xs = .no) :=
  ⟨positive_iff check_97a3e3e7b107_17 s allSeen xs, negative_iff check_97a3e3e7b107_17 s allSeen xs⟩
example : tests check_97a3e3e7b107_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
