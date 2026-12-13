import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十四条（节选）　发展和改革、财政、城乡规划、住房和城乡建设、国土资源等行政主管部门应当为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续。
义务履行逐份记录核对
-/
def check_bc5d833a08e2_24 : Rule :=
  ⟨"发展和改革、财政、城乡规划、住房和城乡建设、国土资源等行政主管部门", .duty, "为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续"⟩
theorem rule_bc5d833a08e2_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc5d833a08e2_24 s allSeen xs = positive check_bc5d833a08e2_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc5d833a08e2_24 x) ∧
    (review check_bc5d833a08e2_24 s allSeen xs = negative check_bc5d833a08e2_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc5d833a08e2_24 xs = .no) :=
  ⟨positive_iff check_bc5d833a08e2_24 s allSeen xs, negative_iff check_bc5d833a08e2_24 s allSeen xs⟩
example : tests check_bc5d833a08e2_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十五条（节选）　市、县（市）、区文化和旅游部门应当会同发展改革、自然资源和规划、水行政等部门，编制大运河永济渠、黄河等具有重要历史文化价值的古河堤以及桥、闸等水工建筑物、构筑物和遗址的水文化遗产专项保护规划，报本级人民政府批准。
义务履行逐份记录核对
-/
def check_1804721f0bae_15 : Rule :=
  ⟨"市、县（市）、区文化和旅游部门", .duty, "会同发展改革、自然资源和规划、水行政等部门，编制大运河永济渠、黄河等具有重要历史文化价值的古河堤以及桥、闸等水工建筑物、构筑物和遗址的水文化遗产专项保护规划，报本级人民政府批准"⟩
theorem rule_1804721f0bae_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_1804721f0bae_15 s allSeen xs = positive check_1804721f0bae_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1804721f0bae_15 x) ∧
    (review check_1804721f0bae_15 s allSeen xs = negative check_1804721f0bae_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1804721f0bae_15 xs = .no) :=
  ⟨positive_iff check_1804721f0bae_15 s allSeen xs, negative_iff check_1804721f0bae_15 s allSeen xs⟩
example : tests check_1804721f0bae_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
