import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十四条（节选）　各级人民政府要建立实施义务教育工作目标管理责任制，把实施义务教育工作作为对各级领导干部政绩考核的重要内容。
地方措施的行为与目标分别核实
-/
def check_8ea3a0226edc_34 : Rule :=
  ⟨"各级人民政府要", ["建立"], "实施义务教育工作目标管理责任制，把实施义务教育工作作为对各级领导干部政绩考核的重要内容"⟩
theorem rule_8ea3a0226edc_34 (e : Evidence) (f : String → Fact) :
    ((review check_8ea3a0226edc_34 e).1 = .recorded ↔
      check_8ea3a0226edc_34.verbs ≠ [] ∧ e.scope check_8ea3a0226edc_34.context = .yes ∧
      e.sameSubject check_8ea3a0226edc_34.subject = .yes ∧
      ∀ v ∈ check_8ea3a0226edc_34.verbs, e.measure v check_8ea3a0226edc_34.subject = .yes) ∧
    review check_8ea3a0226edc_34 {e with outcome := f} = ((review check_8ea3a0226edc_34 e).1, f check_8ea3a0226edc_34.subject) :=
  ⟨recorded_iff check_8ea3a0226edc_34 e, outcome_independent check_8ea3a0226edc_34 e f⟩
example : tests check_8ea3a0226edc_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
