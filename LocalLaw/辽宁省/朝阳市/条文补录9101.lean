import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十九条（节选）　法制委员会、有关专门委员会和常务委员会工作机构、办事机构，可以根据法规草案的内容，向相关领域的市人民代表大会代表、县（市）区人大常务委员会、立法顾问单位、以及有关机关、组织和专家发函征求意见。
可选行为逐份记录核对
-/
def check_a4c7a87c16d3_49 : Rule :=
  ⟨"法制委员会、有关专门委员会和常务委员会工作机构、办事机构", .permission, "根据法规草案的内容，向相关领域的市人民代表大会代表、县（市）区人大常务委员会、立法顾问单位、以及有关机关、组织和专家发函征求意见"⟩
theorem rule_a4c7a87c16d3_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_a4c7a87c16d3_49 s allSeen xs = positive check_a4c7a87c16d3_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a4c7a87c16d3_49 x) ∧
    (review check_a4c7a87c16d3_49 s allSeen xs = negative check_a4c7a87c16d3_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a4c7a87c16d3_49 xs = .no) :=
  ⟨positive_iff check_a4c7a87c16d3_49 s allSeen xs, negative_iff check_a4c7a87c16d3_49 s allSeen xs⟩
example : tests check_a4c7a87c16d3_49 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十六条（节选）　公民应当文明旅游，尊重当地风俗习惯、文化传统和宗教信仰；
义务履行逐份记录核对
-/
def check_7584c1216666_16 : Rule :=
  ⟨"公民", .duty, "文明旅游，尊重当地风俗习惯、文化传统和宗教信仰"⟩
theorem rule_7584c1216666_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_7584c1216666_16 s allSeen xs = positive check_7584c1216666_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7584c1216666_16 x) ∧
    (review check_7584c1216666_16 s allSeen xs = negative check_7584c1216666_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7584c1216666_16 xs = .no) :=
  ⟨positive_iff check_7584c1216666_16 s allSeen xs, negative_iff check_7584c1216666_16 s allSeen xs⟩
example : tests check_7584c1216666_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
