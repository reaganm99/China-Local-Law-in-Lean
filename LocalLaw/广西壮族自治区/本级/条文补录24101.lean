import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十六条（节选）　农村集体经济组织要建立集体资产报告制度，按规定填报统计报表，定期向农村经济经营管理机构报告，并向农村集体经济组织成员公布。
地方措施的行为与目标分别核实
-/
def check_7fdd8cbc6f7a_26 : Rule :=
  ⟨"农村集体经济组织要", ["建立"], "集体资产报告制度，按规定填报统计报表，定期向农村经济经营管理机构报告，并向农村集体经济组织成员公布"⟩
theorem rule_7fdd8cbc6f7a_26 (e : Evidence) (f : String → Fact) :
    ((review check_7fdd8cbc6f7a_26 e).1 = .recorded ↔
      check_7fdd8cbc6f7a_26.verbs ≠ [] ∧ e.scope check_7fdd8cbc6f7a_26.context = .yes ∧
      e.sameSubject check_7fdd8cbc6f7a_26.subject = .yes ∧
      ∀ v ∈ check_7fdd8cbc6f7a_26.verbs, e.measure v check_7fdd8cbc6f7a_26.subject = .yes) ∧
    review check_7fdd8cbc6f7a_26 {e with outcome := f} = ((review check_7fdd8cbc6f7a_26 e).1, f check_7fdd8cbc6f7a_26.subject) :=
  ⟨recorded_iff check_7fdd8cbc6f7a_26 e, outcome_independent check_7fdd8cbc6f7a_26 e f⟩
example : tests check_7fdd8cbc6f7a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
