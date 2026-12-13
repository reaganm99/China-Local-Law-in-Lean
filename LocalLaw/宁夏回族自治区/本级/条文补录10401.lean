import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第九条（节选）　自治区建立以国家和自治区发展规划为统领，以国土空间规划为基础，以专项规划为支撑的规划体系，充分发挥规划对先行区建设的引领、指导和约束作用。
工作措施与目标分列核对
-/
def check_14ccc0c73646_9 : Rule :=
  ⟨"自治区", ["建立"], "以国家和自治区发展规划为统领，以国土空间规划为基础，以专项规划为支撑的规划体系，充分发挥规划对先行区建设的引领、指导和约束作用"⟩
theorem rule_14ccc0c73646_9 (e : Evidence) (f : String → Fact) :
    ((review check_14ccc0c73646_9 e).1 = .recorded ↔
      check_14ccc0c73646_9.verbs ≠ [] ∧ e.scope check_14ccc0c73646_9.context = .yes ∧
      e.sameSubject check_14ccc0c73646_9.subject = .yes ∧
      ∀ v ∈ check_14ccc0c73646_9.verbs, e.measure v check_14ccc0c73646_9.subject = .yes) ∧
    review check_14ccc0c73646_9 {e with outcome := f} = ((review check_14ccc0c73646_9 e).1, f check_14ccc0c73646_9.subject) :=
  ⟨recorded_iff check_14ccc0c73646_9 e, outcome_independent check_14ccc0c73646_9 e f⟩
example : tests check_14ccc0c73646_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十九条（节选）　各级人民政府实行河长湖长制，加强河湖水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，提升河湖综合功能。
工作措施与目标分列核对
-/
def check_14ccc0c73646_19 : Rule :=
  ⟨"各级人民政府", ["实行"], "河长湖长制，加强河湖水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，提升河湖综合功能"⟩
theorem rule_14ccc0c73646_19 (e : Evidence) (f : String → Fact) :
    ((review check_14ccc0c73646_19 e).1 = .recorded ↔
      check_14ccc0c73646_19.verbs ≠ [] ∧ e.scope check_14ccc0c73646_19.context = .yes ∧
      e.sameSubject check_14ccc0c73646_19.subject = .yes ∧
      ∀ v ∈ check_14ccc0c73646_19.verbs, e.measure v check_14ccc0c73646_19.subject = .yes) ∧
    review check_14ccc0c73646_19 {e with outcome := f} = ((review check_14ccc0c73646_19 e).1, f check_14ccc0c73646_19.subject) :=
  ⟨recorded_iff check_14ccc0c73646_19 e, outcome_independent check_14ccc0c73646_19 e f⟩
example : tests check_14ccc0c73646_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十条（节选）　自治区建立健全促进水、电、气等资源性产品节约集约利用的价格机制，对资源高消耗行业中的限制类项目实行限制性价格政策。
工作措施与目标分列核对
-/
def check_14ccc0c73646_70 : Rule :=
  ⟨"自治区", ["建立"], "健全促进水、电、气等资源性产品节约集约利用的价格机制，对资源高消耗行业中的限制类项目实行限制性价格政策"⟩
theorem rule_14ccc0c73646_70 (e : Evidence) (f : String → Fact) :
    ((review check_14ccc0c73646_70 e).1 = .recorded ↔
      check_14ccc0c73646_70.verbs ≠ [] ∧ e.scope check_14ccc0c73646_70.context = .yes ∧
      e.sameSubject check_14ccc0c73646_70.subject = .yes ∧
      ∀ v ∈ check_14ccc0c73646_70.verbs, e.measure v check_14ccc0c73646_70.subject = .yes) ∧
    review check_14ccc0c73646_70 {e with outcome := f} = ((review check_14ccc0c73646_70 e).1, f check_14ccc0c73646_70.subject) :=
  ⟨recorded_iff check_14ccc0c73646_70 e, outcome_independent check_14ccc0c73646_70 e f⟩
example : tests check_14ccc0c73646_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
