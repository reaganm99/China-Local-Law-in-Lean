import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第四条（节选）　本市餐厨垃圾管理遵循“谁产生、谁负责”和“减量化、资源化、无害化”原则，坚持政府主导、社会参与、实行单独投放、统一收运、集中处置。
方针原则的适用记录
-/
def check_0a4ac5aa7591_4 : Rule :=
  ⟨"本市餐厨垃圾管理遵循“谁产生、谁负责”和“减量化、资源化、无害化”原则，", ["坚持"], "政府主导、社会参与、实行单独投放、统一收运、集中处置"⟩
theorem rule_0a4ac5aa7591_4 (e : Evidence) (f : String → Fact) :
    ((review check_0a4ac5aa7591_4 e).1 = .recorded ↔
      check_0a4ac5aa7591_4.verbs ≠ [] ∧ e.scope check_0a4ac5aa7591_4.context = .yes ∧
      e.sameSubject check_0a4ac5aa7591_4.subject = .yes ∧
      ∀ v ∈ check_0a4ac5aa7591_4.verbs, e.measure v check_0a4ac5aa7591_4.subject = .yes) ∧
    review check_0a4ac5aa7591_4 {e with outcome := f} = ((review check_0a4ac5aa7591_4 e).1, f check_0a4ac5aa7591_4.subject) :=
  ⟨recorded_iff check_0a4ac5aa7591_4 e, outcome_independent check_0a4ac5aa7591_4 e f⟩
example : tests check_0a4ac5aa7591_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
