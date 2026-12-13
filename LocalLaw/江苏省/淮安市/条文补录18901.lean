import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第十八条（节选）　装饰装修垃圾管理责任人负责设置装饰装修垃圾暂存场所，及时联系经城市管理部门依法核准运输建筑垃圾的单位清运，并将装饰装修垃圾产生、运输等相关信息向所在地县（区）城市管理部门报告。
专门事项的工作原则与地方行动
-/
def check_34dc7f8cd778_18 : Rule :=
  ⟨"装饰装修垃圾管理责任人", ["负责"], "设置装饰装修垃圾暂存场所，及时联系经城市管理部门依法核准运输建筑垃圾的单位清运，并将装饰装修垃圾产生、运输等相关信息向所在地县（区）城市管理部门报告"⟩
theorem rule_34dc7f8cd778_18 (e : Evidence) (f : String → Fact) :
    ((review check_34dc7f8cd778_18 e).1 = .recorded ↔
      check_34dc7f8cd778_18.verbs ≠ [] ∧ e.scope check_34dc7f8cd778_18.context = .yes ∧
      e.sameSubject check_34dc7f8cd778_18.subject = .yes ∧
      ∀ v ∈ check_34dc7f8cd778_18.verbs, e.measure v check_34dc7f8cd778_18.subject = .yes) ∧
    review check_34dc7f8cd778_18 {e with outcome := f} = ((review check_34dc7f8cd778_18 e).1, f check_34dc7f8cd778_18.subject) :=
  ⟨recorded_iff check_34dc7f8cd778_18 e, outcome_independent check_34dc7f8cd778_18 e f⟩
example : tests check_34dc7f8cd778_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
