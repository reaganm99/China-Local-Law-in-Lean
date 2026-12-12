import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第五条（节选）　遇有特殊情况，应当及时召开。
履行时间限定核对
-/
def check_f2f44e37ceb2_5 : Rule :=
  ⟨"遇有特殊情况，应当", "召开", .timely, none⟩
theorem rule_f2f44e37ceb2_5 (e : Evidence) :
    review check_f2f44e37ceb2_5 e = .met ↔ fulfilled check_f2f44e37ceb2_5 e :=
  met_iff check_f2f44e37ceb2_5 e
example : tests check_f2f44e37ceb2_5 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十条（节选）　对危害已核定公布为文物保护单位的海丝史迹安全、破坏其历史风貌的建筑物、构筑物，县级人民政府应当及时调查处理，
履行时间限定核对
-/
def check_a943fb54a33d_20 : Rule :=
  ⟨"对危害已核定公布为文物保护单位的海丝史迹安全、破坏其历史风貌的建筑物、构筑物，县级人民政府应当", "调查处理", .timely, none⟩
theorem rule_a943fb54a33d_20 (e : Evidence) :
    review check_a943fb54a33d_20 e = .met ↔ fulfilled check_a943fb54a33d_20 e :=
  met_iff check_a943fb54a33d_20 e
example : tests check_a943fb54a33d_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
