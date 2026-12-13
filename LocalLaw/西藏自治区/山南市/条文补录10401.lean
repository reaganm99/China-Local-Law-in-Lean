import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十八条（节选）　市、县（区、市）人民政府鼓励合理利用乡村自然资源和传统村落，发挥乡村山水生态、民居民风民俗、美食等特色资源优势，开展田园观光、休闲健身、农事体验等乡村文化旅游活动，因地制宜推动乡村旅游特色化、品质化、差异化发展。
工作措施与目标分列核对
-/
def check_1e7beb315855_18 : Rule :=
  ⟨"市、县（区、市）人民政府", ["鼓励"], "合理利用乡村自然资源和传统村落，发挥乡村山水生态、民居民风民俗、美食等特色资源优势，开展田园观光、休闲健身、农事体验等乡村文化旅游活动，因地制宜推动乡村旅游特色化、品质化、差异化发展"⟩
theorem rule_1e7beb315855_18 (e : Evidence) (f : String → Fact) :
    ((review check_1e7beb315855_18 e).1 = .recorded ↔
      check_1e7beb315855_18.verbs ≠ [] ∧ e.scope check_1e7beb315855_18.context = .yes ∧
      e.sameSubject check_1e7beb315855_18.subject = .yes ∧
      ∀ v ∈ check_1e7beb315855_18.verbs, e.measure v check_1e7beb315855_18.subject = .yes) ∧
    review check_1e7beb315855_18 {e with outcome := f} = ((review check_1e7beb315855_18 e).1, f check_1e7beb315855_18.subject) :=
  ⟨recorded_iff check_1e7beb315855_18 e, outcome_independent check_1e7beb315855_18 e f⟩
example : tests check_1e7beb315855_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十三条（节选）　市、县（区、市）人民政府支持在有条件的城镇广场、商业街区等设立夜市，培育夜购、夜宴、夜游、夜演等夜间消费新业态，打造夜间文化旅游消费集聚区。
工作措施与目标分列核对
-/
def check_1e7beb315855_23 : Rule :=
  ⟨"市、县（区、市）人民政府", ["支持"], "在有条件的城镇广场、商业街区等设立夜市，培育夜购、夜宴、夜游、夜演等夜间消费新业态，打造夜间文化旅游消费集聚区"⟩
theorem rule_1e7beb315855_23 (e : Evidence) (f : String → Fact) :
    ((review check_1e7beb315855_23 e).1 = .recorded ↔
      check_1e7beb315855_23.verbs ≠ [] ∧ e.scope check_1e7beb315855_23.context = .yes ∧
      e.sameSubject check_1e7beb315855_23.subject = .yes ∧
      ∀ v ∈ check_1e7beb315855_23.verbs, e.measure v check_1e7beb315855_23.subject = .yes) ∧
    review check_1e7beb315855_23 {e with outcome := f} = ((review check_1e7beb315855_23 e).1, f check_1e7beb315855_23.subject) :=
  ⟨recorded_iff check_1e7beb315855_23 e, outcome_independent check_1e7beb315855_23 e f⟩
example : tests check_1e7beb315855_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十七条（节选）　市、县人民政府以及宣传、文化、旅游、交通行政等主管部门，采取有效措施，保护羊卓雍错生态环境，鼓励和引导游客文明旅游。
工作措施与目标分列核对
-/
def check_0a781e34c219_27 : Rule :=
  ⟨"市、县人民政府以及宣传、文化、旅游、交通行政等主管部门，", ["采取"], "有效措施，保护羊卓雍错生态环境，鼓励和引导游客文明旅游"⟩
theorem rule_0a781e34c219_27 (e : Evidence) (f : String → Fact) :
    ((review check_0a781e34c219_27 e).1 = .recorded ↔
      check_0a781e34c219_27.verbs ≠ [] ∧ e.scope check_0a781e34c219_27.context = .yes ∧
      e.sameSubject check_0a781e34c219_27.subject = .yes ∧
      ∀ v ∈ check_0a781e34c219_27.verbs, e.measure v check_0a781e34c219_27.subject = .yes) ∧
    review check_0a781e34c219_27 {e with outcome := f} = ((review check_0a781e34c219_27 e).1, f check_0a781e34c219_27.subject) :=
  ⟨recorded_iff check_0a781e34c219_27 e, outcome_independent check_0a781e34c219_27 e f⟩
example : tests check_0a781e34c219_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
