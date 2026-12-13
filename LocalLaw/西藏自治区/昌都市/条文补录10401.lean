import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十三条（节选）　市、县（区）人民政府建立红色资源数据库，运用数字化、智能化技术对相关资料予以保存和展示，推进红色资源信息共享和开发利用。
工作措施与目标分列核对
-/
def check_4524668c2df9_13 : Rule :=
  ⟨"市、县（区）人民政府", ["建立"], "红色资源数据库，运用数字化、智能化技术对相关资料予以保存和展示，推进红色资源信息共享和开发利用"⟩
theorem rule_4524668c2df9_13 (e : Evidence) (f : String → Fact) :
    ((review check_4524668c2df9_13 e).1 = .recorded ↔
      check_4524668c2df9_13.verbs ≠ [] ∧ e.scope check_4524668c2df9_13.context = .yes ∧
      e.sameSubject check_4524668c2df9_13.subject = .yes ∧
      ∀ v ∈ check_4524668c2df9_13.verbs, e.measure v check_4524668c2df9_13.subject = .yes) ∧
    review check_4524668c2df9_13 {e with outcome := f} = ((review check_4524668c2df9_13 e).1, f check_4524668c2df9_13.subject) :=
  ⟨recorded_iff check_4524668c2df9_13 e, outcome_independent check_4524668c2df9_13 e f⟩
example : tests check_4524668c2df9_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
