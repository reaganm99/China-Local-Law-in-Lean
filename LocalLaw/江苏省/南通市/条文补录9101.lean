import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第九条（节选）　业主应当依照法律、法规和管理规约行使权利、履行义务。
义务履行逐份记录核对
-/
def check_2af68e9d832a_9 : Rule :=
  ⟨"业主", .duty, "依照法律、法规和管理规约行使权利、履行义务"⟩
theorem rule_2af68e9d832a_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_2af68e9d832a_9 s allSeen xs = positive check_2af68e9d832a_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2af68e9d832a_9 x) ∧
    (review check_2af68e9d832a_9 s allSeen xs = negative check_2af68e9d832a_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2af68e9d832a_9 xs = .no) :=
  ⟨positive_iff check_2af68e9d832a_9 s allSeen xs, negative_iff check_2af68e9d832a_9 s allSeen xs⟩
example : tests check_2af68e9d832a_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十三条（节选）　市、县级人民政府及其旅游、农业农村等部门应当将促进全域旅游发展与乡村振兴有机结合，鼓励建设乡村旅游项目，发展观光农业、休闲农业、创意农业等乡村旅游业态。
义务履行逐份记录核对
-/
def check_b5ae21e98051_23 : Rule :=
  ⟨"市、县级人民政府及其旅游、农业农村等部门", .duty, "将促进全域旅游发展与乡村振兴有机结合，鼓励建设乡村旅游项目，发展观光农业、休闲农业、创意农业等乡村旅游业态"⟩
theorem rule_b5ae21e98051_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5ae21e98051_23 s allSeen xs = positive check_b5ae21e98051_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5ae21e98051_23 x) ∧
    (review check_b5ae21e98051_23 s allSeen xs = negative check_b5ae21e98051_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5ae21e98051_23 xs = .no) :=
  ⟨positive_iff check_b5ae21e98051_23 s allSeen xs, negative_iff check_b5ae21e98051_23 s allSeen xs⟩
example : tests check_b5ae21e98051_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十五条（节选）　专门委员会或者常务委员会工作机构、法制工作委员会应当提前参与有关方面的法规起草工作。
义务履行逐份记录核对
-/
def check_87603b381bc0_15 : Rule :=
  ⟨"专门委员会或者常务委员会工作机构、法制工作委员会", .duty, "提前参与有关方面的法规起草工作"⟩
theorem rule_87603b381bc0_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_87603b381bc0_15 s allSeen xs = positive check_87603b381bc0_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87603b381bc0_15 x) ∧
    (review check_87603b381bc0_15 s allSeen xs = negative check_87603b381bc0_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87603b381bc0_15 xs = .no) :=
  ⟨positive_iff check_87603b381bc0_15 s allSeen xs, negative_iff check_87603b381bc0_15 s allSeen xs⟩
example : tests check_87603b381bc0_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十一条（节选）　市、县（市、区）司法行政部门应当会同相关部门为科学技术人员、科研机构、高等学校、企业等创新主体的科技创新活动提供公共法律服务。
义务履行逐份记录核对
-/
def check_84f95c50e780_51 : Rule :=
  ⟨"市、县（市、区）司法行政部门", .duty, "会同相关部门为科学技术人员、科研机构、高等学校、企业等创新主体的科技创新活动提供公共法律服务"⟩
theorem rule_84f95c50e780_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_84f95c50e780_51 s allSeen xs = positive check_84f95c50e780_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84f95c50e780_51 x) ∧
    (review check_84f95c50e780_51 s allSeen xs = negative check_84f95c50e780_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84f95c50e780_51 xs = .no) :=
  ⟨positive_iff check_84f95c50e780_51 s allSeen xs, negative_iff check_84f95c50e780_51 s allSeen xs⟩
example : tests check_84f95c50e780_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
