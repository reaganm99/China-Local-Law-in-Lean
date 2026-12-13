import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第六条（节选）　本市统筹整合优势资源，推动先进制造业产业协同、区域协同，积极融入京津冀协同发展和雄安新区建设国家战略。
工作措施与目标分列核对
-/
def check_d4e44bd3c51c_6 : Rule :=
  ⟨"本市", ["统筹"], "整合优势资源，推动先进制造业产业协同、区域协同，积极融入京津冀协同发展和雄安新区建设国家战略"⟩
theorem rule_d4e44bd3c51c_6 (e : Evidence) (f : String → Fact) :
    ((review check_d4e44bd3c51c_6 e).1 = .recorded ↔
      check_d4e44bd3c51c_6.verbs ≠ [] ∧ e.scope check_d4e44bd3c51c_6.context = .yes ∧
      e.sameSubject check_d4e44bd3c51c_6.subject = .yes ∧
      ∀ v ∈ check_d4e44bd3c51c_6.verbs, e.measure v check_d4e44bd3c51c_6.subject = .yes) ∧
    review check_d4e44bd3c51c_6 {e with outcome := f} = ((review check_d4e44bd3c51c_6 e).1, f check_d4e44bd3c51c_6.subject) :=
  ⟨recorded_iff check_d4e44bd3c51c_6 e, outcome_independent check_d4e44bd3c51c_6 e f⟩
example : tests check_d4e44bd3c51c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十四条（节选）　市、县级人民政府实施品牌提升工程，加强先进制造业品牌建设，发展品牌文化，培育产业、企业、产品品牌，塑造保定市先进制造业品牌形象。
工作措施与目标分列核对
-/
def check_d4e44bd3c51c_14 : Rule :=
  ⟨"市、县级人民政府", ["实施"], "品牌提升工程，加强先进制造业品牌建设，发展品牌文化，培育产业、企业、产品品牌，塑造保定市先进制造业品牌形象"⟩
theorem rule_d4e44bd3c51c_14 (e : Evidence) (f : String → Fact) :
    ((review check_d4e44bd3c51c_14 e).1 = .recorded ↔
      check_d4e44bd3c51c_14.verbs ≠ [] ∧ e.scope check_d4e44bd3c51c_14.context = .yes ∧
      e.sameSubject check_d4e44bd3c51c_14.subject = .yes ∧
      ∀ v ∈ check_d4e44bd3c51c_14.verbs, e.measure v check_d4e44bd3c51c_14.subject = .yes) ∧
    review check_d4e44bd3c51c_14 {e with outcome := f} = ((review check_d4e44bd3c51c_14 e).1, f check_d4e44bd3c51c_14.subject) :=
  ⟨recorded_iff check_d4e44bd3c51c_14 e, outcome_independent check_d4e44bd3c51c_14 e f⟩
example : tests check_d4e44bd3c51c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十八条（节选）　本市加强全民健身对外交流合作，发挥地域优势，推进与北京市、天津市、石家庄市、雄安新区等地在全民健身理论研究、项目开发、业态培育、人才培养、活动举办等方面的区域合作。
工作措施与目标分列核对
-/
def check_1191758c33a3_18 : Rule :=
  ⟨"本市", ["加强"], "全民健身对外交流合作，发挥地域优势，推进与北京市、天津市、石家庄市、雄安新区等地在全民健身理论研究、项目开发、业态培育、人才培养、活动举办等方面的区域合作"⟩
theorem rule_1191758c33a3_18 (e : Evidence) (f : String → Fact) :
    ((review check_1191758c33a3_18 e).1 = .recorded ↔
      check_1191758c33a3_18.verbs ≠ [] ∧ e.scope check_1191758c33a3_18.context = .yes ∧
      e.sameSubject check_1191758c33a3_18.subject = .yes ∧
      ∀ v ∈ check_1191758c33a3_18.verbs, e.measure v check_1191758c33a3_18.subject = .yes) ∧
    review check_1191758c33a3_18 {e with outcome := f} = ((review check_1191758c33a3_18 e).1, f check_1191758c33a3_18.subject) :=
  ⟨recorded_iff check_1191758c33a3_18 e, outcome_independent check_1191758c33a3_18 e f⟩
example : tests check_1191758c33a3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十二条（节选）　本市实行大气污染防治网格化监管。
工作措施与目标分列核对
-/
def check_a1c784951de7_12 : Rule :=
  ⟨"本市", ["实行"], "大气污染防治网格化监管"⟩
theorem rule_a1c784951de7_12 (e : Evidence) (f : String → Fact) :
    ((review check_a1c784951de7_12 e).1 = .recorded ↔
      check_a1c784951de7_12.verbs ≠ [] ∧ e.scope check_a1c784951de7_12.context = .yes ∧
      e.sameSubject check_a1c784951de7_12.subject = .yes ∧
      ∀ v ∈ check_a1c784951de7_12.verbs, e.measure v check_a1c784951de7_12.subject = .yes) ∧
    review check_a1c784951de7_12 {e with outcome := f} = ((review check_a1c784951de7_12 e).1, f check_a1c784951de7_12.subject) :=
  ⟨recorded_iff check_a1c784951de7_12 e, outcome_independent check_a1c784951de7_12 e f⟩
example : tests check_a1c784951de7_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
