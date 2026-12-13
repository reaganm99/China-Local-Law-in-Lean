import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十三条（节选）　县（市）、区人民政府应当在城市更新、农村人居环境整治、危房改造过程中，统筹推进无障碍环境建设和适老化改造。
义务履行逐份记录核对
-/
def check_5af196fa6a08_13 : Rule :=
  ⟨"县（市）、区人民政府", .duty, "在城市更新、农村人居环境整治、危房改造过程中，统筹推进无障碍环境建设和适老化改造"⟩
theorem rule_5af196fa6a08_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_5af196fa6a08_13 s allSeen xs = positive check_5af196fa6a08_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5af196fa6a08_13 x) ∧
    (review check_5af196fa6a08_13 s allSeen xs = negative check_5af196fa6a08_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5af196fa6a08_13 xs = .no) :=
  ⟨positive_iff check_5af196fa6a08_13 s allSeen xs, negative_iff check_5af196fa6a08_13 s allSeen xs⟩
example : tests check_5af196fa6a08_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第二十条（节选）　公民应当弘扬家庭美德，培养优良家风；
义务履行逐份记录核对
-/
def check_dfe6c882ef56_20 : Rule :=
  ⟨"公民", .duty, "弘扬家庭美德，培养优良家风"⟩
theorem rule_dfe6c882ef56_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_dfe6c882ef56_20 s allSeen xs = positive check_dfe6c882ef56_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dfe6c882ef56_20 x) ∧
    (review check_dfe6c882ef56_20 s allSeen xs = negative check_dfe6c882ef56_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dfe6c882ef56_20 xs = .no) :=
  ⟨positive_iff check_dfe6c882ef56_20 s allSeen xs, negative_iff check_dfe6c882ef56_20 s allSeen xs⟩
example : tests check_dfe6c882ef56_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
