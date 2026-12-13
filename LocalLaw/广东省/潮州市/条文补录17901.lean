import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第二十七条（节选）　市、县（区）人民政府探索建立自然保护地、生物多样性保护优先区域与周边乡村、社区的共管机制，按照依法、自愿、有偿的原则，采取租赁、置换、赎买、合作等方式，保护自然资源资产产权主体权益，实现多元化共建自然保护地、生物多样性保护优先区域，共享生物多样性资源收益。
制度和政策行动的记录与成效分核
-/
def check_6de722df97af_27 : Rule :=
  ⟨"市、县（区）人民政府", ["探索"], "建立自然保护地、生物多样性保护优先区域与周边乡村、社区的共管机制，按照依法、自愿、有偿的原则，采取租赁、置换、赎买、合作等方式，保护自然资源资产产权主体权益，实现多元化共建自然保护地、生物多样性保护优先区域，共享生物多样性资源收益"⟩
theorem rule_6de722df97af_27 (e : Evidence) (f : String → Fact) :
    ((review check_6de722df97af_27 e).1 = .recorded ↔
      check_6de722df97af_27.verbs ≠ [] ∧ e.scope check_6de722df97af_27.context = .yes ∧
      e.sameSubject check_6de722df97af_27.subject = .yes ∧
      ∀ v ∈ check_6de722df97af_27.verbs, e.measure v check_6de722df97af_27.subject = .yes) ∧
    review check_6de722df97af_27 {e with outcome := f} = ((review check_6de722df97af_27 e).1, f check_6de722df97af_27.subject) :=
  ⟨recorded_iff check_6de722df97af_27 e, outcome_independent check_6de722df97af_27 e f⟩
example : tests check_6de722df97af_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
