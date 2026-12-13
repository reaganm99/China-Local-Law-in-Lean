import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第八条（节选）　市和区人民政府采取措施，鼓励、支持和指导社会工作服务机构等社会组织参与预防未成年人犯罪相关工作，并加强监督。
地方行动与政策成效分开记录
-/
def check_7748fcb17c58_8 : Rule :=
  ⟨"市和区人民政府", ["采取"], "措施，鼓励、支持和指导社会工作服务机构等社会组织参与预防未成年人犯罪相关工作，并加强监督"⟩
theorem rule_7748fcb17c58_8 (e : Evidence) (f : String → Fact) :
    ((review check_7748fcb17c58_8 e).1 = .recorded ↔
      check_7748fcb17c58_8.verbs ≠ [] ∧ e.scope check_7748fcb17c58_8.context = .yes ∧
      e.sameSubject check_7748fcb17c58_8.subject = .yes ∧
      ∀ v ∈ check_7748fcb17c58_8.verbs, e.measure v check_7748fcb17c58_8.subject = .yes) ∧
    review check_7748fcb17c58_8 {e with outcome := f} = ((review check_7748fcb17c58_8 e).1, f check_7748fcb17c58_8.subject) :=
  ⟨recorded_iff check_7748fcb17c58_8 e, outcome_independent check_7748fcb17c58_8 e f⟩
example : tests check_7748fcb17c58_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十条（节选）　本市鼓励和支持预防未成年人犯罪相关学科建设、专业设置、人才培养及科学研究，支持开展预防未成年人犯罪的国际交流与合作。
同一事项的两项地方行动记录
-/
def check_7748fcb17c58_10 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "预防未成年人犯罪相关学科建设、专业设置、人才培养及科学研究，支持开展预防未成年人犯罪的国际交流与合作"⟩
theorem rule_7748fcb17c58_10 (e : Evidence) (f : String → Fact) :
    ((review check_7748fcb17c58_10 e).1 = .recorded ↔
      check_7748fcb17c58_10.verbs ≠ [] ∧ e.scope check_7748fcb17c58_10.context = .yes ∧
      e.sameSubject check_7748fcb17c58_10.subject = .yes ∧
      ∀ v ∈ check_7748fcb17c58_10.verbs, e.measure v check_7748fcb17c58_10.subject = .yes) ∧
    review check_7748fcb17c58_10 {e with outcome := f} = ((review check_7748fcb17c58_10 e).1, f check_7748fcb17c58_10.subject) :=
  ⟨recorded_iff check_7748fcb17c58_10 e, outcome_independent check_7748fcb17c58_10 e f⟩
example : tests check_7748fcb17c58_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十一条（节选）　本市加强港口危险货物安全管理，强化安全风险分级管控和隐患排查治理双重预防机制建设，加强源头和过程管控，强化和落实危险货物港口建设项目的建设单位和港口经营人安全生产主体责任。
地方行动与政策成效分开记录
-/
def check_82fe368a224f_31 : Rule :=
  ⟨"本市", ["加强"], "港口危险货物安全管理，强化安全风险分级管控和隐患排查治理双重预防机制建设，加强源头和过程管控，强化和落实危险货物港口建设项目的建设单位和港口经营人安全生产主体责任"⟩
theorem rule_82fe368a224f_31 (e : Evidence) (f : String → Fact) :
    ((review check_82fe368a224f_31 e).1 = .recorded ↔
      check_82fe368a224f_31.verbs ≠ [] ∧ e.scope check_82fe368a224f_31.context = .yes ∧
      e.sameSubject check_82fe368a224f_31.subject = .yes ∧
      ∀ v ∈ check_82fe368a224f_31.verbs, e.measure v check_82fe368a224f_31.subject = .yes) ∧
    review check_82fe368a224f_31 {e with outcome := f} = ((review check_82fe368a224f_31 e).1, f check_82fe368a224f_31.subject) :=
  ⟨recorded_iff check_82fe368a224f_31 e, outcome_independent check_82fe368a224f_31 e f⟩
example : tests check_82fe368a224f_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十条（节选）　推进先进制造业和生产性服务业深度融合发展，大力发展现代服务业。
地方行动与政策成效分开记录
-/
def check_3cc4e70e5bb8_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "先进制造业和生产性服务业深度融合发展，大力发展现代服务业"⟩
theorem rule_3cc4e70e5bb8_20 (e : Evidence) (f : String → Fact) :
    ((review check_3cc4e70e5bb8_20 e).1 = .recorded ↔
      check_3cc4e70e5bb8_20.verbs ≠ [] ∧ e.scope check_3cc4e70e5bb8_20.context = .yes ∧
      e.sameSubject check_3cc4e70e5bb8_20.subject = .yes ∧
      ∀ v ∈ check_3cc4e70e5bb8_20.verbs, e.measure v check_3cc4e70e5bb8_20.subject = .yes) ∧
    review check_3cc4e70e5bb8_20 {e with outcome := f} = ((review check_3cc4e70e5bb8_20 e).1, f check_3cc4e70e5bb8_20.subject) :=
  ⟨recorded_iff check_3cc4e70e5bb8_20 e, outcome_independent check_3cc4e70e5bb8_20 e f⟩
example : tests check_3cc4e70e5bb8_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
