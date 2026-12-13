import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第三十七条（节选）　鼓励物业服务人提供托育、养老、维修、家政等便民服务，并与业主协商制定统一的收费标准，在物业服务区域内显著位置公示。
工作措施与目标分列核对
-/
def check_c8b7975faa86_37 : Rule :=
  ⟨"", ["鼓励"], "物业服务人提供托育、养老、维修、家政等便民服务，并与业主协商制定统一的收费标准，在物业服务区域内显著位置公示"⟩
theorem rule_c8b7975faa86_37 (e : Evidence) (f : String → Fact) :
    ((review check_c8b7975faa86_37 e).1 = .recorded ↔
      check_c8b7975faa86_37.verbs ≠ [] ∧ e.scope check_c8b7975faa86_37.context = .yes ∧
      e.sameSubject check_c8b7975faa86_37.subject = .yes ∧
      ∀ v ∈ check_c8b7975faa86_37.verbs, e.measure v check_c8b7975faa86_37.subject = .yes) ∧
    review check_c8b7975faa86_37 {e with outcome := f} = ((review check_c8b7975faa86_37 e).1, f check_c8b7975faa86_37.subject) :=
  ⟨recorded_iff check_c8b7975faa86_37 e, outcome_independent check_c8b7975faa86_37 e f⟩
example : tests check_c8b7975faa86_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
