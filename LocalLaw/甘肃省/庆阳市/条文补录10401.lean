import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第四条（节选）　市、县（区）人民政府组织领导本辖区机动车停车设施规划建设和停放管理工作，将停车设施建设列入城乡建设长远发展规划，制定发展、扶持与鼓励的政策，建立综合协调机制，推进机动车停放高效利用示范区建设。
工作措施与目标分列核对
-/
def check_75c11ec3df8f_4 : Rule :=
  ⟨"市、县（区）人民政府", ["组织"], "领导本辖区机动车停车设施规划建设和停放管理工作，将停车设施建设列入城乡建设长远发展规划，制定发展、扶持与鼓励的政策，建立综合协调机制，推进机动车停放高效利用示范区建设"⟩
theorem rule_75c11ec3df8f_4 (e : Evidence) (f : String → Fact) :
    ((review check_75c11ec3df8f_4 e).1 = .recorded ↔
      check_75c11ec3df8f_4.verbs ≠ [] ∧ e.scope check_75c11ec3df8f_4.context = .yes ∧
      e.sameSubject check_75c11ec3df8f_4.subject = .yes ∧
      ∀ v ∈ check_75c11ec3df8f_4.verbs, e.measure v check_75c11ec3df8f_4.subject = .yes) ∧
    review check_75c11ec3df8f_4 {e with outcome := f} = ((review check_75c11ec3df8f_4 e).1, f check_75c11ec3df8f_4.subject) :=
  ⟨recorded_iff check_75c11ec3df8f_4 e, outcome_independent check_75c11ec3df8f_4 e f⟩
example : tests check_75c11ec3df8f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
