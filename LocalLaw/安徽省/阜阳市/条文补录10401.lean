import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十二条（节选）　支持符合条件的企业参与电力市场直接交易，降低用电成本。
工作措施与目标分列核对
-/
def check_3c6a2eefc720_12 : Rule :=
  ⟨"", ["支持"], "符合条件的企业参与电力市场直接交易，降低用电成本"⟩
theorem rule_3c6a2eefc720_12 (e : Evidence) (f : String → Fact) :
    ((review check_3c6a2eefc720_12 e).1 = .recorded ↔
      check_3c6a2eefc720_12.verbs ≠ [] ∧ e.scope check_3c6a2eefc720_12.context = .yes ∧
      e.sameSubject check_3c6a2eefc720_12.subject = .yes ∧
      ∀ v ∈ check_3c6a2eefc720_12.verbs, e.measure v check_3c6a2eefc720_12.subject = .yes) ∧
    review check_3c6a2eefc720_12 {e with outcome := f} = ((review check_3c6a2eefc720_12 e).1, f check_3c6a2eefc720_12.subject) :=
  ⟨recorded_iff check_3c6a2eefc720_12 e, outcome_independent check_3c6a2eefc720_12 e f⟩
example : tests check_3c6a2eefc720_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十三条（节选）　鼓励支持市场主体拓宽直接融资渠道，实施直接融资财政奖励政策，对符合条件的企业上市挂牌给予奖励。
工作措施与目标分列核对
-/
def check_3c6a2eefc720_23 : Rule :=
  ⟨"", ["鼓励"], "支持市场主体拓宽直接融资渠道，实施直接融资财政奖励政策，对符合条件的企业上市挂牌给予奖励"⟩
theorem rule_3c6a2eefc720_23 (e : Evidence) (f : String → Fact) :
    ((review check_3c6a2eefc720_23 e).1 = .recorded ↔
      check_3c6a2eefc720_23.verbs ≠ [] ∧ e.scope check_3c6a2eefc720_23.context = .yes ∧
      e.sameSubject check_3c6a2eefc720_23.subject = .yes ∧
      ∀ v ∈ check_3c6a2eefc720_23.verbs, e.measure v check_3c6a2eefc720_23.subject = .yes) ∧
    review check_3c6a2eefc720_23 {e with outcome := f} = ((review check_3c6a2eefc720_23 e).1, f check_3c6a2eefc720_23.subject) :=
  ⟨recorded_iff check_3c6a2eefc720_23 e, outcome_independent check_3c6a2eefc720_23 e f⟩
example : tests check_3c6a2eefc720_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
