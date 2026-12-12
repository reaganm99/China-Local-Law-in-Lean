import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第十三条（节选）　鼓励和支持本市科研单位、高等院校、企业等与珠海市、中山市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术。
两项政策用词核对
-/
def check_f2f44e37ceb2_13 : Rule :=
  ⟨"", "本市科研单位、高等院校、企业等与珠海市、中山市有关单位开展联合攻关，研究开发固体废物源头减量、综合利用、集中处置等新技术", .encourage, (some .support)⟩
theorem rule_f2f44e37ceb2_13 (e : Evidence) (t : Term) :
    review check_f2f44e37ceb2_13 e t = .stated ↔
    e.applies check_f2f44e37ceb2_13 = .yes ∧ e.matchesTopic check_f2f44e37ceb2_13 = .yes ∧
    (t = check_f2f44e37ceb2_13.main ∨ check_f2f44e37ceb2_13.paired = some t) :=
  stated_iff check_f2f44e37ceb2_13 e t
example : tests check_f2f44e37ceb2_13 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
