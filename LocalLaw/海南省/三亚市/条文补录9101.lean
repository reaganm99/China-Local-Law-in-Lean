import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十条（节选）　城市建成区现有居民住宅楼内已有的产生油烟、异味、废气的餐饮服务项目经营者应当在住房和城乡建设主管部门规定的期限内退出。
义务履行逐份记录核对
-/
def check_314e030b4cd6_10 : Rule :=
  ⟨"城市建成区现有居民住宅楼内已有的产生油烟、异味、废气的餐饮服务项目经营者", .duty, "在住房和城乡建设主管部门规定的期限内退出"⟩
theorem rule_314e030b4cd6_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_314e030b4cd6_10 s allSeen xs = positive check_314e030b4cd6_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_314e030b4cd6_10 x) ∧
    (review check_314e030b4cd6_10 s allSeen xs = negative check_314e030b4cd6_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_314e030b4cd6_10 xs = .no) :=
  ⟨positive_iff check_314e030b4cd6_10 s allSeen xs, negative_iff check_314e030b4cd6_10 s allSeen xs⟩
example : tests check_314e030b4cd6_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
