import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十三条（节选）　义务植树营造的林木，符合国家和自治区有关森林生态效益补偿规定的，享受森林生态效益补偿。
特定人享有权益或待遇的条件
-/
def check_0c077ca88687_13 : Rule :=
  ⟨"义务植树营造的林木，符合国家和自治区有关森林生态效益补偿规定的，", "本分句依上下文确定的适用主体", "", "森林生态效益补偿", .right⟩
theorem rule_0c077ca88687_13 (e : Evidence) :
    review check_0c077ca88687_13 e = outcome check_0c077ca88687_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c077ca88687_13.context = .yes ∧ e.party check_0c077ca88687_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c077ca88687_13.action = .yes ∧ qualification check_0c077ca88687_13 e = .yes :=
  review_iff check_0c077ca88687_13 e
example : tests check_0c077ca88687_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十三条（节选）　区划为国家重点公益林和自治区重点公益林的平原天然林，享受国家、自治区森林生态效益补偿政策。
特定人享有权益或待遇的条件
-/
def check_4bcab60e3e1d_13 : Rule :=
  ⟨"区划为国家重点公益林和自治区重点公益林的平原天然林，", "本分句依上下文确定的适用主体", "", "国家、自治区森林生态效益补偿政策", .right⟩
theorem rule_4bcab60e3e1d_13 (e : Evidence) :
    review check_4bcab60e3e1d_13 e = outcome check_4bcab60e3e1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcab60e3e1d_13.context = .yes ∧ e.party check_4bcab60e3e1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcab60e3e1d_13.action = .yes ∧ qualification check_4bcab60e3e1d_13 e = .yes :=
  review_iff check_4bcab60e3e1d_13 e
example : tests check_4bcab60e3e1d_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
