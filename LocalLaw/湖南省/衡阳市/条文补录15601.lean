import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第二条（节选）　市、县（市、区）人民政府统筹辖区内养犬管理工作，将养犬管理工作经费纳入本级财政预算，建立养犬管理相关部门协调工作机制和日常巡查制度，组织相关部门开展依法养犬、文明养犬宣传活动，每年开展一次以上违法养犬集中整治行动。
地方行动与政策成效分开记录
-/
def check_92fda7f46466_2 : Rule :=
  ⟨"市、县（市、区）人民政府", ["统筹"], "辖区内养犬管理工作，将养犬管理工作经费纳入本级财政预算，建立养犬管理相关部门协调工作机制和日常巡查制度，组织相关部门开展依法养犬、文明养犬宣传活动，每年开展一次以上违法养犬集中整治行动"⟩
theorem rule_92fda7f46466_2 (e : Evidence) (f : String → Fact) :
    ((review check_92fda7f46466_2 e).1 = .recorded ↔
      check_92fda7f46466_2.verbs ≠ [] ∧ e.scope check_92fda7f46466_2.context = .yes ∧
      e.sameSubject check_92fda7f46466_2.subject = .yes ∧
      ∀ v ∈ check_92fda7f46466_2.verbs, e.measure v check_92fda7f46466_2.subject = .yes) ∧
    review check_92fda7f46466_2 {e with outcome := f} = ((review check_92fda7f46466_2 e).1, f check_92fda7f46466_2.subject) :=
  ⟨recorded_iff check_92fda7f46466_2 e, outcome_independent check_92fda7f46466_2 e f⟩
example : tests check_92fda7f46466_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十七条（节选）　鼓励、支持农业生产经营组织和农民应用秸秆固化成型燃料、秸秆沼气、秸秆发电等技术，发展生物质能源。
同一事项的两项地方行动记录
-/
def check_d9b303518fd9_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "农业生产经营组织和农民应用秸秆固化成型燃料、秸秆沼气、秸秆发电等技术，发展生物质能源"⟩
theorem rule_d9b303518fd9_17 (e : Evidence) (f : String → Fact) :
    ((review check_d9b303518fd9_17 e).1 = .recorded ↔
      check_d9b303518fd9_17.verbs ≠ [] ∧ e.scope check_d9b303518fd9_17.context = .yes ∧
      e.sameSubject check_d9b303518fd9_17.subject = .yes ∧
      ∀ v ∈ check_d9b303518fd9_17.verbs, e.measure v check_d9b303518fd9_17.subject = .yes) ∧
    review check_d9b303518fd9_17 {e with outcome := f} = ((review check_d9b303518fd9_17 e).1, f check_d9b303518fd9_17.subject) :=
  ⟨recorded_iff check_d9b303518fd9_17 e, outcome_independent check_d9b303518fd9_17 e f⟩
example : tests check_d9b303518fd9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
