import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第四十六条（节选）　农民工在参与评定技术职称、晋升职务以及评选劳动模范和先进工作者等方面，与其他职工享有同等权利。
特定人享有权益或待遇的条件
-/
def check_452f45bcf5e9_46 : Rule :=
  ⟨"农民工在参与评定技术职称、晋升职务以及评选劳动模范和先进工作者等方面，与其他职工", "本分句依上下文确定的适用主体", "", "同等权利", .right⟩
theorem rule_452f45bcf5e9_46 (e : Evidence) :
    review check_452f45bcf5e9_46 e = outcome check_452f45bcf5e9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_452f45bcf5e9_46.context = .yes ∧ e.party check_452f45bcf5e9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_452f45bcf5e9_46.action = .yes ∧ qualification check_452f45bcf5e9_46 e = .yes :=
  review_iff check_452f45bcf5e9_46 e
example : tests check_452f45bcf5e9_46 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十四条（节选）　公民发现有流浪乞讨或者离家出走的未成年人，有义务规劝或者护送其回住所；
特定人义务与承担记录
-/
def check_49adac10ca29_14 : Rule :=
  ⟨"公民发现有流浪乞讨或者离家出走的未成年人，", "本分句依上下文确定的适用主体", "", "规劝或者护送其回住所", .duty⟩
theorem rule_49adac10ca29_14 (e : Evidence) :
    review check_49adac10ca29_14 e = outcome check_49adac10ca29_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_49adac10ca29_14.context = .yes ∧ e.party check_49adac10ca29_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49adac10ca29_14.action = .yes ∧ qualification check_49adac10ca29_14 e = .yes :=
  review_iff check_49adac10ca29_14 e
example : tests check_49adac10ca29_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
