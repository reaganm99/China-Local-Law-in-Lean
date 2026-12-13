import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第六条（节选）　鼓励社会组织和个人以举办养老服务机构、捐赠、捐助、提供志愿服务等方式参与、支持养老服务。
工作措施与目标分列核对
-/
def check_c051385cd0d4_6 : Rule :=
  ⟨"", ["鼓励"], "社会组织和个人以举办养老服务机构、捐赠、捐助、提供志愿服务等方式参与、支持养老服务"⟩
theorem rule_c051385cd0d4_6 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_6 e).1 = .recorded ↔
      check_c051385cd0d4_6.verbs ≠ [] ∧ e.scope check_c051385cd0d4_6.context = .yes ∧
      e.sameSubject check_c051385cd0d4_6.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_6.verbs, e.measure v check_c051385cd0d4_6.subject = .yes) ∧
    review check_c051385cd0d4_6 {e with outcome := f} = ((review check_c051385cd0d4_6 e).1, f check_c051385cd0d4_6.subject) :=
  ⟨recorded_iff check_c051385cd0d4_6 e, outcome_independent check_c051385cd0d4_6 e f⟩
example : tests check_c051385cd0d4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十二条（节选）　支持养老服务机构上门为居家老年人提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务。
工作措施与目标分列核对
-/
def check_c051385cd0d4_22 : Rule :=
  ⟨"", ["支持"], "养老服务机构上门为居家老年人提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务"⟩
theorem rule_c051385cd0d4_22 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_22 e).1 = .recorded ↔
      check_c051385cd0d4_22.verbs ≠ [] ∧ e.scope check_c051385cd0d4_22.context = .yes ∧
      e.sameSubject check_c051385cd0d4_22.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_22.verbs, e.measure v check_c051385cd0d4_22.subject = .yes) ∧
    review check_c051385cd0d4_22 {e with outcome := f} = ((review check_c051385cd0d4_22 e).1, f check_c051385cd0d4_22.subject) :=
  ⟨recorded_iff check_c051385cd0d4_22 e, outcome_independent check_c051385cd0d4_22 e f⟩
example : tests check_c051385cd0d4_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十条（节选）　鼓励养老服务企业连锁化经营、集团化发展，培育各具特色、管理规范、服务标准的龙头企业，加快形成产业链长、覆盖领域广、经济社会效益显著的养老服务产业集群。
工作措施与目标分列核对
-/
def check_c051385cd0d4_40 : Rule :=
  ⟨"", ["鼓励"], "养老服务企业连锁化经营、集团化发展，培育各具特色、管理规范、服务标准的龙头企业，加快形成产业链长、覆盖领域广、经济社会效益显著的养老服务产业集群"⟩
theorem rule_c051385cd0d4_40 (e : Evidence) (f : String → Fact) :
    ((review check_c051385cd0d4_40 e).1 = .recorded ↔
      check_c051385cd0d4_40.verbs ≠ [] ∧ e.scope check_c051385cd0d4_40.context = .yes ∧
      e.sameSubject check_c051385cd0d4_40.subject = .yes ∧
      ∀ v ∈ check_c051385cd0d4_40.verbs, e.measure v check_c051385cd0d4_40.subject = .yes) ∧
    review check_c051385cd0d4_40 {e with outcome := f} = ((review check_c051385cd0d4_40 e).1, f check_c051385cd0d4_40.subject) :=
  ⟨recorded_iff check_c051385cd0d4_40 e, outcome_independent check_c051385cd0d4_40 e f⟩
example : tests check_c051385cd0d4_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
