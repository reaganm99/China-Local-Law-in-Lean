import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第九条（节选）　任何单位和个人都有权对历史文化街区和历史建筑的保护管理提出意见和建议；
并列主体权利核对
-/
def check_998ca2410280_9 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对历史文化街区和历史建筑的保护管理提出意见和建议"⟩
theorem rule_998ca2410280_9 (e : Evidence) (p : Party) :
    review check_998ca2410280_9 e p = .excepted ↔ named check_998ca2410280_9 p ∧
      (e check_998ca2410280_9).scope = .yes ∧ (e check_998ca2410280_9).exception p = .yes :=
  exception_iff check_998ca2410280_9 e p
example : tests check_998ca2410280_9 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
