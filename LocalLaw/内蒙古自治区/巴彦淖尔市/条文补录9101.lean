import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十六条（节选）　市、旗县区人民政府应当大力推动绿色金融支持节水产业高质量发展。
义务履行逐份记录核对
-/
def check_9230279037de_16 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "大力推动绿色金融支持节水产业高质量发展"⟩
theorem rule_9230279037de_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_9230279037de_16 s allSeen xs = positive check_9230279037de_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9230279037de_16 x) ∧
    (review check_9230279037de_16 s allSeen xs = negative check_9230279037de_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9230279037de_16 xs = .no) :=
  ⟨positive_iff check_9230279037de_16 s allSeen xs, negative_iff check_9230279037de_16 s allSeen xs⟩
example : tests check_9230279037de_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第七条（节选）　市、旗县区人民政府应当通过多种途径积极开展市民文明教育宣传活动，提高市民文明程度，鼓励、引导公众有序参与城市综合治理。
义务履行逐份记录核对
-/
def check_08783636acd4_7 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "通过多种途径积极开展市民文明教育宣传活动，提高市民文明程度，鼓励、引导公众有序参与城市综合治理"⟩
theorem rule_08783636acd4_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_08783636acd4_7 s allSeen xs = positive check_08783636acd4_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08783636acd4_7 x) ∧
    (review check_08783636acd4_7 s allSeen xs = negative check_08783636acd4_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08783636acd4_7 xs = .no) :=
  ⟨positive_iff check_08783636acd4_7 s allSeen xs, negative_iff check_08783636acd4_7 s allSeen xs⟩
example : tests check_08783636acd4_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第二十二条（节选）　接到报告的部门或者单位应当督促负责运行维护的单位和个人及时处理。
义务履行逐份记录核对
-/
def check_846b11b91c01_22 : Rule :=
  ⟨"接到报告的部门或者单位", .duty, "督促负责运行维护的单位和个人及时处理"⟩
theorem rule_846b11b91c01_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_846b11b91c01_22 s allSeen xs = positive check_846b11b91c01_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_846b11b91c01_22 x) ∧
    (review check_846b11b91c01_22 s allSeen xs = negative check_846b11b91c01_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_846b11b91c01_22 xs = .no) :=
  ⟨positive_iff check_846b11b91c01_22 s allSeen xs, negative_iff check_846b11b91c01_22 s allSeen xs⟩
example : tests check_846b11b91c01_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
