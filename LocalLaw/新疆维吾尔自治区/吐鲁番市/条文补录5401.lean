import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十四条（节选）　单位和个人应当按照规定的地点和要求投放生活垃圾。
并列主体义务核对
-/
def check_e4f296a0cd49_14 : Rule := ⟨"单位和个人应当", .unit, .duty, "按照规定的地点和要求投放生活垃圾"⟩
theorem rule_e4f296a0cd49_14 (e : Evidence) (p : Party) :
    review check_e4f296a0cd49_14 e p = .excepted ↔ named check_e4f296a0cd49_14 p ∧
      (e check_e4f296a0cd49_14).scope = .yes ∧ (e check_e4f296a0cd49_14).exception p = .yes :=
  exception_iff check_e4f296a0cd49_14 e p
example : tests check_e4f296a0cd49_14 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
