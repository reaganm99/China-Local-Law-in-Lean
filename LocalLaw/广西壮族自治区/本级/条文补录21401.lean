import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十条（节选）　各级师范院校师范专业学生和非师范院校中的师范专业学生均享受专业奖学金和国家规定的其他优惠待遇。
特定人享有权益或待遇的条件
-/
def check_dc5ccb12a94a_20 : Rule :=
  ⟨"各级师范院校师范专业学生和非师范院校中的师范专业学生均", "本分句依上下文确定的适用主体", "", "专业奖学金和国家规定的其他优惠待遇", .right⟩
theorem rule_dc5ccb12a94a_20 (e : Evidence) :
    review check_dc5ccb12a94a_20 e = outcome check_dc5ccb12a94a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc5ccb12a94a_20.context = .yes ∧ e.party check_dc5ccb12a94a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc5ccb12a94a_20.action = .yes ∧ qualification check_dc5ccb12a94a_20 e = .yes :=
  review_iff check_dc5ccb12a94a_20 e
example : tests check_dc5ccb12a94a_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六条（节选）　消费者依法享有《中华人民共和国消费者权益保护法》等有关法律、法规以及本条例规定的各项权利。
特定人享有权益或待遇的条件
-/
def check_806d2f66e240_6 : Rule :=
  ⟨"消费者依法", "本分句依上下文确定的适用主体", "", "《中华人民共和国消费者权益保护法》等有关法律、法规以及本条例规定的各项权利", .right⟩
theorem rule_806d2f66e240_6 (e : Evidence) :
    review check_806d2f66e240_6 e = outcome check_806d2f66e240_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_806d2f66e240_6.context = .yes ∧ e.party check_806d2f66e240_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_806d2f66e240_6.action = .yes ∧ qualification check_806d2f66e240_6 e = .yes :=
  review_iff check_806d2f66e240_6 e
example : tests check_806d2f66e240_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
