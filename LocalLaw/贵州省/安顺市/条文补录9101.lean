import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第三十条（节选）　县级以上人民政府住房城乡建设主管部门或者有关主管部门，应当加强污水资源化利用，加快实施现有污水处理设施提标升级扩能改造，提高污水再生利用率。
义务履行逐份记录核对
-/
def check_6a007f76af87_30 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门或者有关主管部门", .duty, "加强污水资源化利用，加快实施现有污水处理设施提标升级扩能改造，提高污水再生利用率"⟩
theorem rule_6a007f76af87_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a007f76af87_30 s allSeen xs = positive check_6a007f76af87_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a007f76af87_30 x) ∧
    (review check_6a007f76af87_30 s allSeen xs = negative check_6a007f76af87_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a007f76af87_30 xs = .no) :=
  ⟨positive_iff check_6a007f76af87_30 s allSeen xs, negative_iff check_6a007f76af87_30 s allSeen xs⟩
example : tests check_6a007f76af87_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第六条（节选）　国家机关、国有企业事业单位应当在文明行为促进工作中发挥带头作用。
义务履行逐份记录核对
-/
def check_edc6d03ca419_6 : Rule :=
  ⟨"国家机关、国有企业事业单位", .duty, "在文明行为促进工作中发挥带头作用"⟩
theorem rule_edc6d03ca419_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_edc6d03ca419_6 s allSeen xs = positive check_edc6d03ca419_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_edc6d03ca419_6 x) ∧
    (review check_edc6d03ca419_6 s allSeen xs = negative check_edc6d03ca419_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_edc6d03ca419_6 xs = .no) :=
  ⟨positive_iff check_edc6d03ca419_6 s allSeen xs, negative_iff check_edc6d03ca419_6 s allSeen xs⟩
example : tests check_edc6d03ca419_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
