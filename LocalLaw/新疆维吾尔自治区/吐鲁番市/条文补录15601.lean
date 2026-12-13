import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第九条（节选）　吐鲁番市人民政府与哈密市人民政府建立百里风区公路极端天气有关的监测预警信息共享机制，气象、公安、交通运输、应急管理、发展改革、网信等部门实时共享监测数据、预警信息、灾害情况、舆情信息及应对措施等信息。
地方行动与政策成效分开记录
-/
def check_7881e297d18d_9 : Rule :=
  ⟨"吐鲁番市人民政府与哈密市人民政府", ["建立"], "百里风区公路极端天气有关的监测预警信息共享机制，气象、公安、交通运输、应急管理、发展改革、网信等部门实时共享监测数据、预警信息、灾害情况、舆情信息及应对措施等信息"⟩
theorem rule_7881e297d18d_9 (e : Evidence) (f : String → Fact) :
    ((review check_7881e297d18d_9 e).1 = .recorded ↔
      check_7881e297d18d_9.verbs ≠ [] ∧ e.scope check_7881e297d18d_9.context = .yes ∧
      e.sameSubject check_7881e297d18d_9.subject = .yes ∧
      ∀ v ∈ check_7881e297d18d_9.verbs, e.measure v check_7881e297d18d_9.subject = .yes) ∧
    review check_7881e297d18d_9 {e with outcome := f} = ((review check_7881e297d18d_9 e).1, f check_7881e297d18d_9.subject) :=
  ⟨recorded_iff check_7881e297d18d_9 e, outcome_independent check_7881e297d18d_9 e f⟩
example : tests check_7881e297d18d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
