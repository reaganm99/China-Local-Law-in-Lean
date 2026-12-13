import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第二十七条（节选）　鼓励物业服务人提供托育、养老、维修、家政、幸福食堂等便民服务，并在住宅小区内显著位置公示服务项目和收费标准。
工作措施与目标分列核对
-/
def check_9f9e3262f5df_27 : Rule :=
  ⟨"", ["鼓励"], "物业服务人提供托育、养老、维修、家政、幸福食堂等便民服务，并在住宅小区内显著位置公示服务项目和收费标准"⟩
theorem rule_9f9e3262f5df_27 (e : Evidence) (f : String → Fact) :
    ((review check_9f9e3262f5df_27 e).1 = .recorded ↔
      check_9f9e3262f5df_27.verbs ≠ [] ∧ e.scope check_9f9e3262f5df_27.context = .yes ∧
      e.sameSubject check_9f9e3262f5df_27.subject = .yes ∧
      ∀ v ∈ check_9f9e3262f5df_27.verbs, e.measure v check_9f9e3262f5df_27.subject = .yes) ∧
    review check_9f9e3262f5df_27 {e with outcome := f} = ((review check_9f9e3262f5df_27 e).1, f check_9f9e3262f5df_27.subject) :=
  ⟨recorded_iff check_9f9e3262f5df_27 e, outcome_independent check_9f9e3262f5df_27 e f⟩
example : tests check_9f9e3262f5df_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
