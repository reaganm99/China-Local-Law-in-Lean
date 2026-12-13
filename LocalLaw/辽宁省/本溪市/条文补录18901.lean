import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第五条（节选）　其所属的本溪市房屋修缮装饰装修管理机构具体负责本市房屋室内装饰装修活动的日常监督管理工作。
专门事项的工作原则与地方行动
-/
def check_41179af19f2f_5 : Rule :=
  ⟨"其所属的本溪市房屋修缮装饰装修管理机构具体", ["负责"], "本市房屋室内装饰装修活动的日常监督管理工作"⟩
theorem rule_41179af19f2f_5 (e : Evidence) (f : String → Fact) :
    ((review check_41179af19f2f_5 e).1 = .recorded ↔
      check_41179af19f2f_5.verbs ≠ [] ∧ e.scope check_41179af19f2f_5.context = .yes ∧
      e.sameSubject check_41179af19f2f_5.subject = .yes ∧
      ∀ v ∈ check_41179af19f2f_5.verbs, e.measure v check_41179af19f2f_5.subject = .yes) ∧
    review check_41179af19f2f_5 {e with outcome := f} = ((review check_41179af19f2f_5 e).1, f check_41179af19f2f_5.subject) :=
  ⟨recorded_iff check_41179af19f2f_5 e, outcome_independent check_41179af19f2f_5 e f⟩
example : tests check_41179af19f2f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
