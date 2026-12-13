import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第九条（节选）　鼓励和支持金融机构加大对民营企业、中小微企业的信贷投放，开展信用贷款业务，增加对主导产业及重点企业资金支持力度，降低市场主体综合融资成本。
两项措施逐项核对
-/
def check_8ab36ce845a7_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构加大对民营企业、中小微企业的信贷投放，开展信用贷款业务，增加对主导产业及重点企业资金支持力度，降低市场主体综合融资成本"⟩
theorem rule_8ab36ce845a7_9 (e : Evidence) (f : String → Fact) :
    ((review check_8ab36ce845a7_9 e).1 = .recorded ↔
      check_8ab36ce845a7_9.verbs ≠ [] ∧ e.scope check_8ab36ce845a7_9.context = .yes ∧
      e.sameSubject check_8ab36ce845a7_9.subject = .yes ∧
      ∀ v ∈ check_8ab36ce845a7_9.verbs, e.measure v check_8ab36ce845a7_9.subject = .yes) ∧
    review check_8ab36ce845a7_9 {e with outcome := f} = ((review check_8ab36ce845a7_9 e).1, f check_8ab36ce845a7_9.subject) :=
  ⟨recorded_iff check_8ab36ce845a7_9 e, outcome_independent check_8ab36ce845a7_9 e f⟩
example : tests check_8ab36ce845a7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十七条（节选）　市、县（市）区人民政府及有关部门、镇人民政府和街道办事处应当全面落实权责清单、公共服务清单制度，推进政务服务标准化、规范化、便利化。
工作措施与目标分列核对
-/
def check_8ab36ce845a7_17 : Rule :=
  ⟨"市、县（市）区人民政府及有关部门、镇人民政府和街道办事处应当全面", ["落实"], "权责清单、公共服务清单制度，推进政务服务标准化、规范化、便利化"⟩
theorem rule_8ab36ce845a7_17 (e : Evidence) (f : String → Fact) :
    ((review check_8ab36ce845a7_17 e).1 = .recorded ↔
      check_8ab36ce845a7_17.verbs ≠ [] ∧ e.scope check_8ab36ce845a7_17.context = .yes ∧
      e.sameSubject check_8ab36ce845a7_17.subject = .yes ∧
      ∀ v ∈ check_8ab36ce845a7_17.verbs, e.measure v check_8ab36ce845a7_17.subject = .yes) ∧
    review check_8ab36ce845a7_17 {e with outcome := f} = ((review check_8ab36ce845a7_17 e).1, f check_8ab36ce845a7_17.subject) :=
  ⟨recorded_iff check_8ab36ce845a7_17 e, outcome_independent check_8ab36ce845a7_17 e f⟩
example : tests check_8ab36ce845a7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
