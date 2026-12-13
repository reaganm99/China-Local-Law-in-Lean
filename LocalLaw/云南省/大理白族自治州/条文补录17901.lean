import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第三条（节选）　名城的保护管理遵循科学规划、严格保护、传承发展、合理利用、公众参与、社会监督的原则，统筹保护利用传承，保持和延续名城传统格局、历史风貌，维护历史文化遗产的真实性和完整性，构建城乡历史文化保护传承体系。
制度和政策行动的记录与成效分核
-/
def check_5fc6dee5a2ec_3 : Rule :=
  ⟨"名城的保护管理", ["遵循"], "科学规划、严格保护、传承发展、合理利用、公众参与、社会监督的原则，统筹保护利用传承，保持和延续名城传统格局、历史风貌，维护历史文化遗产的真实性和完整性，构建城乡历史文化保护传承体系"⟩
theorem rule_5fc6dee5a2ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_5fc6dee5a2ec_3 e).1 = .recorded ↔
      check_5fc6dee5a2ec_3.verbs ≠ [] ∧ e.scope check_5fc6dee5a2ec_3.context = .yes ∧
      e.sameSubject check_5fc6dee5a2ec_3.subject = .yes ∧
      ∀ v ∈ check_5fc6dee5a2ec_3.verbs, e.measure v check_5fc6dee5a2ec_3.subject = .yes) ∧
    review check_5fc6dee5a2ec_3 {e with outcome := f} = ((review check_5fc6dee5a2ec_3 e).1, f check_5fc6dee5a2ec_3.subject) :=
  ⟨recorded_iff check_5fc6dee5a2ec_3 e, outcome_independent check_5fc6dee5a2ec_3 e f⟩
example : tests check_5fc6dee5a2ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
