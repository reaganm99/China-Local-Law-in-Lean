import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第十六条（节选）　鼓励科技人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_7ff552eea3f1_16 : Rule :=
  ⟨"", ["鼓励"], "科技人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_7ff552eea3f1_16 (e : Evidence) (f : String → Fact) :
    ((review check_7ff552eea3f1_16 e).1 = .recorded ↔
      check_7ff552eea3f1_16.verbs ≠ [] ∧ e.scope check_7ff552eea3f1_16.context = .yes ∧
      e.sameSubject check_7ff552eea3f1_16.subject = .yes ∧
      ∀ v ∈ check_7ff552eea3f1_16.verbs, e.measure v check_7ff552eea3f1_16.subject = .yes) ∧
    review check_7ff552eea3f1_16 {e with outcome := f} = ((review check_7ff552eea3f1_16 e).1, f check_7ff552eea3f1_16.subject) :=
  ⟨recorded_iff check_7ff552eea3f1_16 e, outcome_independent check_7ff552eea3f1_16 e f⟩
example : tests check_7ff552eea3f1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第十八条（节选）　提倡养犬人对犬只实施绝育措施。
工作措施与目标分列核对
-/
def check_ed088fda0b03_18 : Rule :=
  ⟨"", ["提倡"], "养犬人对犬只实施绝育措施"⟩
theorem rule_ed088fda0b03_18 (e : Evidence) (f : String → Fact) :
    ((review check_ed088fda0b03_18 e).1 = .recorded ↔
      check_ed088fda0b03_18.verbs ≠ [] ∧ e.scope check_ed088fda0b03_18.context = .yes ∧
      e.sameSubject check_ed088fda0b03_18.subject = .yes ∧
      ∀ v ∈ check_ed088fda0b03_18.verbs, e.measure v check_ed088fda0b03_18.subject = .yes) ∧
    review check_ed088fda0b03_18 {e with outcome := f} = ((review check_ed088fda0b03_18 e).1, f check_ed088fda0b03_18.subject) :=
  ⟨recorded_iff check_ed088fda0b03_18 e, outcome_independent check_ed088fda0b03_18 e f⟩
example : tests check_ed088fda0b03_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
