import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十一条（节选）　鼓励新闻媒体对损害市容和环境卫生的行为进行曝光。
工作措施与目标分列核对
-/
def check_54cd20e80166_11 : Rule :=
  ⟨"", ["鼓励"], "新闻媒体对损害市容和环境卫生的行为进行曝光"⟩
theorem rule_54cd20e80166_11 (e : Evidence) (f : String → Fact) :
    ((review check_54cd20e80166_11 e).1 = .recorded ↔
      check_54cd20e80166_11.verbs ≠ [] ∧ e.scope check_54cd20e80166_11.context = .yes ∧
      e.sameSubject check_54cd20e80166_11.subject = .yes ∧
      ∀ v ∈ check_54cd20e80166_11.verbs, e.measure v check_54cd20e80166_11.subject = .yes) ∧
    review check_54cd20e80166_11 {e with outcome := f} = ((review check_54cd20e80166_11 e).1, f check_54cd20e80166_11.subject) :=
  ⟨recorded_iff check_54cd20e80166_11 e, outcome_independent check_54cd20e80166_11 e f⟩
example : tests check_54cd20e80166_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
