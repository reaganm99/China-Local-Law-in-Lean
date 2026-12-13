import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十一条（节选）　受托单位不得转委托或者变相转委托住宅电梯安装、改造、修理业务。
禁止行为逐份记录核对
-/
def check_4863eca0bb04_11 : Rule :=
  ⟨"受托单位", .ban, "转委托或者变相转委托住宅电梯安装、改造、修理业务"⟩
theorem rule_4863eca0bb04_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_4863eca0bb04_11 s allSeen xs = positive check_4863eca0bb04_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4863eca0bb04_11 x) ∧
    (review check_4863eca0bb04_11 s allSeen xs = negative check_4863eca0bb04_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4863eca0bb04_11 xs = .no) :=
  ⟨positive_iff check_4863eca0bb04_11 s allSeen xs, negative_iff check_4863eca0bb04_11 s allSeen xs⟩
example : tests check_4863eca0bb04_11 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十八条（节选）　相关代管或者监管部门应当区分情况在三个工作日内作出是否批准的书面决定。
义务履行逐份记录核对
-/
def check_4863eca0bb04_18 : Rule :=
  ⟨"相关代管或者监管部门", .duty, "区分情况在三个工作日内作出是否批准的书面决定"⟩
theorem rule_4863eca0bb04_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_4863eca0bb04_18 s allSeen xs = positive check_4863eca0bb04_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4863eca0bb04_18 x) ∧
    (review check_4863eca0bb04_18 s allSeen xs = negative check_4863eca0bb04_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4863eca0bb04_18 xs = .no) :=
  ⟨positive_iff check_4863eca0bb04_18 s allSeen xs, negative_iff check_4863eca0bb04_18 s allSeen xs⟩
example : tests check_4863eca0bb04_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第九条（节选）　文化和旅游主管部门应当指导和帮助公民、法人或者其他组织按照规定申报本级非物质文化遗产代表性项目，支持和推荐本级非物质文化遗产代表性项目申报上一级非物质文化遗产代表性项目。
义务履行逐份记录核对
-/
def check_474061609a1e_9 : Rule :=
  ⟨"文化和旅游主管部门", .duty, "指导和帮助公民、法人或者其他组织按照规定申报本级非物质文化遗产代表性项目，支持和推荐本级非物质文化遗产代表性项目申报上一级非物质文化遗产代表性项目"⟩
theorem rule_474061609a1e_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_474061609a1e_9 s allSeen xs = positive check_474061609a1e_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_474061609a1e_9 x) ∧
    (review check_474061609a1e_9 s allSeen xs = negative check_474061609a1e_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_474061609a1e_9 xs = .no) :=
  ⟨positive_iff check_474061609a1e_9 s allSeen xs, negative_iff check_474061609a1e_9 s allSeen xs⟩
example : tests check_474061609a1e_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
