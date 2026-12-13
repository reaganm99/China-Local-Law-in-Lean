import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第五条（节选）　本市建立市、县、乡、村四级林长、河湖长组织体系。
工作措施与目标分列核对
-/
def check_b1d9a93b99b6_5 : Rule :=
  ⟨"本市", ["建立"], "市、县、乡、村四级林长、河湖长组织体系"⟩
theorem rule_b1d9a93b99b6_5 (e : Evidence) (f : String → Fact) :
    ((review check_b1d9a93b99b6_5 e).1 = .recorded ↔
      check_b1d9a93b99b6_5.verbs ≠ [] ∧ e.scope check_b1d9a93b99b6_5.context = .yes ∧
      e.sameSubject check_b1d9a93b99b6_5.subject = .yes ∧
      ∀ v ∈ check_b1d9a93b99b6_5.verbs, e.measure v check_b1d9a93b99b6_5.subject = .yes) ∧
    review check_b1d9a93b99b6_5 {e with outcome := f} = ((review check_b1d9a93b99b6_5 e).1, f check_b1d9a93b99b6_5.subject) :=
  ⟨recorded_iff check_b1d9a93b99b6_5 e, outcome_independent check_b1d9a93b99b6_5 e f⟩
example : tests check_b1d9a93b99b6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十条（节选）　鼓励经营主体以声明、自愿注册、自主申报、信用承诺等形式，向市社会信用信息平台提供自身信用信息，并保证其提供的信用信息合法、真实、准确、完整。
工作措施与目标分列核对
-/
def check_c9bfc578c8ab_20 : Rule :=
  ⟨"", ["鼓励"], "经营主体以声明、自愿注册、自主申报、信用承诺等形式，向市社会信用信息平台提供自身信用信息，并保证其提供的信用信息合法、真实、准确、完整"⟩
theorem rule_c9bfc578c8ab_20 (e : Evidence) (f : String → Fact) :
    ((review check_c9bfc578c8ab_20 e).1 = .recorded ↔
      check_c9bfc578c8ab_20.verbs ≠ [] ∧ e.scope check_c9bfc578c8ab_20.context = .yes ∧
      e.sameSubject check_c9bfc578c8ab_20.subject = .yes ∧
      ∀ v ∈ check_c9bfc578c8ab_20.verbs, e.measure v check_c9bfc578c8ab_20.subject = .yes) ∧
    review check_c9bfc578c8ab_20 {e with outcome := f} = ((review check_c9bfc578c8ab_20 e).1, f check_c9bfc578c8ab_20.subject) :=
  ⟨recorded_iff check_c9bfc578c8ab_20 e, outcome_independent check_c9bfc578c8ab_20 e f⟩
example : tests check_c9bfc578c8ab_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
