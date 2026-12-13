import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第四条（节选）　市、县（市）、区人民政府、监察委员会、人民法院、人民检察院和乡镇人民政府、街道办事处以及人民团体，应当参与、支持和配合人大代表联络站工作，通过人大代表联络站密切同人大代表、人民群众的联系。
义务履行逐份记录核对
-/
def check_b7bcab7ca50f_4 : Rule :=
  ⟨"市、县（市）、区人民政府、监察委员会、人民法院、人民检察院和乡镇人民政府、街道办事处以及人民团体", .duty, "参与、支持和配合人大代表联络站工作，通过人大代表联络站密切同人大代表、人民群众的联系"⟩
theorem rule_b7bcab7ca50f_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7bcab7ca50f_4 s allSeen xs = positive check_b7bcab7ca50f_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7bcab7ca50f_4 x) ∧
    (review check_b7bcab7ca50f_4 s allSeen xs = negative check_b7bcab7ca50f_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7bcab7ca50f_4 xs = .no) :=
  ⟨positive_iff check_b7bcab7ca50f_4 s allSeen xs, negative_iff check_b7bcab7ca50f_4 s allSeen xs⟩
example : tests check_b7bcab7ca50f_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十六条（节选）　市、县（市）、区人大常委会应当依托人大代表联络站，落实人大常委会组成人员联系本级人大代表的工作制度，加强同人大代表的联系。
义务履行逐份记录核对
-/
def check_b7bcab7ca50f_16 : Rule :=
  ⟨"市、县（市）、区人大常委会", .duty, "依托人大代表联络站，落实人大常委会组成人员联系本级人大代表的工作制度，加强同人大代表的联系"⟩
theorem rule_b7bcab7ca50f_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7bcab7ca50f_16 s allSeen xs = positive check_b7bcab7ca50f_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7bcab7ca50f_16 x) ∧
    (review check_b7bcab7ca50f_16 s allSeen xs = negative check_b7bcab7ca50f_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7bcab7ca50f_16 xs = .no) :=
  ⟨positive_iff check_b7bcab7ca50f_16 s allSeen xs, negative_iff check_b7bcab7ca50f_16 s allSeen xs⟩
example : tests check_b7bcab7ca50f_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
