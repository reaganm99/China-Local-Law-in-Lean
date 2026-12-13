import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二条（节选）　乡、镇人民代表大会实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_5b8472ceeae1_2 : Rule :=
  ⟨"乡、镇人民代表大会", ["实行"], "民主集中制的原则"⟩
theorem rule_5b8472ceeae1_2 (e : Evidence) (f : String → Fact) :
    ((review check_5b8472ceeae1_2 e).1 = .recorded ↔
      check_5b8472ceeae1_2.verbs ≠ [] ∧ e.scope check_5b8472ceeae1_2.context = .yes ∧
      e.sameSubject check_5b8472ceeae1_2.subject = .yes ∧
      ∀ v ∈ check_5b8472ceeae1_2.verbs, e.measure v check_5b8472ceeae1_2.subject = .yes) ∧
    review check_5b8472ceeae1_2 {e with outcome := f} = ((review check_5b8472ceeae1_2 e).1, f check_5b8472ceeae1_2.subject) :=
  ⟨recorded_iff check_5b8472ceeae1_2 e, outcome_independent check_5b8472ceeae1_2 e f⟩
example : tests check_5b8472ceeae1_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第二条（节选）　市人民代表大会常务委员会采取直接联系和通过代表选举单位间接联系两种形式联系市人民代表大会代表及我市选出的省人民代表大会代表。
工作措施与目标分列核对
-/
def check_342ec474b78a_2 : Rule :=
  ⟨"市人民代表大会常务委员会", ["采取"], "直接联系和通过代表选举单位间接联系两种形式联系市人民代表大会代表及我市选出的省人民代表大会代表"⟩
theorem rule_342ec474b78a_2 (e : Evidence) (f : String → Fact) :
    ((review check_342ec474b78a_2 e).1 = .recorded ↔
      check_342ec474b78a_2.verbs ≠ [] ∧ e.scope check_342ec474b78a_2.context = .yes ∧
      e.sameSubject check_342ec474b78a_2.subject = .yes ∧
      ∀ v ∈ check_342ec474b78a_2.verbs, e.measure v check_342ec474b78a_2.subject = .yes) ∧
    review check_342ec474b78a_2 {e with outcome := f} = ((review check_342ec474b78a_2 e).1, f check_342ec474b78a_2.subject) :=
  ⟨recorded_iff check_342ec474b78a_2 e, outcome_independent check_342ec474b78a_2 e f⟩
example : tests check_342ec474b78a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第四条（节选）　鼓励社会资本投资参与人防工程建设。
工作措施与目标分列核对
-/
def check_487e52c86d28_4 : Rule :=
  ⟨"", ["鼓励"], "社会资本投资参与人防工程建设"⟩
theorem rule_487e52c86d28_4 (e : Evidence) (f : String → Fact) :
    ((review check_487e52c86d28_4 e).1 = .recorded ↔
      check_487e52c86d28_4.verbs ≠ [] ∧ e.scope check_487e52c86d28_4.context = .yes ∧
      e.sameSubject check_487e52c86d28_4.subject = .yes ∧
      ∀ v ∈ check_487e52c86d28_4.verbs, e.measure v check_487e52c86d28_4.subject = .yes) ∧
    review check_487e52c86d28_4 {e with outcome := f} = ((review check_487e52c86d28_4 e).1, f check_487e52c86d28_4.subject) :=
  ⟨recorded_iff check_487e52c86d28_4 e, outcome_independent check_487e52c86d28_4 e f⟩
example : tests check_487e52c86d28_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第七条（节选）　企业推行工资集体协商，建立协调稳定的工资关系。
工作措施与目标分列核对
-/
def check_2c095083ca06_7 : Rule :=
  ⟨"企业", ["推行"], "工资集体协商，建立协调稳定的工资关系"⟩
theorem rule_2c095083ca06_7 (e : Evidence) (f : String → Fact) :
    ((review check_2c095083ca06_7 e).1 = .recorded ↔
      check_2c095083ca06_7.verbs ≠ [] ∧ e.scope check_2c095083ca06_7.context = .yes ∧
      e.sameSubject check_2c095083ca06_7.subject = .yes ∧
      ∀ v ∈ check_2c095083ca06_7.verbs, e.measure v check_2c095083ca06_7.subject = .yes) ∧
    review check_2c095083ca06_7 {e with outcome := f} = ((review check_2c095083ca06_7 e).1, f check_2c095083ca06_7.subject) :=
  ⟨recorded_iff check_2c095083ca06_7 e, outcome_independent check_2c095083ca06_7 e f⟩
example : tests check_2c095083ca06_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
