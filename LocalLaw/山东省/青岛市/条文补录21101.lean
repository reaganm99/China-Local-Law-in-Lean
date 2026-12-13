import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十二条（节选）　文明就医，尊重医务人员，维护正常医疗秩序，通过合法途径、方式和程序处理医疗纠纷。
地方治理明确措施的记录
-/
def check_4d9f38e8a458_12 : Rule :=
  ⟨"文明就医，", ["尊重"], "医务人员"⟩
theorem rule_4d9f38e8a458_12 (e : Evidence) (f : String → Fact) :
    ((review check_4d9f38e8a458_12 e).1 = .recorded ↔
      check_4d9f38e8a458_12.verbs ≠ [] ∧ e.scope check_4d9f38e8a458_12.context = .yes ∧
      e.sameSubject check_4d9f38e8a458_12.subject = .yes ∧
      ∀ v ∈ check_4d9f38e8a458_12.verbs, e.measure v check_4d9f38e8a458_12.subject = .yes) ∧
    review check_4d9f38e8a458_12 {e with outcome := f} = ((review check_4d9f38e8a458_12 e).1, f check_4d9f38e8a458_12.subject) :=
  ⟨recorded_iff check_4d9f38e8a458_12 e, outcome_independent check_4d9f38e8a458_12 e f⟩
example : tests check_4d9f38e8a458_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十九条（节选）　保护海岸带及毗连区域的山体、河流、海湾、岬角等的自然地理格局，保护沙滩、礁石、沙丘、沙坝、河口等自然地形地貌与景观。
地方治理明确措施的记录
-/
def check_c4af96de9cfd_19 : Rule :=
  ⟨"保护海岸带及毗连区域的山体、河流、海湾、岬角等的自然地理格局，", ["保护"], "沙滩、礁石、沙丘、沙坝、河口等自然地形地貌与景观"⟩
theorem rule_c4af96de9cfd_19 (e : Evidence) (f : String → Fact) :
    ((review check_c4af96de9cfd_19 e).1 = .recorded ↔
      check_c4af96de9cfd_19.verbs ≠ [] ∧ e.scope check_c4af96de9cfd_19.context = .yes ∧
      e.sameSubject check_c4af96de9cfd_19.subject = .yes ∧
      ∀ v ∈ check_c4af96de9cfd_19.verbs, e.measure v check_c4af96de9cfd_19.subject = .yes) ∧
    review check_c4af96de9cfd_19 {e with outcome := f} = ((review check_c4af96de9cfd_19 e).1, f check_c4af96de9cfd_19.subject) :=
  ⟨recorded_iff check_c4af96de9cfd_19 e, outcome_independent check_c4af96de9cfd_19 e f⟩
example : tests check_c4af96de9cfd_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七条（节选）　建立完善和解、调解、行政复议、仲裁、诉讼等途径构成的多元纠纷解决机制，化解物业管理纠纷。
地方治理明确措施的记录
-/
def check_8eaa158c8689_7 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["建立"], "完善和解、调解、行政复议、仲裁、诉讼等途径构成的多元纠纷解决机制"⟩
theorem rule_8eaa158c8689_7 (e : Evidence) (f : String → Fact) :
    ((review check_8eaa158c8689_7 e).1 = .recorded ↔
      check_8eaa158c8689_7.verbs ≠ [] ∧ e.scope check_8eaa158c8689_7.context = .yes ∧
      e.sameSubject check_8eaa158c8689_7.subject = .yes ∧
      ∀ v ∈ check_8eaa158c8689_7.verbs, e.measure v check_8eaa158c8689_7.subject = .yes) ∧
    review check_8eaa158c8689_7 {e with outcome := f} = ((review check_8eaa158c8689_7 e).1, f check_8eaa158c8689_7.subject) :=
  ⟨recorded_iff check_8eaa158c8689_7 e, outcome_independent check_8eaa158c8689_7 e f⟩
example : tests check_8eaa158c8689_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
