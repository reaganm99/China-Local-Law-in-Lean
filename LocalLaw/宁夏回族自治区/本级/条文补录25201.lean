import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三条（节选）　自治区对水资源实行取水许可制度和有偿使用制度。
制度实行的事项与前提
-/
def check_0422c44dafe8_3 : Rule :=
  ⟨"自治区对水资源", ["实行"], "取水许可制度和有偿使用制度"⟩
theorem rule_0422c44dafe8_3 (e : Evidence) (f : String → Fact) :
    ((review check_0422c44dafe8_3 e).1 = .recorded ↔
      check_0422c44dafe8_3.verbs ≠ [] ∧ e.scope check_0422c44dafe8_3.context = .yes ∧
      e.sameSubject check_0422c44dafe8_3.subject = .yes ∧
      ∀ v ∈ check_0422c44dafe8_3.verbs, e.measure v check_0422c44dafe8_3.subject = .yes) ∧
    review check_0422c44dafe8_3 {e with outcome := f} = ((review check_0422c44dafe8_3 e).1, f check_0422c44dafe8_3.subject) :=
  ⟨recorded_iff check_0422c44dafe8_3 e, outcome_independent check_0422c44dafe8_3 e f⟩
example : tests check_0422c44dafe8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
