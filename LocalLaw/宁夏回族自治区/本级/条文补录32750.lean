import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十八条（节选）　自治区人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
地方措施的行为与目标分别核实
-/
def check_0d2d23e4876d_38 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会", ["坚持"], "科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_0d2d23e4876d_38 (e : Evidence) (f : String → Fact) :
    ((review check_0d2d23e4876d_38 e).1 = .recorded ↔
      check_0d2d23e4876d_38.verbs ≠ [] ∧ e.scope check_0d2d23e4876d_38.context = .yes ∧
      e.sameSubject check_0d2d23e4876d_38.subject = .yes ∧
      ∀ v ∈ check_0d2d23e4876d_38.verbs, e.measure v check_0d2d23e4876d_38.subject = .yes) ∧
    review check_0d2d23e4876d_38 {e with outcome := f} = ((review check_0d2d23e4876d_38 e).1, f check_0d2d23e4876d_38.subject) :=
  ⟨recorded_iff check_0d2d23e4876d_38 e, outcome_independent check_0d2d23e4876d_38 e f⟩
example : tests check_0d2d23e4876d_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第七条（节选）　依法成立的旅游行业组织实行自律管理，引导会员诚信经营，维护旅游市场公平竞争秩序和会员的合法权益。
地方措施的行为与目标分别核实
-/
def check_19da1a6ddcf5_7 : Rule :=
  ⟨"依法成立的旅游行业组织", ["实行"], "自律管理，引导会员诚信经营，维护旅游市场公平竞争秩序和会员的合法权益"⟩
theorem rule_19da1a6ddcf5_7 (e : Evidence) (f : String → Fact) :
    ((review check_19da1a6ddcf5_7 e).1 = .recorded ↔
      check_19da1a6ddcf5_7.verbs ≠ [] ∧ e.scope check_19da1a6ddcf5_7.context = .yes ∧
      e.sameSubject check_19da1a6ddcf5_7.subject = .yes ∧
      ∀ v ∈ check_19da1a6ddcf5_7.verbs, e.measure v check_19da1a6ddcf5_7.subject = .yes) ∧
    review check_19da1a6ddcf5_7 {e with outcome := f} = ((review check_19da1a6ddcf5_7 e).1, f check_19da1a6ddcf5_7.subject) :=
  ⟨recorded_iff check_19da1a6ddcf5_7 e, outcome_independent check_19da1a6ddcf5_7 e f⟩
example : tests check_19da1a6ddcf5_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第二十四条（节选）　鼓励自然人、法人和其他组织采取独资、参股、合作、合资等形式投资开发旅游资源、建设旅游项目和设施，经营旅游业务。
地方措施的行为与目标分别核实
-/
def check_19da1a6ddcf5_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自然人、法人和其他组织采取独资、参股、合作、合资等形式投资开发旅游资源、建设旅游项目和设施，经营旅游业务"⟩
theorem rule_19da1a6ddcf5_24 (e : Evidence) (f : String → Fact) :
    ((review check_19da1a6ddcf5_24 e).1 = .recorded ↔
      check_19da1a6ddcf5_24.verbs ≠ [] ∧ e.scope check_19da1a6ddcf5_24.context = .yes ∧
      e.sameSubject check_19da1a6ddcf5_24.subject = .yes ∧
      ∀ v ∈ check_19da1a6ddcf5_24.verbs, e.measure v check_19da1a6ddcf5_24.subject = .yes) ∧
    review check_19da1a6ddcf5_24 {e with outcome := f} = ((review check_19da1a6ddcf5_24 e).1, f check_19da1a6ddcf5_24.subject) :=
  ⟨recorded_iff check_19da1a6ddcf5_24 e, outcome_independent check_19da1a6ddcf5_24 e f⟩
example : tests check_19da1a6ddcf5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
