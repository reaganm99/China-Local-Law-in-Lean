import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十七条（节选）　乡、民族乡、镇人民代表大会主席团的工作接受上级人大常委会的指导。
专门事项的工作原则与地方行动
-/
def check_2469a33f4d6e_37 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团的工作", ["接受"], "上级人大常委会的指导"⟩
theorem rule_2469a33f4d6e_37 (e : Evidence) (f : String → Fact) :
    ((review check_2469a33f4d6e_37 e).1 = .recorded ↔
      check_2469a33f4d6e_37.verbs ≠ [] ∧ e.scope check_2469a33f4d6e_37.context = .yes ∧
      e.sameSubject check_2469a33f4d6e_37.subject = .yes ∧
      ∀ v ∈ check_2469a33f4d6e_37.verbs, e.measure v check_2469a33f4d6e_37.subject = .yes) ∧
    review check_2469a33f4d6e_37 {e with outcome := f} = ((review check_2469a33f4d6e_37 e).1, f check_2469a33f4d6e_37.subject) :=
  ⟨recorded_iff check_2469a33f4d6e_37 e, outcome_independent check_2469a33f4d6e_37 e f⟩
example : tests check_2469a33f4d6e_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第五条（节选）　常委会会议审议议案、决定事项，实行民主集中制的原则，充分发扬民主，集体行使职权。
专门事项的工作原则与地方行动
-/
def check_e4757f3902c2_5 : Rule :=
  ⟨"常委会会议", ["审议"], "议案、决定事项，实行民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_e4757f3902c2_5 (e : Evidence) (f : String → Fact) :
    ((review check_e4757f3902c2_5 e).1 = .recorded ↔
      check_e4757f3902c2_5.verbs ≠ [] ∧ e.scope check_e4757f3902c2_5.context = .yes ∧
      e.sameSubject check_e4757f3902c2_5.subject = .yes ∧
      ∀ v ∈ check_e4757f3902c2_5.verbs, e.measure v check_e4757f3902c2_5.subject = .yes) ∧
    review check_e4757f3902c2_5 {e with outcome := f} = ((review check_e4757f3902c2_5 e).1, f check_e4757f3902c2_5.subject) :=
  ⟨recorded_iff check_e4757f3902c2_5 e, outcome_independent check_e4757f3902c2_5 e f⟩
example : tests check_e4757f3902c2_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第一条（节选）　维护人身财产安全及社会公共安全，根据有关法律、法规规定，结合本市实际，制定本条例。
专门事项的工作原则与地方行动
-/
def check_cd55c1200222_1 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["维护"], "人身财产安全及社会公共安全，根据有关法律、法规规定，结合本市实际，制定本条例"⟩
theorem rule_cd55c1200222_1 (e : Evidence) (f : String → Fact) :
    ((review check_cd55c1200222_1 e).1 = .recorded ↔
      check_cd55c1200222_1.verbs ≠ [] ∧ e.scope check_cd55c1200222_1.context = .yes ∧
      e.sameSubject check_cd55c1200222_1.subject = .yes ∧
      ∀ v ∈ check_cd55c1200222_1.verbs, e.measure v check_cd55c1200222_1.subject = .yes) ∧
    review check_cd55c1200222_1 {e with outcome := f} = ((review check_cd55c1200222_1 e).1, f check_cd55c1200222_1.subject) :=
  ⟨recorded_iff check_cd55c1200222_1 e, outcome_independent check_cd55c1200222_1 e f⟩
example : tests check_cd55c1200222_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十三条（节选）　区县（自治县）林业主管部门提供技术指导。
专门事项的工作原则与地方行动
-/
def check_57f5748c07d4_13 : Rule :=
  ⟨"区县（自治县）林业主管部门", ["提供"], "技术指导"⟩
theorem rule_57f5748c07d4_13 (e : Evidence) (f : String → Fact) :
    ((review check_57f5748c07d4_13 e).1 = .recorded ↔
      check_57f5748c07d4_13.verbs ≠ [] ∧ e.scope check_57f5748c07d4_13.context = .yes ∧
      e.sameSubject check_57f5748c07d4_13.subject = .yes ∧
      ∀ v ∈ check_57f5748c07d4_13.verbs, e.measure v check_57f5748c07d4_13.subject = .yes) ∧
    review check_57f5748c07d4_13 {e with outcome := f} = ((review check_57f5748c07d4_13 e).1, f check_57f5748c07d4_13.subject) :=
  ⟨recorded_iff check_57f5748c07d4_13 e, outcome_independent check_57f5748c07d4_13 e f⟩
example : tests check_57f5748c07d4_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
