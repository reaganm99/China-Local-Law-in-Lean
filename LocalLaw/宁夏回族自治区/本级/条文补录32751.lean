import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十一条（节选）　自治区建立健康监测评价制度，定期向社会发布公共健康风险预警信息。
制度建立的事项与责任范围
-/
def check_fe6b5380da82_21 : Rule :=
  ⟨"自治区", ["建立"], "健康监测评价制度"⟩
theorem rule_fe6b5380da82_21 (e : Evidence) (f : String → Fact) :
    ((review check_fe6b5380da82_21 e).1 = .recorded ↔
      check_fe6b5380da82_21.verbs ≠ [] ∧ e.scope check_fe6b5380da82_21.context = .yes ∧
      e.sameSubject check_fe6b5380da82_21.subject = .yes ∧
      ∀ v ∈ check_fe6b5380da82_21.verbs, e.measure v check_fe6b5380da82_21.subject = .yes) ∧
    review check_fe6b5380da82_21 {e with outcome := f} = ((review check_fe6b5380da82_21 e).1, f check_fe6b5380da82_21.subject) :=
  ⟨recorded_iff check_fe6b5380da82_21 e, outcome_independent check_fe6b5380da82_21 e f⟩
example : tests check_fe6b5380da82_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第三十一条（节选）　自治区建立公共卫生服务部门联席会议制度。
制度建立的事项与责任范围
-/
def check_fe6b5380da82_31 : Rule :=
  ⟨"自治区", ["建立"], "公共卫生服务部门联席会议制度"⟩
theorem rule_fe6b5380da82_31 (e : Evidence) (f : String → Fact) :
    ((review check_fe6b5380da82_31 e).1 = .recorded ↔
      check_fe6b5380da82_31.verbs ≠ [] ∧ e.scope check_fe6b5380da82_31.context = .yes ∧
      e.sameSubject check_fe6b5380da82_31.subject = .yes ∧
      ∀ v ∈ check_fe6b5380da82_31.verbs, e.measure v check_fe6b5380da82_31.subject = .yes) ∧
    review check_fe6b5380da82_31 {e with outcome := f} = ((review check_fe6b5380da82_31 e).1, f check_fe6b5380da82_31.subject) :=
  ⟨recorded_iff check_fe6b5380da82_31 e, outcome_independent check_fe6b5380da82_31 e f⟩
example : tests check_fe6b5380da82_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
