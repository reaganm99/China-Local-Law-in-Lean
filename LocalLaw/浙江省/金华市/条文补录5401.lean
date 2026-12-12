import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第十一条（节选）　单位和个人应当按照规定的时间、地点和方式投放生活垃圾。
并列主体义务核对
-/
def check_51bfe6fd98bd_11 : Rule := ⟨"单位和个人应当", .unit, .duty, "按照规定的时间、地点和方式投放生活垃圾"⟩
theorem rule_51bfe6fd98bd_11 (e : Evidence) (p : Party) :
    review check_51bfe6fd98bd_11 e p = .excepted ↔ named check_51bfe6fd98bd_11 p ∧
      (e check_51bfe6fd98bd_11).scope = .yes ∧ (e check_51bfe6fd98bd_11).exception p = .yes :=
  exception_iff check_51bfe6fd98bd_11 e p
example : tests check_51bfe6fd98bd_11 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
