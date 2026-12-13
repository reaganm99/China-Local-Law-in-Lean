import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第四十八条（节选）　推动建立长期护理保险制度，探索建立互助共济、责任共担的多渠道筹资机制，解决符合条件的失能老年人的医疗护理保障需求，综合考虑经济发展水平、资金筹集能力和保障需要等因素，逐步扩大长期护理保险参保人员范围和保障范围。
地方行动与政策成效分开记录
-/
def check_cb2e96c044b7_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立长期护理保险制度，探索建立互助共济、责任共担的多渠道筹资机制，解决符合条件的失能老年人的医疗护理保障需求，综合考虑经济发展水平、资金筹集能力和保障需要等因素，逐步扩大长期护理保险参保人员范围和保障范围"⟩
theorem rule_cb2e96c044b7_48 (e : Evidence) (f : String → Fact) :
    ((review check_cb2e96c044b7_48 e).1 = .recorded ↔
      check_cb2e96c044b7_48.verbs ≠ [] ∧ e.scope check_cb2e96c044b7_48.context = .yes ∧
      e.sameSubject check_cb2e96c044b7_48.subject = .yes ∧
      ∀ v ∈ check_cb2e96c044b7_48.verbs, e.measure v check_cb2e96c044b7_48.subject = .yes) ∧
    review check_cb2e96c044b7_48 {e with outcome := f} = ((review check_cb2e96c044b7_48 e).1, f check_cb2e96c044b7_48.subject) :=
  ⟨recorded_iff check_cb2e96c044b7_48 e, outcome_independent check_cb2e96c044b7_48 e f⟩
example : tests check_cb2e96c044b7_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十二条（节选）　推动养老产品生产企业科技创新，围绕养老产业创新的关键问题和共性问题，开展基础研究、产品开发、标准化等方面的合作，扶持和孵化养老产品高新技术企业，培育养老产业龙头企业、打造养老产业知名品牌，依法加强养老产业企业的商标和品牌保护，提升养老产业的核心竞争力。
地方行动与政策成效分开记录
-/
def check_cb2e96c044b7_62 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "养老产品生产企业科技创新，围绕养老产业创新的关键问题和共性问题，开展基础研究、产品开发、标准化等方面的合作，扶持和孵化养老产品高新技术企业，培育养老产业龙头企业、打造养老产业知名品牌，依法加强养老产业企业的商标和品牌保护，提升养老产业的核心竞争力"⟩
theorem rule_cb2e96c044b7_62 (e : Evidence) (f : String → Fact) :
    ((review check_cb2e96c044b7_62 e).1 = .recorded ↔
      check_cb2e96c044b7_62.verbs ≠ [] ∧ e.scope check_cb2e96c044b7_62.context = .yes ∧
      e.sameSubject check_cb2e96c044b7_62.subject = .yes ∧
      ∀ v ∈ check_cb2e96c044b7_62.verbs, e.measure v check_cb2e96c044b7_62.subject = .yes) ∧
    review check_cb2e96c044b7_62 {e with outcome := f} = ((review check_cb2e96c044b7_62 e).1, f check_cb2e96c044b7_62.subject) :=
  ⟨recorded_iff check_cb2e96c044b7_62 e, outcome_independent check_cb2e96c044b7_62 e f⟩
example : tests check_cb2e96c044b7_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十四条（节选）　深化粤港澳大湾区养老服务合作，鼓励和引导本市养老服务组织探索跨区域的养老服务设施建设、管理、技术研究、服务技能、人才培养、养老产品开发生产等领域合作。
地方行动与政策成效分开记录
-/
def check_cb2e96c044b7_64 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "粤港澳大湾区养老服务合作，鼓励和引导本市养老服务组织探索跨区域的养老服务设施建设、管理、技术研究、服务技能、人才培养、养老产品开发生产等领域合作"⟩
theorem rule_cb2e96c044b7_64 (e : Evidence) (f : String → Fact) :
    ((review check_cb2e96c044b7_64 e).1 = .recorded ↔
      check_cb2e96c044b7_64.verbs ≠ [] ∧ e.scope check_cb2e96c044b7_64.context = .yes ∧
      e.sameSubject check_cb2e96c044b7_64.subject = .yes ∧
      ∀ v ∈ check_cb2e96c044b7_64.verbs, e.measure v check_cb2e96c044b7_64.subject = .yes) ∧
    review check_cb2e96c044b7_64 {e with outcome := f} = ((review check_cb2e96c044b7_64 e).1, f check_cb2e96c044b7_64.subject) :=
  ⟨recorded_iff check_cb2e96c044b7_64 e, outcome_independent check_cb2e96c044b7_64 e f⟩
example : tests check_cb2e96c044b7_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第八条（节选）　鼓励市场开办者或者市场服务管理机构聘用具备一级注册消防工程师资格或者相关同等专业技术职务的人员，担任本批发市场的消防安全管理人。
地方行动与政策成效分开记录
-/
def check_19ca93178b8b_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "市场开办者或者市场服务管理机构聘用具备一级注册消防工程师资格或者相关同等专业技术职务的人员，担任本批发市场的消防安全管理人"⟩
theorem rule_19ca93178b8b_8 (e : Evidence) (f : String → Fact) :
    ((review check_19ca93178b8b_8 e).1 = .recorded ↔
      check_19ca93178b8b_8.verbs ≠ [] ∧ e.scope check_19ca93178b8b_8.context = .yes ∧
      e.sameSubject check_19ca93178b8b_8.subject = .yes ∧
      ∀ v ∈ check_19ca93178b8b_8.verbs, e.measure v check_19ca93178b8b_8.subject = .yes) ∧
    review check_19ca93178b8b_8 {e with outcome := f} = ((review check_19ca93178b8b_8 e).1, f check_19ca93178b8b_8.subject) :=
  ⟨recorded_iff check_19ca93178b8b_8 e, outcome_independent check_19ca93178b8b_8 e f⟩
example : tests check_19ca93178b8b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第六条（节选）　建立市、区人民政府的生态（水）环境保护议事协调机制，统筹协调本行政区域内河涌水污染防治的重大事项。
地方行动与政策成效分开记录
-/
def check_a0cb29cc9591_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、区人民政府的生态（水）环境保护议事协调机制，统筹协调本行政区域内河涌水污染防治的重大事项"⟩
theorem rule_a0cb29cc9591_6 (e : Evidence) (f : String → Fact) :
    ((review check_a0cb29cc9591_6 e).1 = .recorded ↔
      check_a0cb29cc9591_6.verbs ≠ [] ∧ e.scope check_a0cb29cc9591_6.context = .yes ∧
      e.sameSubject check_a0cb29cc9591_6.subject = .yes ∧
      ∀ v ∈ check_a0cb29cc9591_6.verbs, e.measure v check_a0cb29cc9591_6.subject = .yes) ∧
    review check_a0cb29cc9591_6 {e with outcome := f} = ((review check_a0cb29cc9591_6 e).1, f check_a0cb29cc9591_6.subject) :=
  ⟨recorded_iff check_a0cb29cc9591_6 e, outcome_independent check_a0cb29cc9591_6 e f⟩
example : tests check_a0cb29cc9591_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
