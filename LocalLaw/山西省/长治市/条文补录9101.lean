import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十五条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_ff67299ea24b_15 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施"⟩
theorem rule_ff67299ea24b_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_ff67299ea24b_15 s allSeen xs = positive check_ff67299ea24b_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ff67299ea24b_15 x) ∧
    (review check_ff67299ea24b_15 s allSeen xs = negative check_ff67299ea24b_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ff67299ea24b_15 xs = .no) :=
  ⟨positive_iff check_ff67299ea24b_15 s allSeen xs, negative_iff check_ff67299ea24b_15 s allSeen xs⟩
example : tests check_ff67299ea24b_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十七条（节选）　生态环境主管部门应当制定并实施辛安泉饮用水水源地保护区水环境保护规划；
义务履行逐份记录核对
-/
def check_2d76088cec0c_27 : Rule :=
  ⟨"生态环境主管部门", .duty, "制定并实施辛安泉饮用水水源地保护区水环境保护规划"⟩
theorem rule_2d76088cec0c_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d76088cec0c_27 s allSeen xs = positive check_2d76088cec0c_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d76088cec0c_27 x) ∧
    (review check_2d76088cec0c_27 s allSeen xs = negative check_2d76088cec0c_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d76088cec0c_27 xs = .no) :=
  ⟨positive_iff check_2d76088cec0c_27 s allSeen xs, negative_iff check_2d76088cec0c_27 s allSeen xs⟩
example : tests check_2d76088cec0c_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十八条（节选）　水行政主管部门应当制定并实施辛安泉饮用水水源地和辛安泉域水资源保护规划；
义务履行逐份记录核对
-/
def check_2d76088cec0c_28 : Rule :=
  ⟨"水行政主管部门", .duty, "制定并实施辛安泉饮用水水源地和辛安泉域水资源保护规划"⟩
theorem rule_2d76088cec0c_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d76088cec0c_28 s allSeen xs = positive check_2d76088cec0c_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d76088cec0c_28 x) ∧
    (review check_2d76088cec0c_28 s allSeen xs = negative check_2d76088cec0c_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d76088cec0c_28 xs = .no) :=
  ⟨positive_iff check_2d76088cec0c_28 s allSeen xs, negative_iff check_2d76088cec0c_28 s allSeen xs⟩
example : tests check_2d76088cec0c_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
