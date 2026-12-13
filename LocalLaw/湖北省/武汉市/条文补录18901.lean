import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第五条（节选）　工会审计依法接受国家审计机关的业务指导和监督。
专门事项的工作原则与地方行动
-/
def check_c6bac84f89d1_5 : Rule :=
  ⟨"工会审计依法", ["接受"], "国家审计机关的业务指导和监督"⟩
theorem rule_c6bac84f89d1_5 (e : Evidence) (f : String → Fact) :
    ((review check_c6bac84f89d1_5 e).1 = .recorded ↔
      check_c6bac84f89d1_5.verbs ≠ [] ∧ e.scope check_c6bac84f89d1_5.context = .yes ∧
      e.sameSubject check_c6bac84f89d1_5.subject = .yes ∧
      ∀ v ∈ check_c6bac84f89d1_5.verbs, e.measure v check_c6bac84f89d1_5.subject = .yes) ∧
    review check_c6bac84f89d1_5 {e with outcome := f} = ((review check_c6bac84f89d1_5 e).1, f check_c6bac84f89d1_5.subject) :=
  ⟨recorded_iff check_c6bac84f89d1_5 e, outcome_independent check_c6bac84f89d1_5 e f⟩
example : tests check_c6bac84f89d1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十一条（节选）　工会协助企业、事业单位、机关和其他单位，组织职工参加疗养、休养活动，办好职工集体福利事业。
专门事项的工作原则与地方行动
-/
def check_045fd4103b9f_31 : Rule :=
  ⟨"工会", ["协助"], "企业、事业单位、机关和其他单位，组织职工参加疗养、休养活动，办好职工集体福利事业"⟩
theorem rule_045fd4103b9f_31 (e : Evidence) (f : String → Fact) :
    ((review check_045fd4103b9f_31 e).1 = .recorded ↔
      check_045fd4103b9f_31.verbs ≠ [] ∧ e.scope check_045fd4103b9f_31.context = .yes ∧
      e.sameSubject check_045fd4103b9f_31.subject = .yes ∧
      ∀ v ∈ check_045fd4103b9f_31.verbs, e.measure v check_045fd4103b9f_31.subject = .yes) ∧
    review check_045fd4103b9f_31 {e with outcome := f} = ((review check_045fd4103b9f_31 e).1, f check_045fd4103b9f_31.subject) :=
  ⟨recorded_iff check_045fd4103b9f_31 e, outcome_independent check_045fd4103b9f_31 e f⟩
example : tests check_045fd4103b9f_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
