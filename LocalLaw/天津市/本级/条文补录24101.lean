import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十四条（节选）　本市坚持陆海统筹，加强管辖海域和沿海区域平安建设，健全海防协调联动机制，强化与有关部门、机构的协作配合，依法惩治涉海违法行为，按照规定做好海上及沿海应急处置工作，维护海防安全稳定。
地方措施的行为与目标分别核实
-/
def check_28bde0b0a6f8_24 : Rule :=
  ⟨"本市", ["坚持"], "陆海统筹，加强管辖海域和沿海区域平安建设，健全海防协调联动机制，强化与有关部门、机构的协作配合，依法惩治涉海违法行为，按照规定做好海上及沿海应急处置工作，维护海防安全稳定"⟩
theorem rule_28bde0b0a6f8_24 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_24 e).1 = .recorded ↔
      check_28bde0b0a6f8_24.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_24.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_24.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_24.verbs, e.measure v check_28bde0b0a6f8_24.subject = .yes) ∧
    review check_28bde0b0a6f8_24 {e with outcome := f} = ((review check_28bde0b0a6f8_24 e).1, f check_28bde0b0a6f8_24.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_24 e, outcome_independent check_28bde0b0a6f8_24 e f⟩
example : tests check_28bde0b0a6f8_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
