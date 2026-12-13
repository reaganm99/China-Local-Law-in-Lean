import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第四条（节选）　停车管理工作坚持政府主导、科学规划、社会参与、高效便民的原则，倡导合理用车，优先发展城市公共交通系统，优化旅游交通组织，构建城市绿色交通出行服务体系。
制度和政策行动的记录与成效分核
-/
def check_222aa06450e5_4 : Rule :=
  ⟨"停车管理工作", ["坚持"], "政府主导、科学规划、社会参与、高效便民的原则，倡导合理用车，优先发展城市公共交通系统，优化旅游交通组织，构建城市绿色交通出行服务体系"⟩
theorem rule_222aa06450e5_4 (e : Evidence) (f : String → Fact) :
    ((review check_222aa06450e5_4 e).1 = .recorded ↔
      check_222aa06450e5_4.verbs ≠ [] ∧ e.scope check_222aa06450e5_4.context = .yes ∧
      e.sameSubject check_222aa06450e5_4.subject = .yes ∧
      ∀ v ∈ check_222aa06450e5_4.verbs, e.measure v check_222aa06450e5_4.subject = .yes) ∧
    review check_222aa06450e5_4 {e with outcome := f} = ((review check_222aa06450e5_4 e).1, f check_222aa06450e5_4.subject) :=
  ⟨recorded_iff check_222aa06450e5_4 e, outcome_independent check_222aa06450e5_4 e f⟩
example : tests check_222aa06450e5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
