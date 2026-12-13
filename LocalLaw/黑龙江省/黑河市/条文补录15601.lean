import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定权限和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_b1cd00625b3f_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定权限和法定程序举行会议、开展工作"⟩
theorem rule_b1cd00625b3f_2 (e : Evidence) (f : String → Fact) :
    ((review check_b1cd00625b3f_2 e).1 = .recorded ↔
      check_b1cd00625b3f_2.verbs ≠ [] ∧ e.scope check_b1cd00625b3f_2.context = .yes ∧
      e.sameSubject check_b1cd00625b3f_2.subject = .yes ∧
      ∀ v ∈ check_b1cd00625b3f_2.verbs, e.measure v check_b1cd00625b3f_2.subject = .yes) ∧
    review check_b1cd00625b3f_2 {e with outcome := f} = ((review check_b1cd00625b3f_2 e).1, f check_b1cd00625b3f_2.subject) :=
  ⟨recorded_iff check_b1cd00625b3f_2 e, outcome_independent check_b1cd00625b3f_2 e f⟩
example : tests check_b1cd00625b3f_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民意见建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_b1cd00625b3f_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民意见建议，体现人民意志，保障人民权益"⟩
theorem rule_b1cd00625b3f_3 (e : Evidence) (f : String → Fact) :
    ((review check_b1cd00625b3f_3 e).1 = .recorded ↔
      check_b1cd00625b3f_3.verbs ≠ [] ∧ e.scope check_b1cd00625b3f_3.context = .yes ∧
      e.sameSubject check_b1cd00625b3f_3.subject = .yes ∧
      ∀ v ∈ check_b1cd00625b3f_3.verbs, e.measure v check_b1cd00625b3f_3.subject = .yes) ∧
    review check_b1cd00625b3f_3 {e with outcome := f} = ((review check_b1cd00625b3f_3 e).1, f check_b1cd00625b3f_3.subject) :=
  ⟨recorded_iff check_b1cd00625b3f_3 e, outcome_independent check_b1cd00625b3f_3 e f⟩
example : tests check_b1cd00625b3f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
