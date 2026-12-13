import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第六条（节选）　出租汽车行业实行统一管理、合法经营、公平竞争。
并列措施记录核对
-/
def check_0f9b0e745a36_6 : Rule :=
  ⟨"出租汽车行业实行统一管理、合法经营、公平竞争。", ["统一管理", "合法经营", "公平竞争"], .series⟩
theorem rule_0f9b0e745a36_6 (e : Evidence) :
    review check_0f9b0e745a36_6 e = .recorded ↔ e.scope check_0f9b0e745a36_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_0f9b0e745a36_6.items ≠ [] ∧ (∀ x ∈ check_0f9b0e745a36_6.items, e.item x = .yes) ∧
      relationFact check_0f9b0e745a36_6 e = .yes :=
  recorded_iff check_0f9b0e745a36_6 e
example : tests check_0f9b0e745a36_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四条（节选）　城市防洪实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。
并列工作原则逐项记录
-/
def check_0baf3510cd0c_4 : Rule :=
  ⟨"城市防洪实行全面规划、统筹兼顾、预防为主、综合治理、局部利益服从全局利益的原则。", ["全面规划", "统筹兼顾", "预防为主", "综合治理", "局部利益服从全局利益"], .plain⟩
theorem rule_0baf3510cd0c_4 (e : Evidence) :
    review check_0baf3510cd0c_4 e = .recorded ↔ e.scope check_0baf3510cd0c_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_0baf3510cd0c_4.items ≠ [] ∧ (∀ x ∈ check_0baf3510cd0c_4.items, e.item x = .yes) ∧
      relationFact check_0baf3510cd0c_4 e = .yes :=
  recorded_iff check_0baf3510cd0c_4 e
example : tests check_0baf3510cd0c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第九条（节选）　开发区管委会和有关行政管理部门及其工作人员，应当遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则，简化办事程序，提高工作效率，为投资者和经营者提供优质服务。
并列工作原则逐项记录
-/
def check_7a9ee90f8115_9 : Rule :=
  ⟨"开发区管委会和有关行政管理部门及其工作人员，应当遵循依法、公开、公平、公正、便民、诚信、廉洁、高效的原则，简化办事程序，提高工作效率，为投资者和经营者提供优质服务。", ["依法", "公开", "公平", "公正", "便民", "诚信", "廉洁", "高效"], .plain⟩
theorem rule_7a9ee90f8115_9 (e : Evidence) :
    review check_7a9ee90f8115_9 e = .recorded ↔ e.scope check_7a9ee90f8115_9.passage = .yes ∧ e.sameCase = .yes ∧
      check_7a9ee90f8115_9.items ≠ [] ∧ (∀ x ∈ check_7a9ee90f8115_9.items, e.item x = .yes) ∧
      relationFact check_7a9ee90f8115_9 e = .yes :=
  recorded_iff check_7a9ee90f8115_9 e
example : tests check_7a9ee90f8115_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
