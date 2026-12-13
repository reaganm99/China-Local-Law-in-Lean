import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十六条（节选）　鼓励市住房租赁和房地产经纪行业组织、住房租赁企业、房地产经纪机构和互联网信息服务平台，与住房租赁管理服务平台、房地产经纪服务平台对接。
工作措施与目标分列核对
-/
def check_6d3113ccfabc_36 : Rule :=
  ⟨"", ["鼓励"], "市住房租赁和房地产经纪行业组织、住房租赁企业、房地产经纪机构和互联网信息服务平台，与住房租赁管理服务平台、房地产经纪服务平台对接"⟩
theorem rule_6d3113ccfabc_36 (e : Evidence) (f : String → Fact) :
    ((review check_6d3113ccfabc_36 e).1 = .recorded ↔
      check_6d3113ccfabc_36.verbs ≠ [] ∧ e.scope check_6d3113ccfabc_36.context = .yes ∧
      e.sameSubject check_6d3113ccfabc_36.subject = .yes ∧
      ∀ v ∈ check_6d3113ccfabc_36.verbs, e.measure v check_6d3113ccfabc_36.subject = .yes) ∧
    review check_6d3113ccfabc_36 {e with outcome := f} = ((review check_6d3113ccfabc_36 e).1, f check_6d3113ccfabc_36.subject) :=
  ⟨recorded_iff check_6d3113ccfabc_36 e, outcome_independent check_6d3113ccfabc_36 e f⟩
example : tests check_6d3113ccfabc_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
