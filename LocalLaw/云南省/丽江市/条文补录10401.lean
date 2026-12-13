import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二十二条（节选）　本市实行生活垃圾分类投放管理责任人（以下简称管理责任人）制度。
工作措施与目标分列核对
-/
def check_8aaffd0a314c_22 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下简称管理责任人）制度"⟩
theorem rule_8aaffd0a314c_22 (e : Evidence) (f : String → Fact) :
    ((review check_8aaffd0a314c_22 e).1 = .recorded ↔
      check_8aaffd0a314c_22.verbs ≠ [] ∧ e.scope check_8aaffd0a314c_22.context = .yes ∧
      e.sameSubject check_8aaffd0a314c_22.subject = .yes ∧
      ∀ v ∈ check_8aaffd0a314c_22.verbs, e.measure v check_8aaffd0a314c_22.subject = .yes) ∧
    review check_8aaffd0a314c_22 {e with outcome := f} = ((review check_8aaffd0a314c_22 e).1, f check_8aaffd0a314c_22.subject) :=
  ⟨recorded_iff check_8aaffd0a314c_22 e, outcome_independent check_8aaffd0a314c_22 e f⟩
example : tests check_8aaffd0a314c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十三条（节选）　市、县（区）人民政府鼓励和支持研发、设计、加工具有民族特色和地方特点的食品、服饰、纪念品、工艺品、文创产品等旅游商品，打造旅游商品品牌，促进旅游商品产业化发展。
两项措施逐项核对
-/
def check_d62a4ddcdbe3_13 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "研发、设计、加工具有民族特色和地方特点的食品、服饰、纪念品、工艺品、文创产品等旅游商品，打造旅游商品品牌，促进旅游商品产业化发展"⟩
theorem rule_d62a4ddcdbe3_13 (e : Evidence) (f : String → Fact) :
    ((review check_d62a4ddcdbe3_13 e).1 = .recorded ↔
      check_d62a4ddcdbe3_13.verbs ≠ [] ∧ e.scope check_d62a4ddcdbe3_13.context = .yes ∧
      e.sameSubject check_d62a4ddcdbe3_13.subject = .yes ∧
      ∀ v ∈ check_d62a4ddcdbe3_13.verbs, e.measure v check_d62a4ddcdbe3_13.subject = .yes) ∧
    review check_d62a4ddcdbe3_13 {e with outcome := f} = ((review check_d62a4ddcdbe3_13 e).1, f check_d62a4ddcdbe3_13.subject) :=
  ⟨recorded_iff check_d62a4ddcdbe3_13 e, outcome_independent check_d62a4ddcdbe3_13 e f⟩
example : tests check_d62a4ddcdbe3_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
