import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十条（节选）　鼓励用人单位利用本单位场地或者其他场所，为职工以及周边人群提供婴幼儿托育服务。
工作措施与目标分列核对
-/
def check_f52c6c48e12c_20 : Rule :=
  ⟨"", ["鼓励"], "用人单位利用本单位场地或者其他场所，为职工以及周边人群提供婴幼儿托育服务"⟩
theorem rule_f52c6c48e12c_20 (e : Evidence) (f : String → Fact) :
    ((review check_f52c6c48e12c_20 e).1 = .recorded ↔
      check_f52c6c48e12c_20.verbs ≠ [] ∧ e.scope check_f52c6c48e12c_20.context = .yes ∧
      e.sameSubject check_f52c6c48e12c_20.subject = .yes ∧
      ∀ v ∈ check_f52c6c48e12c_20.verbs, e.measure v check_f52c6c48e12c_20.subject = .yes) ∧
    review check_f52c6c48e12c_20 {e with outcome := f} = ((review check_f52c6c48e12c_20 e).1, f check_f52c6c48e12c_20.subject) :=
  ⟨recorded_iff check_f52c6c48e12c_20 e, outcome_independent check_f52c6c48e12c_20 e f⟩
example : tests check_f52c6c48e12c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
