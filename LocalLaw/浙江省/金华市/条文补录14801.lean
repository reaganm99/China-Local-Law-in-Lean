import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第二十三条（节选）　支持保险机构开发金华两头乌特色保险产品。
工作措施与目标分列核对
-/
def check_97f0a9cbc776_23 : Rule :=
  ⟨"", ["支持"], "保险机构开发金华两头乌特色保险产品"⟩
theorem rule_97f0a9cbc776_23 (e : Evidence) (f : String → Fact) :
    ((review check_97f0a9cbc776_23 e).1 = .recorded ↔
      check_97f0a9cbc776_23.verbs ≠ [] ∧ e.scope check_97f0a9cbc776_23.context = .yes ∧
      e.sameSubject check_97f0a9cbc776_23.subject = .yes ∧
      ∀ v ∈ check_97f0a9cbc776_23.verbs, e.measure v check_97f0a9cbc776_23.subject = .yes) ∧
    review check_97f0a9cbc776_23 {e with outcome := f} = ((review check_97f0a9cbc776_23 e).1, f check_97f0a9cbc776_23.subject) :=
  ⟨recorded_iff check_97f0a9cbc776_23 e, outcome_independent check_97f0a9cbc776_23 e f⟩
example : tests check_97f0a9cbc776_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
