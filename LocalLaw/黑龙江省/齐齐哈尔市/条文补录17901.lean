import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第六条（节选）　再生资源行业协会是非营利性社会组织，按照章程实行自律性管理，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，接受有关管理部门的监督和指导。
制度和政策行动的记录与成效分核
-/
def check_e06515dc428c_6 : Rule :=
  ⟨"再生资源行业协会是非营利性社会组织，按照章程", ["实行"], "自律性管理，依法制定并督促会员遵守行业规范，维护行业利益和会员合法权益，接受有关管理部门的监督和指导"⟩
theorem rule_e06515dc428c_6 (e : Evidence) (f : String → Fact) :
    ((review check_e06515dc428c_6 e).1 = .recorded ↔
      check_e06515dc428c_6.verbs ≠ [] ∧ e.scope check_e06515dc428c_6.context = .yes ∧
      e.sameSubject check_e06515dc428c_6.subject = .yes ∧
      ∀ v ∈ check_e06515dc428c_6.verbs, e.measure v check_e06515dc428c_6.subject = .yes) ∧
    review check_e06515dc428c_6 {e with outcome := f} = ((review check_e06515dc428c_6 e).1, f check_e06515dc428c_6.subject) :=
  ⟨recorded_iff check_e06515dc428c_6 e, outcome_independent check_e06515dc428c_6 e f⟩
example : tests check_e06515dc428c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三条（节选）　梅里斯达斡尔族区可根据本地的情况和特点，在不违背宪法和法律的原则下，制定具体政策和措施，加速发展本地区经济和社会事业。
制度和政策行动的记录与成效分核
-/
def check_9ebc8a4e6165_3 : Rule :=
  ⟨"梅里斯达斡尔族区可根据本地的情况和特点，在不违背宪法和法律的原则下，", ["制定"], "具体政策和措施，加速发展本地区经济和社会事业"⟩
theorem rule_9ebc8a4e6165_3 (e : Evidence) (f : String → Fact) :
    ((review check_9ebc8a4e6165_3 e).1 = .recorded ↔
      check_9ebc8a4e6165_3.verbs ≠ [] ∧ e.scope check_9ebc8a4e6165_3.context = .yes ∧
      e.sameSubject check_9ebc8a4e6165_3.subject = .yes ∧
      ∀ v ∈ check_9ebc8a4e6165_3.verbs, e.measure v check_9ebc8a4e6165_3.subject = .yes) ∧
    review check_9ebc8a4e6165_3 {e with outcome := f} = ((review check_9ebc8a4e6165_3 e).1, f check_9ebc8a4e6165_3.subject) :=
  ⟨recorded_iff check_9ebc8a4e6165_3 e, outcome_independent check_9ebc8a4e6165_3 e f⟩
example : tests check_9ebc8a4e6165_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第三条（节选）　本市对养犬实行严格限制，严格管理，禁限结合，总量控制的原则。
制度和政策行动的记录与成效分核
-/
def check_4db21f02bdcc_3 : Rule :=
  ⟨"本市对养犬", ["实行"], "严格限制，严格管理，禁限结合，总量控制的原则"⟩
theorem rule_4db21f02bdcc_3 (e : Evidence) (f : String → Fact) :
    ((review check_4db21f02bdcc_3 e).1 = .recorded ↔
      check_4db21f02bdcc_3.verbs ≠ [] ∧ e.scope check_4db21f02bdcc_3.context = .yes ∧
      e.sameSubject check_4db21f02bdcc_3.subject = .yes ∧
      ∀ v ∈ check_4db21f02bdcc_3.verbs, e.measure v check_4db21f02bdcc_3.subject = .yes) ∧
    review check_4db21f02bdcc_3 {e with outcome := f} = ((review check_4db21f02bdcc_3 e).1, f check_4db21f02bdcc_3.subject) :=
  ⟨recorded_iff check_4db21f02bdcc_3 e, outcome_independent check_4db21f02bdcc_3 e f⟩
example : tests check_4db21f02bdcc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
