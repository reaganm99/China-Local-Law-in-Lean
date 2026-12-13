import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第三十条（节选）　农民工与城市职工在评定技术等级、晋升职务、评选劳动模范或者先进生产者等方面享有同等权利。
特定人享有权益或待遇的条件
-/
def check_18d161dd8ce5_30 : Rule :=
  ⟨"农民工与城市职工在评定技术等级、晋升职务、评选劳动模范或者先进生产者等方面", "本分句依上下文确定的适用主体", "", "同等权利", .right⟩
theorem rule_18d161dd8ce5_30 (e : Evidence) :
    review check_18d161dd8ce5_30 e = outcome check_18d161dd8ce5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_18d161dd8ce5_30.context = .yes ∧ e.party check_18d161dd8ce5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18d161dd8ce5_30.action = .yes ∧ qualification check_18d161dd8ce5_30 e = .yes :=
  review_iff check_18d161dd8ce5_30 e
example : tests check_18d161dd8ce5_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十一条（节选）　老年人持身份证或者其他有效证件享受优待服务。
特定人享有权益或待遇的条件
-/
def check_d192356ce639_41 : Rule :=
  ⟨"老年人持身份证或者其他有效证件", "本分句依上下文确定的适用主体", "", "优待服务", .right⟩
theorem rule_d192356ce639_41 (e : Evidence) :
    review check_d192356ce639_41 e = outcome check_d192356ce639_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d192356ce639_41.context = .yes ∧ e.party check_d192356ce639_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d192356ce639_41.action = .yes ∧ qualification check_d192356ce639_41 e = .yes :=
  review_iff check_d192356ce639_41 e
example : tests check_d192356ce639_41 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第三十六条（节选）　职业学校培养和引进的符合条件的高层次、高技能人才，在居留、出入境、社会保障、医疗卫生、住房等方面享受本省有关人才政策。
特定人享有权益或待遇的条件
-/
def check_aece02b685da_36 : Rule :=
  ⟨"职业学校培养和引进的符合条件的高层次、高技能人才，在居留、出入境、社会保障、医疗卫生、住房等方面", "本分句依上下文确定的适用主体", "", "本省有关人才政策", .right⟩
theorem rule_aece02b685da_36 (e : Evidence) :
    review check_aece02b685da_36 e = outcome check_aece02b685da_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_aece02b685da_36.context = .yes ∧ e.party check_aece02b685da_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aece02b685da_36.action = .yes ∧ qualification check_aece02b685da_36 e = .yes :=
  review_iff check_aece02b685da_36 e
example : tests check_aece02b685da_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
