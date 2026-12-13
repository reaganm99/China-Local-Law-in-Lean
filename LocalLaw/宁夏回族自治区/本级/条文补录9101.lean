import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十六条（节选）　县级以上人民政府社会救助管理部门和乡镇人民政府、街道办事处应当强化互联网等信息技术在社会救助工作中的应用，为需要社会救助的家庭或者人员提供在线申请、查询办理、投诉举报等服务。
义务履行逐份记录核对
-/
def check_719fa6e5c2d3_66 : Rule :=
  ⟨"县级以上人民政府社会救助管理部门和乡镇人民政府、街道办事处", .duty, "强化互联网等信息技术在社会救助工作中的应用，为需要社会救助的家庭或者人员提供在线申请、查询办理、投诉举报等服务"⟩
theorem rule_719fa6e5c2d3_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_719fa6e5c2d3_66 s allSeen xs = positive check_719fa6e5c2d3_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_719fa6e5c2d3_66 x) ∧
    (review check_719fa6e5c2d3_66 s allSeen xs = negative check_719fa6e5c2d3_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_719fa6e5c2d3_66 xs = .no) :=
  ⟨positive_iff check_719fa6e5c2d3_66 s allSeen xs, negative_iff check_719fa6e5c2d3_66 s allSeen xs⟩
example : tests check_719fa6e5c2d3_66 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
