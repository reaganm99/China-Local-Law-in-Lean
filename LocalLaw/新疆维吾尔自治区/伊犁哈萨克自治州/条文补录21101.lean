import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第四十二条（节选）　州、地区、县(市)人民政府（行政公署）鼓励建设特色城市综合体，发展集免税商品、特色产品、酒店宾馆、休闲度假、民俗餐饮和休闲食品于一体的体验式旅游模式。
地方治理明确措施的记录
-/
def check_9fa4ed44f19b_42 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）鼓励建设特色城市综合体，", ["发展"], "集免税商品、特色产品、酒店宾馆、休闲度假、民俗餐饮和休闲食品于一体的体验式旅游模式"⟩
theorem rule_9fa4ed44f19b_42 (e : Evidence) (f : String → Fact) :
    ((review check_9fa4ed44f19b_42 e).1 = .recorded ↔
      check_9fa4ed44f19b_42.verbs ≠ [] ∧ e.scope check_9fa4ed44f19b_42.context = .yes ∧
      e.sameSubject check_9fa4ed44f19b_42.subject = .yes ∧
      ∀ v ∈ check_9fa4ed44f19b_42.verbs, e.measure v check_9fa4ed44f19b_42.subject = .yes) ∧
    review check_9fa4ed44f19b_42 {e with outcome := f} = ((review check_9fa4ed44f19b_42 e).1, f check_9fa4ed44f19b_42.subject) :=
  ⟨recorded_iff check_9fa4ed44f19b_42 e, outcome_independent check_9fa4ed44f19b_42 e f⟩
example : tests check_9fa4ed44f19b_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十九条（节选）　经批准在河道性水库、天然水域取水或者向天然水域排放尾水的水池、水塘的经营者，养殖外来鱼种的应当建立必要的防洪应急设施及网栅保护设施，防止对水域生态系统有危害的养殖品种逃逸。
地方治理明确措施的记录
-/
def check_44a28eeead2a_19 : Rule :=
  ⟨"经批准在河道性水库、天然水域取水或者向天然水域排放尾水的水池、水塘的经营者，养殖外来鱼种的应当", ["建立"], "必要的防洪应急设施及网栅保护设施"⟩
theorem rule_44a28eeead2a_19 (e : Evidence) (f : String → Fact) :
    ((review check_44a28eeead2a_19 e).1 = .recorded ↔
      check_44a28eeead2a_19.verbs ≠ [] ∧ e.scope check_44a28eeead2a_19.context = .yes ∧
      e.sameSubject check_44a28eeead2a_19.subject = .yes ∧
      ∀ v ∈ check_44a28eeead2a_19.verbs, e.measure v check_44a28eeead2a_19.subject = .yes) ∧
    review check_44a28eeead2a_19 {e with outcome := f} = ((review check_44a28eeead2a_19 e).1, f check_44a28eeead2a_19.subject) :=
  ⟨recorded_iff check_44a28eeead2a_19 e, outcome_independent check_44a28eeead2a_19 e f⟩
example : tests check_44a28eeead2a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
