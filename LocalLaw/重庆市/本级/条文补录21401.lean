import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第九条（节选）　准备结婚的男女双方对有关性知识、生育保健、计划生育等提出问题，婚检医师有责任进行解释和指导。
特定人义务与承担记录
-/
def check_e957d3c4857e_9 : Rule :=
  ⟨"准备结婚的男女双方对有关性知识、生育保健、计划生育等提出问题，婚检医师", "本分句依上下文确定的适用主体", "", "进行解释和指导", .duty⟩
theorem rule_e957d3c4857e_9 (e : Evidence) :
    review check_e957d3c4857e_9 e = outcome check_e957d3c4857e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e957d3c4857e_9.context = .yes ∧ e.party check_e957d3c4857e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e957d3c4857e_9.action = .yes ∧ qualification check_e957d3c4857e_9 e = .yes :=
  review_iff check_e957d3c4857e_9 e
example : tests check_e957d3c4857e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十五条（节选）　捐赠人向红十字会捐赠款物以及受益人接受捐赠，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_19c49ad7ff09_25 : Rule :=
  ⟨"捐赠人向红十字会捐赠款物以及受益人接受捐赠，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_19c49ad7ff09_25 (e : Evidence) :
    review check_19c49ad7ff09_25 e = outcome check_19c49ad7ff09_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_25.context = .yes ∧ e.party check_19c49ad7ff09_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_25.action = .yes ∧ qualification check_19c49ad7ff09_25 e = .yes :=
  review_iff check_19c49ad7ff09_25 e
example : tests check_19c49ad7ff09_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
