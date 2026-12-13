import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十九条（节选）　支持各类教育机构和其他社会主体通过多种形式举办或者参与老年教育，为养老服务组织提供教学资源等支持，推动养教结合。
工作措施与目标分列核对
-/
def check_2a31c16b0e0b_49 : Rule :=
  ⟨"", ["支持"], "各类教育机构和其他社会主体通过多种形式举办或者参与老年教育，为养老服务组织提供教学资源等支持，推动养教结合"⟩
theorem rule_2a31c16b0e0b_49 (e : Evidence) (f : String → Fact) :
    ((review check_2a31c16b0e0b_49 e).1 = .recorded ↔
      check_2a31c16b0e0b_49.verbs ≠ [] ∧ e.scope check_2a31c16b0e0b_49.context = .yes ∧
      e.sameSubject check_2a31c16b0e0b_49.subject = .yes ∧
      ∀ v ∈ check_2a31c16b0e0b_49.verbs, e.measure v check_2a31c16b0e0b_49.subject = .yes) ∧
    review check_2a31c16b0e0b_49 {e with outcome := f} = ((review check_2a31c16b0e0b_49 e).1, f check_2a31c16b0e0b_49.subject) :=
  ⟨recorded_iff check_2a31c16b0e0b_49 e, outcome_independent check_2a31c16b0e0b_49 e f⟩
example : tests check_2a31c16b0e0b_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十四条（节选）　倡导和鼓励公民婚事新办，鼓励集体婚礼、公益婚礼等婚礼形式，提倡零彩礼和不要车、不要房、自己家业自己创的新型婚恋观。
两项措施逐项核对
-/
def check_44829883b391_14 : Rule :=
  ⟨"", ["倡导", "鼓励"], "公民婚事新办，鼓励集体婚礼、公益婚礼等婚礼形式，提倡零彩礼和不要车、不要房、自己家业自己创的新型婚恋观"⟩
theorem rule_44829883b391_14 (e : Evidence) (f : String → Fact) :
    ((review check_44829883b391_14 e).1 = .recorded ↔
      check_44829883b391_14.verbs ≠ [] ∧ e.scope check_44829883b391_14.context = .yes ∧
      e.sameSubject check_44829883b391_14.subject = .yes ∧
      ∀ v ∈ check_44829883b391_14.verbs, e.measure v check_44829883b391_14.subject = .yes) ∧
    review check_44829883b391_14 {e with outcome := f} = ((review check_44829883b391_14 e).1, f check_44829883b391_14.subject) :=
  ⟨recorded_iff check_44829883b391_14 e, outcome_independent check_44829883b391_14 e f⟩
example : tests check_44829883b391_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十五条（节选）　倡导和鼓励公民丧事简办，鼓励兴建公益性公墓、公益性骨灰堂，提倡献花、植树、卡片寄语、家庭追思等文明祭祀方式。
两项措施逐项核对
-/
def check_44829883b391_15 : Rule :=
  ⟨"", ["倡导", "鼓励"], "公民丧事简办，鼓励兴建公益性公墓、公益性骨灰堂，提倡献花、植树、卡片寄语、家庭追思等文明祭祀方式"⟩
theorem rule_44829883b391_15 (e : Evidence) (f : String → Fact) :
    ((review check_44829883b391_15 e).1 = .recorded ↔
      check_44829883b391_15.verbs ≠ [] ∧ e.scope check_44829883b391_15.context = .yes ∧
      e.sameSubject check_44829883b391_15.subject = .yes ∧
      ∀ v ∈ check_44829883b391_15.verbs, e.measure v check_44829883b391_15.subject = .yes) ∧
    review check_44829883b391_15 {e with outcome := f} = ((review check_44829883b391_15 e).1, f check_44829883b391_15.subject) :=
  ⟨recorded_iff check_44829883b391_15 e, outcome_independent check_44829883b391_15 e f⟩
example : tests check_44829883b391_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
