import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第七条（节选）　城乡居民是自己健康的第一责任人，树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，加强健康管理。
地方治理明确措施的记录
-/
def check_e6dcb20bf463_7 : Rule :=
  ⟨"城乡居民是自己健康的第一责任人，树立和践行对自己健康负责的健康管理理念，主动学习健康知识，提高健康素养，", ["加强"], "健康管理"⟩
theorem rule_e6dcb20bf463_7 (e : Evidence) (f : String → Fact) :
    ((review check_e6dcb20bf463_7 e).1 = .recorded ↔
      check_e6dcb20bf463_7.verbs ≠ [] ∧ e.scope check_e6dcb20bf463_7.context = .yes ∧
      e.sameSubject check_e6dcb20bf463_7.subject = .yes ∧
      ∀ v ∈ check_e6dcb20bf463_7.verbs, e.measure v check_e6dcb20bf463_7.subject = .yes) ∧
    review check_e6dcb20bf463_7 {e with outcome := f} = ((review check_e6dcb20bf463_7 e).1, f check_e6dcb20bf463_7.subject) :=
  ⟨recorded_iff check_e6dcb20bf463_7 e, outcome_independent check_e6dcb20bf463_7 e f⟩
example : tests check_e6dcb20bf463_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第三条（节选）　市容和环境卫生管理工作坚持统一领导、分级负责、公众参与、社会监督相结合的原则，实行科学化、规范化、便民化管理。
地方治理明确措施的记录
-/
def check_7b42560fa6aa_3 : Rule :=
  ⟨"市容和环境卫生管理工作坚持统一领导、分级负责、公众参与、社会监督相结合的原则，", ["实行"], "科学化、规范化、便民化管理"⟩
theorem rule_7b42560fa6aa_3 (e : Evidence) (f : String → Fact) :
    ((review check_7b42560fa6aa_3 e).1 = .recorded ↔
      check_7b42560fa6aa_3.verbs ≠ [] ∧ e.scope check_7b42560fa6aa_3.context = .yes ∧
      e.sameSubject check_7b42560fa6aa_3.subject = .yes ∧
      ∀ v ∈ check_7b42560fa6aa_3.verbs, e.measure v check_7b42560fa6aa_3.subject = .yes) ∧
    review check_7b42560fa6aa_3 {e with outcome := f} = ((review check_7b42560fa6aa_3 e).1, f check_7b42560fa6aa_3.subject) :=
  ⟨recorded_iff check_7b42560fa6aa_3 e, outcome_independent check_7b42560fa6aa_3 e f⟩
example : tests check_7b42560fa6aa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
