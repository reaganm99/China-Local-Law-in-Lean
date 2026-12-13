import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第二十四条（节选）　县级人民政府鼓励研究开发与金田起义遗址相关的历史著述、小说、戏曲、电影电视、动漫游戏、休闲娱乐、体育竞技等文化创意产品，促进经济发展，丰富社会文化生活。
工作措施与目标分列核对
-/
def check_39860db91a69_24 : Rule :=
  ⟨"县级人民政府", ["鼓励"], "研究开发与金田起义遗址相关的历史著述、小说、戏曲、电影电视、动漫游戏、休闲娱乐、体育竞技等文化创意产品，促进经济发展，丰富社会文化生活"⟩
theorem rule_39860db91a69_24 (e : Evidence) (f : String → Fact) :
    ((review check_39860db91a69_24 e).1 = .recorded ↔
      check_39860db91a69_24.verbs ≠ [] ∧ e.scope check_39860db91a69_24.context = .yes ∧
      e.sameSubject check_39860db91a69_24.subject = .yes ∧
      ∀ v ∈ check_39860db91a69_24.verbs, e.measure v check_39860db91a69_24.subject = .yes) ∧
    review check_39860db91a69_24 {e with outcome := f} = ((review check_39860db91a69_24 e).1, f check_39860db91a69_24.subject) :=
  ⟨recorded_iff check_39860db91a69_24 e, outcome_independent check_39860db91a69_24 e f⟩
example : tests check_39860db91a69_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十六条（节选）　鼓励发布与古郡新城景观相融合、与贵港历史文化相承接、与公众普遍接受和欣赏习惯相契合的公益广告，传播社会主义核心价值观，倡导文明风尚。
工作措施与目标分列核对
-/
def check_25818a237a10_16 : Rule :=
  ⟨"", ["鼓励"], "发布与古郡新城景观相融合、与贵港历史文化相承接、与公众普遍接受和欣赏习惯相契合的公益广告，传播社会主义核心价值观，倡导文明风尚"⟩
theorem rule_25818a237a10_16 (e : Evidence) (f : String → Fact) :
    ((review check_25818a237a10_16 e).1 = .recorded ↔
      check_25818a237a10_16.verbs ≠ [] ∧ e.scope check_25818a237a10_16.context = .yes ∧
      e.sameSubject check_25818a237a10_16.subject = .yes ∧
      ∀ v ∈ check_25818a237a10_16.verbs, e.measure v check_25818a237a10_16.subject = .yes) ∧
    review check_25818a237a10_16 {e with outcome := f} = ((review check_25818a237a10_16 e).1, f check_25818a237a10_16.subject) :=
  ⟨recorded_iff check_25818a237a10_16 e, outcome_independent check_25818a237a10_16 e f⟩
example : tests check_25818a237a10_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第五条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_220289818c48_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_220289818c48_5 (e : Evidence) (f : String → Fact) :
    ((review check_220289818c48_5 e).1 = .recorded ↔
      check_220289818c48_5.verbs ≠ [] ∧ e.scope check_220289818c48_5.context = .yes ∧
      e.sameSubject check_220289818c48_5.subject = .yes ∧
      ∀ v ∈ check_220289818c48_5.verbs, e.measure v check_220289818c48_5.subject = .yes) ∧
    review check_220289818c48_5 {e with outcome := f} = ((review check_220289818c48_5 e).1, f check_220289818c48_5.subject) :=
  ⟨recorded_iff check_220289818c48_5 e, outcome_independent check_220289818c48_5 e f⟩
example : tests check_220289818c48_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十九条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_220289818c48_79 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_220289818c48_79 (e : Evidence) (f : String → Fact) :
    ((review check_220289818c48_79 e).1 = .recorded ↔
      check_220289818c48_79.verbs ≠ [] ∧ e.scope check_220289818c48_79.context = .yes ∧
      e.sameSubject check_220289818c48_79.subject = .yes ∧
      ∀ v ∈ check_220289818c48_79.verbs, e.measure v check_220289818c48_79.subject = .yes) ∧
    review check_220289818c48_79 {e with outcome := f} = ((review check_220289818c48_79 e).1, f check_220289818c48_79.subject) :=
  ⟨recorded_iff check_220289818c48_79 e, outcome_independent check_220289818c48_79 e f⟩
example : tests check_220289818c48_79 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
