import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十六条（节选）　市、县（市、区）人民政府以及有关部门应当建立信息共享和执法协作机制，严格规范公正文明执法。
工作措施与目标分列核对
-/
def check_1ad5a704dfeb_26 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门应当", ["建立"], "信息共享和执法协作机制，严格规范公正文明执法"⟩
theorem rule_1ad5a704dfeb_26 (e : Evidence) (f : String → Fact) :
    ((review check_1ad5a704dfeb_26 e).1 = .recorded ↔
      check_1ad5a704dfeb_26.verbs ≠ [] ∧ e.scope check_1ad5a704dfeb_26.context = .yes ∧
      e.sameSubject check_1ad5a704dfeb_26.subject = .yes ∧
      ∀ v ∈ check_1ad5a704dfeb_26.verbs, e.measure v check_1ad5a704dfeb_26.subject = .yes) ∧
    review check_1ad5a704dfeb_26 {e with outcome := f} = ((review check_1ad5a704dfeb_26 e).1, f check_1ad5a704dfeb_26.subject) :=
  ⟨recorded_iff check_1ad5a704dfeb_26 e, outcome_independent check_1ad5a704dfeb_26 e f⟩
example : tests check_1ad5a704dfeb_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第十一条（节选）　鼓励种子生产经营者、受托人、制种户依法自愿成立种子行业协会，发挥协调、服务、维权和自律作用，做好会员管理、服务和技术培训，引导、规范种子生产秩序。
工作措施与目标分列核对
-/
def check_a9d9939181bd_11 : Rule :=
  ⟨"", ["鼓励"], "种子生产经营者、受托人、制种户依法自愿成立种子行业协会，发挥协调、服务、维权和自律作用，做好会员管理、服务和技术培训，引导、规范种子生产秩序"⟩
theorem rule_a9d9939181bd_11 (e : Evidence) (f : String → Fact) :
    ((review check_a9d9939181bd_11 e).1 = .recorded ↔
      check_a9d9939181bd_11.verbs ≠ [] ∧ e.scope check_a9d9939181bd_11.context = .yes ∧
      e.sameSubject check_a9d9939181bd_11.subject = .yes ∧
      ∀ v ∈ check_a9d9939181bd_11.verbs, e.measure v check_a9d9939181bd_11.subject = .yes) ∧
    review check_a9d9939181bd_11 {e with outcome := f} = ((review check_a9d9939181bd_11 e).1, f check_a9d9939181bd_11.subject) :=
  ⟨recorded_iff check_a9d9939181bd_11 e, outcome_independent check_a9d9939181bd_11 e f⟩
example : tests check_a9d9939181bd_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
