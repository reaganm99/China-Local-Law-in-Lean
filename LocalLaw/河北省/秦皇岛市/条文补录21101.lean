import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十六条（节选）　山海关古城的经营业态以有利于传承历史文化和发展具有本地特色的餐饮、文化旅游产业为主导，鼓励开发和推广古城传统美食、传统手工艺品，发展文化创意产业、特色民宿，设立特色主题博物馆、艺术馆、文化研究基地，组织开展传统节庆、特色旅游、文化年以及其他有利于古城保护和历史文化传承、传播的活动。
鼓励和支持措施的记录
-/
def check_0dc296fb761a_26 : Rule :=
  ⟨"山海关古城的经营业态以有利于传承历史文化和发展具有本地特色的餐饮、文化旅游产业为主导，", ["鼓励"], "开发和推广古城传统美食、传统手工艺品"⟩
theorem rule_0dc296fb761a_26 (e : Evidence) (f : String → Fact) :
    ((review check_0dc296fb761a_26 e).1 = .recorded ↔
      check_0dc296fb761a_26.verbs ≠ [] ∧ e.scope check_0dc296fb761a_26.context = .yes ∧
      e.sameSubject check_0dc296fb761a_26.subject = .yes ∧
      ∀ v ∈ check_0dc296fb761a_26.verbs, e.measure v check_0dc296fb761a_26.subject = .yes) ∧
    review check_0dc296fb761a_26 {e with outcome := f} = ((review check_0dc296fb761a_26 e).1, f check_0dc296fb761a_26.subject) :=
  ⟨recorded_iff check_0dc296fb761a_26 e, outcome_independent check_0dc296fb761a_26 e f⟩
example : tests check_0dc296fb761a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第十五条（节选）　自本市海岸高潮线起向陆地延伸一千米范围内的非林地优先实施造林，结合沟、渠、河堤、道路和农田林网等，因地制宜，完善林带建设。
地方治理明确措施的记录
-/
def check_ca4279ab4aa8_15 : Rule :=
  ⟨"自本市海岸高潮线起向陆地延伸一千米范围内的非林地优先实施造林，结合沟、渠、河堤、道路和农田林网等，因地制宜，", ["完善"], "林带建设"⟩
theorem rule_ca4279ab4aa8_15 (e : Evidence) (f : String → Fact) :
    ((review check_ca4279ab4aa8_15 e).1 = .recorded ↔
      check_ca4279ab4aa8_15.verbs ≠ [] ∧ e.scope check_ca4279ab4aa8_15.context = .yes ∧
      e.sameSubject check_ca4279ab4aa8_15.subject = .yes ∧
      ∀ v ∈ check_ca4279ab4aa8_15.verbs, e.measure v check_ca4279ab4aa8_15.subject = .yes) ∧
    review check_ca4279ab4aa8_15 {e with outcome := f} = ((review check_ca4279ab4aa8_15 e).1, f check_ca4279ab4aa8_15.subject) :=
  ⟨recorded_iff check_ca4279ab4aa8_15 e, outcome_independent check_ca4279ab4aa8_15 e f⟩
example : tests check_ca4279ab4aa8_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
