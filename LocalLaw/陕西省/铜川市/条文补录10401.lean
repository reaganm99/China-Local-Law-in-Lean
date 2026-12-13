import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十二条（节选）　鼓励并提倡社会各界向生活垃圾分类工作捐赠财产，并依法给予税收优惠。
两项措施逐项核对
-/
def check_b3e9e3a88205_12 : Rule :=
  ⟨"", ["鼓励", "提倡"], "社会各界向生活垃圾分类工作捐赠财产，并依法给予税收优惠"⟩
theorem rule_b3e9e3a88205_12 (e : Evidence) (f : String → Fact) :
    ((review check_b3e9e3a88205_12 e).1 = .recorded ↔
      check_b3e9e3a88205_12.verbs ≠ [] ∧ e.scope check_b3e9e3a88205_12.context = .yes ∧
      e.sameSubject check_b3e9e3a88205_12.subject = .yes ∧
      ∀ v ∈ check_b3e9e3a88205_12.verbs, e.measure v check_b3e9e3a88205_12.subject = .yes) ∧
    review check_b3e9e3a88205_12 {e with outcome := f} = ((review check_b3e9e3a88205_12 e).1, f check_b3e9e3a88205_12.subject) :=
  ⟨recorded_iff check_b3e9e3a88205_12 e, outcome_independent check_b3e9e3a88205_12 e f⟩
example : tests check_b3e9e3a88205_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织通过学术研究、宣传教育、志愿服务、技术支持，设立公益基金、捐赠等方式参与魏长城保护。
两项措施逐项核对
-/
def check_81a53972a5c9_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织通过学术研究、宣传教育、志愿服务、技术支持，设立公益基金、捐赠等方式参与魏长城保护"⟩
theorem rule_81a53972a5c9_7 (e : Evidence) (f : String → Fact) :
    ((review check_81a53972a5c9_7 e).1 = .recorded ↔
      check_81a53972a5c9_7.verbs ≠ [] ∧ e.scope check_81a53972a5c9_7.context = .yes ∧
      e.sameSubject check_81a53972a5c9_7.subject = .yes ∧
      ∀ v ∈ check_81a53972a5c9_7.verbs, e.measure v check_81a53972a5c9_7.subject = .yes) ∧
    review check_81a53972a5c9_7 {e with outcome := f} = ((review check_81a53972a5c9_7 e).1, f check_81a53972a5c9_7.subject) :=
  ⟨recorded_iff check_81a53972a5c9_7 e, outcome_independent check_81a53972a5c9_7 e f⟩
example : tests check_81a53972a5c9_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
