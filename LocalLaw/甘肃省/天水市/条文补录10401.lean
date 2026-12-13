import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第九条（节选）　市、县（区）人民政府鼓励和支持有关部门、高等院校、科研机构加强渭河流域生态保护与修复、水资源节约集约利用、泥沙综合利用、水土保持、水文、气候、污染防治等方面的科学研究和技术创新，推广应用先进技术，提升科技支撑能力。
两项措施逐项核对
-/
def check_0deb042d1e21_9 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "有关部门、高等院校、科研机构加强渭河流域生态保护与修复、水资源节约集约利用、泥沙综合利用、水土保持、水文、气候、污染防治等方面的科学研究和技术创新，推广应用先进技术，提升科技支撑能力"⟩
theorem rule_0deb042d1e21_9 (e : Evidence) (f : String → Fact) :
    ((review check_0deb042d1e21_9 e).1 = .recorded ↔
      check_0deb042d1e21_9.verbs ≠ [] ∧ e.scope check_0deb042d1e21_9.context = .yes ∧
      e.sameSubject check_0deb042d1e21_9.subject = .yes ∧
      ∀ v ∈ check_0deb042d1e21_9.verbs, e.measure v check_0deb042d1e21_9.subject = .yes) ∧
    review check_0deb042d1e21_9 {e with outcome := f} = ((review check_0deb042d1e21_9 e).1, f check_0deb042d1e21_9.subject) :=
  ⟨recorded_iff check_0deb042d1e21_9 e, outcome_independent check_0deb042d1e21_9 e f⟩
example : tests check_0deb042d1e21_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
