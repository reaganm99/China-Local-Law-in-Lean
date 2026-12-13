import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十七条（节选）　营业性文化娱乐场所、体育场（馆）、集贸市场和临街门店的经营者应当采取有效措施，使边界噪声值不超过规定的噪声排放标准。
工作措施与目标分列核对
-/
def check_5c10fbd45c80_17 : Rule :=
  ⟨"营业性文化娱乐场所、体育场（馆）、集贸市场和临街门店的经营者应当", ["采取"], "有效措施，使边界噪声值不超过规定的噪声排放标准"⟩
theorem rule_5c10fbd45c80_17 (e : Evidence) (f : String → Fact) :
    ((review check_5c10fbd45c80_17 e).1 = .recorded ↔
      check_5c10fbd45c80_17.verbs ≠ [] ∧ e.scope check_5c10fbd45c80_17.context = .yes ∧
      e.sameSubject check_5c10fbd45c80_17.subject = .yes ∧
      ∀ v ∈ check_5c10fbd45c80_17.verbs, e.measure v check_5c10fbd45c80_17.subject = .yes) ∧
    review check_5c10fbd45c80_17 {e with outcome := f} = ((review check_5c10fbd45c80_17 e).1, f check_5c10fbd45c80_17.subject) :=
  ⟨recorded_iff check_5c10fbd45c80_17 e, outcome_independent check_5c10fbd45c80_17 e f⟩
example : tests check_5c10fbd45c80_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第十八条（节选）　市、区（县）人民政府应当组织商务、文化广电旅游体育等部门建设潮汕菜美食文化城（街），在小公园开埠区等历史文化街区、村镇的保育活化中融入潮汕优秀饮食文化，利用文化节、旅游节、展销会以及乡村旅游等平台展示推广潮汕菜特色品牌。
工作措施与目标分列核对
-/
def check_ec445cf7a004_18 : Rule :=
  ⟨"市、区（县）人民政府应当", ["组织"], "商务、文化广电旅游体育等部门建设潮汕菜美食文化城（街），在小公园开埠区等历史文化街区、村镇的保育活化中融入潮汕优秀饮食文化，利用文化节、旅游节、展销会以及乡村旅游等平台展示推广潮汕菜特色品牌"⟩
theorem rule_ec445cf7a004_18 (e : Evidence) (f : String → Fact) :
    ((review check_ec445cf7a004_18 e).1 = .recorded ↔
      check_ec445cf7a004_18.verbs ≠ [] ∧ e.scope check_ec445cf7a004_18.context = .yes ∧
      e.sameSubject check_ec445cf7a004_18.subject = .yes ∧
      ∀ v ∈ check_ec445cf7a004_18.verbs, e.measure v check_ec445cf7a004_18.subject = .yes) ∧
    review check_ec445cf7a004_18 {e with outcome := f} = ((review check_ec445cf7a004_18 e).1, f check_ec445cf7a004_18.subject) :=
  ⟨recorded_iff check_ec445cf7a004_18 e, outcome_independent check_ec445cf7a004_18 e f⟩
example : tests check_ec445cf7a004_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
