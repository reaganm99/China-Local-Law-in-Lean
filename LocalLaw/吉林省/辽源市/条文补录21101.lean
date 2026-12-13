import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十三条（节选）　将农村水环境治理纳入河（湖）长制管理，以房前屋后、河塘沟渠为重点实施清淤疏浚，采取综合措施恢复水生态，消除农村黑臭水体。
地方治理明确措施的记录
-/
def check_b3804afb5945_23 : Rule :=
  ⟨"将农村水环境治理纳入河（湖）长制管理，以房前屋后、河塘沟渠为重点实施清淤疏浚，", ["采取"], "综合措施恢复水生态"⟩
theorem rule_b3804afb5945_23 (e : Evidence) (f : String → Fact) :
    ((review check_b3804afb5945_23 e).1 = .recorded ↔
      check_b3804afb5945_23.verbs ≠ [] ∧ e.scope check_b3804afb5945_23.context = .yes ∧
      e.sameSubject check_b3804afb5945_23.subject = .yes ∧
      ∀ v ∈ check_b3804afb5945_23.verbs, e.measure v check_b3804afb5945_23.subject = .yes) ∧
    review check_b3804afb5945_23 {e with outcome := f} = ((review check_b3804afb5945_23 e).1, f check_b3804afb5945_23.subject) :=
  ⟨recorded_iff check_b3804afb5945_23 e, outcome_independent check_b3804afb5945_23 e f⟩
example : tests check_b3804afb5945_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十六条（节选）　结合民俗和地域特点，打造冰雪旅游精品线路和特色品牌，保障冰雪旅游产品供给。
地方治理明确措施的记录
-/
def check_da4e42fac18c_16 : Rule :=
  ⟨"结合民俗和地域特点，打造冰雪旅游精品线路和特色品牌，", ["保障"], "冰雪旅游产品供给"⟩
theorem rule_da4e42fac18c_16 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_16 e).1 = .recorded ↔
      check_da4e42fac18c_16.verbs ≠ [] ∧ e.scope check_da4e42fac18c_16.context = .yes ∧
      e.sameSubject check_da4e42fac18c_16.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_16.verbs, e.measure v check_da4e42fac18c_16.subject = .yes) ∧
    review check_da4e42fac18c_16 {e with outcome := f} = ((review check_da4e42fac18c_16 e).1, f check_da4e42fac18c_16.subject) :=
  ⟨recorded_iff check_da4e42fac18c_16 e, outcome_independent check_da4e42fac18c_16 e f⟩
example : tests check_da4e42fac18c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十三条（节选）　以社会主义核心价值观为引领，组织开展文明社区、文明乡村、文明家庭创建和道德模范评比活动，引导居（村）民崇德向善、助人为乐、诚实守信、孝老爱亲，倡导家庭家教家风建设，促进城乡社区德治建设。
地方治理明确措施的记录
-/
def check_81363e7a7b78_23 : Rule :=
  ⟨"以社会主义核心价值观为引领，", ["组织开展"], "文明社区、文明乡村、文明家庭创建和道德模范评比活动"⟩
theorem rule_81363e7a7b78_23 (e : Evidence) (f : String → Fact) :
    ((review check_81363e7a7b78_23 e).1 = .recorded ↔
      check_81363e7a7b78_23.verbs ≠ [] ∧ e.scope check_81363e7a7b78_23.context = .yes ∧
      e.sameSubject check_81363e7a7b78_23.subject = .yes ∧
      ∀ v ∈ check_81363e7a7b78_23.verbs, e.measure v check_81363e7a7b78_23.subject = .yes) ∧
    review check_81363e7a7b78_23 {e with outcome := f} = ((review check_81363e7a7b78_23 e).1, f check_81363e7a7b78_23.subject) :=
  ⟨recorded_iff check_81363e7a7b78_23 e, outcome_independent check_81363e7a7b78_23 e f⟩
example : tests check_81363e7a7b78_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
