import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二条（节选）　代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依法行使职权。
地方行动与政策成效分开记录
-/
def check_c1021ec9d121_2 : Rule :=
  ⟨"代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依法行使职权"⟩
theorem rule_c1021ec9d121_2 (e : Evidence) (f : String → Fact) :
    ((review check_c1021ec9d121_2 e).1 = .recorded ↔
      check_c1021ec9d121_2.verbs ≠ [] ∧ e.scope check_c1021ec9d121_2.context = .yes ∧
      e.sameSubject check_c1021ec9d121_2.subject = .yes ∧
      ∀ v ∈ check_c1021ec9d121_2.verbs, e.measure v check_c1021ec9d121_2.subject = .yes) ∧
    review check_c1021ec9d121_2 {e with outcome := f} = ((review check_c1021ec9d121_2 e).1, f check_c1021ec9d121_2.subject) :=
  ⟨recorded_iff check_c1021ec9d121_2 e, outcome_independent check_c1021ec9d121_2 e f⟩
example : tests check_c1021ec9d121_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三条（节选）　代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_c1021ec9d121_3 : Rule :=
  ⟨"代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_c1021ec9d121_3 (e : Evidence) (f : String → Fact) :
    ((review check_c1021ec9d121_3 e).1 = .recorded ↔
      check_c1021ec9d121_3.verbs ≠ [] ∧ e.scope check_c1021ec9d121_3.context = .yes ∧
      e.sameSubject check_c1021ec9d121_3.subject = .yes ∧
      ∀ v ∈ check_c1021ec9d121_3.verbs, e.measure v check_c1021ec9d121_3.subject = .yes) ∧
    review check_c1021ec9d121_3 {e with outcome := f} = ((review check_c1021ec9d121_3 e).1, f check_c1021ec9d121_3.subject) :=
  ⟨recorded_iff check_c1021ec9d121_3 e, outcome_independent check_c1021ec9d121_3 e f⟩
example : tests check_c1021ec9d121_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三条（节选）　本市实行计划用水，厉行节约用水，并优先保障城市居民生活用水，统筹兼顾工业和其他用水。
地方行动与政策成效分开记录
-/
def check_f0669015943f_3 : Rule :=
  ⟨"本市", ["实行"], "计划用水，厉行节约用水，并优先保障城市居民生活用水，统筹兼顾工业和其他用水"⟩
theorem rule_f0669015943f_3 (e : Evidence) (f : String → Fact) :
    ((review check_f0669015943f_3 e).1 = .recorded ↔
      check_f0669015943f_3.verbs ≠ [] ∧ e.scope check_f0669015943f_3.context = .yes ∧
      e.sameSubject check_f0669015943f_3.subject = .yes ∧
      ∀ v ∈ check_f0669015943f_3.verbs, e.measure v check_f0669015943f_3.subject = .yes) ∧
    review check_f0669015943f_3 {e with outcome := f} = ((review check_f0669015943f_3 e).1, f check_f0669015943f_3.subject) :=
  ⟨recorded_iff check_f0669015943f_3 e, outcome_independent check_f0669015943f_3 e f⟩
example : tests check_f0669015943f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
