import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十三条（节选）　农村集体经济组织和非公有制经济组织中的各类人才，在政府奖励、职业技术职务任职资格评审、教育培训、成果申报等方面平等享受相关待遇和优惠政策。
特定人享有权益或待遇的条件
-/
def check_6375452b8989_23 : Rule :=
  ⟨"农村集体经济组织和非公有制经济组织中的各类人才，在政府奖励、职业技术职务任职资格评审、教育培训、成果申报等方面平等", "本分句依上下文确定的适用主体", "", "相关待遇和优惠政策", .right⟩
theorem rule_6375452b8989_23 (e : Evidence) :
    review check_6375452b8989_23 e = outcome check_6375452b8989_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_23.context = .yes ∧ e.party check_6375452b8989_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_23.action = .yes ∧ qualification check_6375452b8989_23 e = .yes :=
  review_iff check_6375452b8989_23 e
example : tests check_6375452b8989_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十条（节选）　整车合法装载运输生鲜乳的车辆享受“绿色通道”政策，免收车辆通行费。
特定人享有权益或待遇的条件
-/
def check_ebafe9aca48f_50 : Rule :=
  ⟨"整车合法装载运输生鲜乳的车辆", "本分句依上下文确定的适用主体", "", "“绿色通道”政策，免收车辆通行费", .right⟩
theorem rule_ebafe9aca48f_50 (e : Evidence) :
    review check_ebafe9aca48f_50 e = outcome check_ebafe9aca48f_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_50.context = .yes ∧ e.party check_ebafe9aca48f_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_50.action = .yes ∧ qualification check_ebafe9aca48f_50 e = .yes :=
  review_iff check_ebafe9aca48f_50 e
example : tests check_ebafe9aca48f_50 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十五条（节选）　归侨学生、归侨子女和华侨子女参加高中（含职业高中）或者大、中专招生考试，享受自治区规定的降低分数段录取的照顾。
特定人享有权益或待遇的条件
-/
def check_a65552261a7d_15 : Rule :=
  ⟨"归侨学生、归侨子女和华侨子女参加高中（含职业高中）或者大、中专招生考试，", "本分句依上下文确定的适用主体", "", "自治区规定的降低分数段录取的照顾", .right⟩
theorem rule_a65552261a7d_15 (e : Evidence) :
    review check_a65552261a7d_15 e = outcome check_a65552261a7d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_15.context = .yes ∧ e.party check_a65552261a7d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_15.action = .yes ∧ qualification check_a65552261a7d_15 e = .yes :=
  review_iff check_a65552261a7d_15 e
example : tests check_a65552261a7d_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
