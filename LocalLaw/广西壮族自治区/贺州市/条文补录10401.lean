import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第十四条（节选）　市、县（区）人民政府城市管理主管部门应当加强对户外广告设置及其安全状况的监督检查。
工作措施与目标分列核对
-/
def check_dbce7bd39cdd_14 : Rule :=
  ⟨"市、县（区）人民政府城市管理主管部门应当", ["加强"], "对户外广告设置及其安全状况的监督检查"⟩
theorem rule_dbce7bd39cdd_14 (e : Evidence) (f : String → Fact) :
    ((review check_dbce7bd39cdd_14 e).1 = .recorded ↔
      check_dbce7bd39cdd_14.verbs ≠ [] ∧ e.scope check_dbce7bd39cdd_14.context = .yes ∧
      e.sameSubject check_dbce7bd39cdd_14.subject = .yes ∧
      ∀ v ∈ check_dbce7bd39cdd_14.verbs, e.measure v check_dbce7bd39cdd_14.subject = .yes) ∧
    review check_dbce7bd39cdd_14 {e with outcome := f} = ((review check_dbce7bd39cdd_14 e).1, f check_dbce7bd39cdd_14.subject) :=
  ⟨recorded_iff check_dbce7bd39cdd_14 e, outcome_independent check_dbce7bd39cdd_14 e f⟩
example : tests check_dbce7bd39cdd_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
