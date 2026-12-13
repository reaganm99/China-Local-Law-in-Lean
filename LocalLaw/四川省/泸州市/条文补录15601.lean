import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第四条（节选）　建立中国共产党基层组织领导下的居（村）民委员会、业主委员会、物业服务人等协调运行机制，构建小区党组织、业主委员会和物业服务人三方联动格局，形成社区治理合力。
地方行动与政策成效分开记录
-/
def check_a28ed77b1bf1_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "中国共产党基层组织领导下的居（村）民委员会、业主委员会、物业服务人等协调运行机制，构建小区党组织、业主委员会和物业服务人三方联动格局，形成社区治理合力"⟩
theorem rule_a28ed77b1bf1_4 (e : Evidence) (f : String → Fact) :
    ((review check_a28ed77b1bf1_4 e).1 = .recorded ↔
      check_a28ed77b1bf1_4.verbs ≠ [] ∧ e.scope check_a28ed77b1bf1_4.context = .yes ∧
      e.sameSubject check_a28ed77b1bf1_4.subject = .yes ∧
      ∀ v ∈ check_a28ed77b1bf1_4.verbs, e.measure v check_a28ed77b1bf1_4.subject = .yes) ∧
    review check_a28ed77b1bf1_4 {e with outcome := f} = ((review check_a28ed77b1bf1_4 e).1, f check_a28ed77b1bf1_4.subject) :=
  ⟨recorded_iff check_a28ed77b1bf1_4 e, outcome_independent check_a28ed77b1bf1_4 e f⟩
example : tests check_a28ed77b1bf1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
