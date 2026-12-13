import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三条（节选）　常务委员会审议议案、决定问题，要实行民主集中制的原则；
专门事项的工作原则与地方行动
-/
def check_225dcff0277c_3 : Rule :=
  ⟨"常务委员会", ["审议"], "议案、决定问题，要实行民主集中制的原则"⟩
theorem rule_225dcff0277c_3 (e : Evidence) (f : String → Fact) :
    ((review check_225dcff0277c_3 e).1 = .recorded ↔
      check_225dcff0277c_3.verbs ≠ [] ∧ e.scope check_225dcff0277c_3.context = .yes ∧
      e.sameSubject check_225dcff0277c_3.subject = .yes ∧
      ∀ v ∈ check_225dcff0277c_3.verbs, e.measure v check_225dcff0277c_3.subject = .yes) ∧
    review check_225dcff0277c_3 {e with outcome := f} = ((review check_225dcff0277c_3 e).1, f check_225dcff0277c_3.subject) :=
  ⟨recorded_iff check_225dcff0277c_3 e, outcome_independent check_225dcff0277c_3 e f⟩
example : tests check_225dcff0277c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十二条（节选）　工会协助用人单位办好职工集体福利事业，做好工资、劳动安全卫生和社会保险工作。
专门事项的工作原则与地方行动
-/
def check_267bdf562330_22 : Rule :=
  ⟨"工会", ["协助"], "用人单位办好职工集体福利事业，做好工资、劳动安全卫生和社会保险工作"⟩
theorem rule_267bdf562330_22 (e : Evidence) (f : String → Fact) :
    ((review check_267bdf562330_22 e).1 = .recorded ↔
      check_267bdf562330_22.verbs ≠ [] ∧ e.scope check_267bdf562330_22.context = .yes ∧
      e.sameSubject check_267bdf562330_22.subject = .yes ∧
      ∀ v ∈ check_267bdf562330_22.verbs, e.measure v check_267bdf562330_22.subject = .yes) ∧
    review check_267bdf562330_22 {e with outcome := f} = ((review check_267bdf562330_22 e).1, f check_267bdf562330_22.subject) :=
  ⟨recorded_iff check_267bdf562330_22 e, outcome_independent check_267bdf562330_22 e f⟩
example : tests check_267bdf562330_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
