import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第四条（节选）　市、县级城乡环境综合治理办公室组织协调本行政区域内的乡村清洁工作。
工作措施与目标分列核对
-/
def check_d3b3ec594ca7_4 : Rule :=
  ⟨"市、县级城乡环境综合治理办公室", ["组织"], "协调本行政区域内的乡村清洁工作"⟩
theorem rule_d3b3ec594ca7_4 (e : Evidence) (f : String → Fact) :
    ((review check_d3b3ec594ca7_4 e).1 = .recorded ↔
      check_d3b3ec594ca7_4.verbs ≠ [] ∧ e.scope check_d3b3ec594ca7_4.context = .yes ∧
      e.sameSubject check_d3b3ec594ca7_4.subject = .yes ∧
      ∀ v ∈ check_d3b3ec594ca7_4.verbs, e.measure v check_d3b3ec594ca7_4.subject = .yes) ∧
    review check_d3b3ec594ca7_4 {e with outcome := f} = ((review check_d3b3ec594ca7_4 e).1, f check_d3b3ec594ca7_4.subject) :=
  ⟨recorded_iff check_d3b3ec594ca7_4 e, outcome_independent check_d3b3ec594ca7_4 e f⟩
example : tests check_d3b3ec594ca7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十七条（节选）　常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_a86a5b2b49ea_67 : Rule :=
  ⟨"常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_a86a5b2b49ea_67 (e : Evidence) (f : String → Fact) :
    ((review check_a86a5b2b49ea_67 e).1 = .recorded ↔
      check_a86a5b2b49ea_67.verbs ≠ [] ∧ e.scope check_a86a5b2b49ea_67.context = .yes ∧
      e.sameSubject check_a86a5b2b49ea_67.subject = .yes ∧
      ∀ v ∈ check_a86a5b2b49ea_67.verbs, e.measure v check_a86a5b2b49ea_67.subject = .yes) ∧
    review check_a86a5b2b49ea_67 {e with outcome := f} = ((review check_a86a5b2b49ea_67 e).1, f check_a86a5b2b49ea_67.subject) :=
  ⟨recorded_iff check_a86a5b2b49ea_67 e, outcome_independent check_a86a5b2b49ea_67 e f⟩
example : tests check_a86a5b2b49ea_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十三条（节选）　市、县（区）人民政府应当支持政府性融资担保平台扩大业务规模、降低担保费率，通过业务奖补、保费补贴等方式为企业融资提供增信服务，降低企业融资成本。
工作措施与目标分列核对
-/
def check_d43d648e1cc1_13 : Rule :=
  ⟨"市、县（区）人民政府应当", ["支持"], "政府性融资担保平台扩大业务规模、降低担保费率，通过业务奖补、保费补贴等方式为企业融资提供增信服务，降低企业融资成本"⟩
theorem rule_d43d648e1cc1_13 (e : Evidence) (f : String → Fact) :
    ((review check_d43d648e1cc1_13 e).1 = .recorded ↔
      check_d43d648e1cc1_13.verbs ≠ [] ∧ e.scope check_d43d648e1cc1_13.context = .yes ∧
      e.sameSubject check_d43d648e1cc1_13.subject = .yes ∧
      ∀ v ∈ check_d43d648e1cc1_13.verbs, e.measure v check_d43d648e1cc1_13.subject = .yes) ∧
    review check_d43d648e1cc1_13 {e with outcome := f} = ((review check_d43d648e1cc1_13 e).1, f check_d43d648e1cc1_13.subject) :=
  ⟨recorded_iff check_d43d648e1cc1_13 e, outcome_independent check_d43d648e1cc1_13 e f⟩
example : tests check_d43d648e1cc1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
