import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第十二条（节选）　市人民代表大会法制委员会、常务委员会有关工作机构应当分别对立法建议项目进行审查，提出是否列入年度立法计划的意见。
义务履行逐份记录核对
-/
def check_3fd52927ae36_12 : Rule :=
  ⟨"市人民代表大会法制委员会、常务委员会有关工作机构", .duty, "分别对立法建议项目进行审查，提出是否列入年度立法计划的意见"⟩
theorem rule_3fd52927ae36_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_3fd52927ae36_12 s allSeen xs = positive check_3fd52927ae36_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3fd52927ae36_12 x) ∧
    (review check_3fd52927ae36_12 s allSeen xs = negative check_3fd52927ae36_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3fd52927ae36_12 xs = .no) :=
  ⟨positive_iff check_3fd52927ae36_12 s allSeen xs, negative_iff check_3fd52927ae36_12 s allSeen xs⟩
example : tests check_3fd52927ae36_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十五条（节选）　有关行政管理部门应当指导所在地街道办事处、镇人民政府开展排险工作。
义务履行逐份记录核对
-/
def check_46c3ea00d35f_25 : Rule :=
  ⟨"有关行政管理部门", .duty, "指导所在地街道办事处、镇人民政府开展排险工作"⟩
theorem rule_46c3ea00d35f_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_46c3ea00d35f_25 s allSeen xs = positive check_46c3ea00d35f_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_46c3ea00d35f_25 x) ∧
    (review check_46c3ea00d35f_25 s allSeen xs = negative check_46c3ea00d35f_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_46c3ea00d35f_25 xs = .no) :=
  ⟨positive_iff check_46c3ea00d35f_25 s allSeen xs, negative_iff check_46c3ea00d35f_25 s allSeen xs⟩
example : tests check_46c3ea00d35f_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
