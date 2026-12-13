import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_cc8a510eee99_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_cc8a510eee99_6 (e : Evidence) (f : String → Fact) :
    ((review check_cc8a510eee99_6 e).1 = .recorded ↔
      check_cc8a510eee99_6.verbs ≠ [] ∧ e.scope check_cc8a510eee99_6.context = .yes ∧
      e.sameSubject check_cc8a510eee99_6.subject = .yes ∧
      ∀ v ∈ check_cc8a510eee99_6.verbs, e.measure v check_cc8a510eee99_6.subject = .yes) ∧
    review check_cc8a510eee99_6 {e with outcome := f} = ((review check_cc8a510eee99_6 e).1, f check_cc8a510eee99_6.subject) :=
  ⟨recorded_iff check_cc8a510eee99_6 e, outcome_independent check_cc8a510eee99_6 e f⟩
example : tests check_cc8a510eee99_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十五条（节选）　本市推进旅游信用体系建设，健全信用记录和信息共享机制，完善信用公示制度、守信联合激励和失信联合惩戒制度。
工作措施与目标分列核对
-/
def check_c2c9a1e27bee_35 : Rule :=
  ⟨"本市", ["推进"], "旅游信用体系建设，健全信用记录和信息共享机制，完善信用公示制度、守信联合激励和失信联合惩戒制度"⟩
theorem rule_c2c9a1e27bee_35 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_35 e).1 = .recorded ↔
      check_c2c9a1e27bee_35.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_35.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_35.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_35.verbs, e.measure v check_c2c9a1e27bee_35.subject = .yes) ∧
    review check_c2c9a1e27bee_35 {e with outcome := f} = ((review check_c2c9a1e27bee_35 e).1, f check_c2c9a1e27bee_35.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_35 e, outcome_independent check_c2c9a1e27bee_35 e f⟩
example : tests check_c2c9a1e27bee_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第五十四条（节选）　本市支持高校培养国际一流旅游城市建设所需的文化旅游、外事外语、商贸营销、体育康养等领域国际化人才，支持有条件的院校培养旅游演艺、文化创意、线上演播、研学培训等新业态新职业人才。
工作措施与目标分列核对
-/
def check_c2c9a1e27bee_54 : Rule :=
  ⟨"本市", ["支持"], "高校培养国际一流旅游城市建设所需的文化旅游、外事外语、商贸营销、体育康养等领域国际化人才，支持有条件的院校培养旅游演艺、文化创意、线上演播、研学培训等新业态新职业人才"⟩
theorem rule_c2c9a1e27bee_54 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_54 e).1 = .recorded ↔
      check_c2c9a1e27bee_54.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_54.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_54.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_54.verbs, e.measure v check_c2c9a1e27bee_54.subject = .yes) ∧
    review check_c2c9a1e27bee_54 {e with outcome := f} = ((review check_c2c9a1e27bee_54 e).1, f check_c2c9a1e27bee_54.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_54 e, outcome_independent check_c2c9a1e27bee_54 e f⟩
example : tests check_c2c9a1e27bee_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
