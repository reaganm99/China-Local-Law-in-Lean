import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第八条（节选）　建立健全在社区、村党组织领导下的小区党支部、居民委员会、村民委员会、业主委员会、业主代表和物业服务企业议事协调机制，加强社区、物业党建联建，统筹推进社区治理和物业管理。
地方行动与政策成效分开记录
-/
def check_d5f2004d02a6_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "在社区、村党组织领导下的小区党支部、居民委员会、村民委员会、业主委员会、业主代表和物业服务企业议事协调机制，加强社区、物业党建联建，统筹推进社区治理和物业管理"⟩
theorem rule_d5f2004d02a6_8 (e : Evidence) (f : String → Fact) :
    ((review check_d5f2004d02a6_8 e).1 = .recorded ↔
      check_d5f2004d02a6_8.verbs ≠ [] ∧ e.scope check_d5f2004d02a6_8.context = .yes ∧
      e.sameSubject check_d5f2004d02a6_8.subject = .yes ∧
      ∀ v ∈ check_d5f2004d02a6_8.verbs, e.measure v check_d5f2004d02a6_8.subject = .yes) ∧
    review check_d5f2004d02a6_8 {e with outcome := f} = ((review check_d5f2004d02a6_8 e).1, f check_d5f2004d02a6_8.subject) :=
  ⟨recorded_iff check_d5f2004d02a6_8 e, outcome_independent check_d5f2004d02a6_8 e f⟩
example : tests check_d5f2004d02a6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十二条（节选）　鼓励金融机构开发、提供有利于居家养老服务健康发展的金融产品和服务，支持开发适合老年人的健康保险、意外伤害保险和护理保险等产品。
地方行动与政策成效分开记录
-/
def check_a25ae08e6792_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构开发、提供有利于居家养老服务健康发展的金融产品和服务，支持开发适合老年人的健康保险、意外伤害保险和护理保险等产品"⟩
theorem rule_a25ae08e6792_32 (e : Evidence) (f : String → Fact) :
    ((review check_a25ae08e6792_32 e).1 = .recorded ↔
      check_a25ae08e6792_32.verbs ≠ [] ∧ e.scope check_a25ae08e6792_32.context = .yes ∧
      e.sameSubject check_a25ae08e6792_32.subject = .yes ∧
      ∀ v ∈ check_a25ae08e6792_32.verbs, e.measure v check_a25ae08e6792_32.subject = .yes) ∧
    review check_a25ae08e6792_32 {e with outcome := f} = ((review check_a25ae08e6792_32 e).1, f check_a25ae08e6792_32.subject) :=
  ⟨recorded_iff check_a25ae08e6792_32 e, outcome_independent check_a25ae08e6792_32 e f⟩
example : tests check_a25ae08e6792_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
