import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三条（节选）　养老服务坚持政府主导、社会参与、市场调节、统筹发展、保障基本、普惠多样的原则，健全以居家为基础、社区为依托、机构充分发展、医养相结合的养老服务体系。
制度和政策行动的记录与成效分核
-/
def check_05e5cb713eb2_3 : Rule :=
  ⟨"养老服务", ["坚持"], "政府主导、社会参与、市场调节、统筹发展、保障基本、普惠多样的原则，健全以居家为基础、社区为依托、机构充分发展、医养相结合的养老服务体系"⟩
theorem rule_05e5cb713eb2_3 (e : Evidence) (f : String → Fact) :
    ((review check_05e5cb713eb2_3 e).1 = .recorded ↔
      check_05e5cb713eb2_3.verbs ≠ [] ∧ e.scope check_05e5cb713eb2_3.context = .yes ∧
      e.sameSubject check_05e5cb713eb2_3.subject = .yes ∧
      ∀ v ∈ check_05e5cb713eb2_3.verbs, e.measure v check_05e5cb713eb2_3.subject = .yes) ∧
    review check_05e5cb713eb2_3 {e with outcome := f} = ((review check_05e5cb713eb2_3 e).1, f check_05e5cb713eb2_3.subject) :=
  ⟨recorded_iff check_05e5cb713eb2_3 e, outcome_independent check_05e5cb713eb2_3 e f⟩
example : tests check_05e5cb713eb2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第三条（节选）　网格化服务管理工作坚持党委领导、政府主导、部门共管、社会协同、公众参与、法治保障的原则。
制度和政策行动的记录与成效分核
-/
def check_618d67787c0f_3 : Rule :=
  ⟨"网格化服务管理工作", ["坚持"], "党委领导、政府主导、部门共管、社会协同、公众参与、法治保障的原则"⟩
theorem rule_618d67787c0f_3 (e : Evidence) (f : String → Fact) :
    ((review check_618d67787c0f_3 e).1 = .recorded ↔
      check_618d67787c0f_3.verbs ≠ [] ∧ e.scope check_618d67787c0f_3.context = .yes ∧
      e.sameSubject check_618d67787c0f_3.subject = .yes ∧
      ∀ v ∈ check_618d67787c0f_3.verbs, e.measure v check_618d67787c0f_3.subject = .yes) ∧
    review check_618d67787c0f_3 {e with outcome := f} = ((review check_618d67787c0f_3 e).1, f check_618d67787c0f_3.subject) :=
  ⟨recorded_iff check_618d67787c0f_3 e, outcome_independent check_618d67787c0f_3 e f⟩
example : tests check_618d67787c0f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十九条（节选）　人民检察院依法开展刑事和解工作，健全检调对接制度，完善参与化解纠纷工作机制，引导当事人选择适宜的途径解决纠纷。
制度和政策行动的记录与成效分核
-/
def check_4a84919ae7a7_39 : Rule :=
  ⟨"人民检察院依法", ["开展"], "刑事和解工作，健全检调对接制度，完善参与化解纠纷工作机制，引导当事人选择适宜的途径解决纠纷"⟩
theorem rule_4a84919ae7a7_39 (e : Evidence) (f : String → Fact) :
    ((review check_4a84919ae7a7_39 e).1 = .recorded ↔
      check_4a84919ae7a7_39.verbs ≠ [] ∧ e.scope check_4a84919ae7a7_39.context = .yes ∧
      e.sameSubject check_4a84919ae7a7_39.subject = .yes ∧
      ∀ v ∈ check_4a84919ae7a7_39.verbs, e.measure v check_4a84919ae7a7_39.subject = .yes) ∧
    review check_4a84919ae7a7_39 {e with outcome := f} = ((review check_4a84919ae7a7_39 e).1, f check_4a84919ae7a7_39.subject) :=
  ⟨recorded_iff check_4a84919ae7a7_39 e, outcome_independent check_4a84919ae7a7_39 e f⟩
example : tests check_4a84919ae7a7_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第四条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、社会共同参与、各方协同配合的工作机制，遵循以人为本、共建共享、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_d9f392250866_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、社会共同参与、各方协同配合的工作机制，遵循以人为本、共建共享、教育与处罚相结合的原则"⟩
theorem rule_d9f392250866_4 (e : Evidence) (f : String → Fact) :
    ((review check_d9f392250866_4 e).1 = .recorded ↔
      check_d9f392250866_4.verbs ≠ [] ∧ e.scope check_d9f392250866_4.context = .yes ∧
      e.sameSubject check_d9f392250866_4.subject = .yes ∧
      ∀ v ∈ check_d9f392250866_4.verbs, e.measure v check_d9f392250866_4.subject = .yes) ∧
    review check_d9f392250866_4 {e with outcome := f} = ((review check_d9f392250866_4 e).1, f check_d9f392250866_4.subject) :=
  ⟨recorded_iff check_d9f392250866_4 e, outcome_independent check_d9f392250866_4 e f⟩
example : tests check_d9f392250866_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
