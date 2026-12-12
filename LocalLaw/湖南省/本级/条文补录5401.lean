import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第四条（节选）　单位和个人都有依法保护水资源、水工程和节约用水的义务，
并列主体义务核对
-/
def check_85db4955626b_4 : Rule := ⟨"单位和个人都有", .unit, .duty, "依法保护水资源、水工程和节约用水"⟩
theorem rule_85db4955626b_4 (e : Evidence) (p : Party) :
    review check_85db4955626b_4 e p = .excepted ↔ named check_85db4955626b_4 p ∧
      (e check_85db4955626b_4).scope = .yes ∧ (e check_85db4955626b_4).exception p = .yes :=
  exception_iff check_85db4955626b_4 e p
example : tests check_85db4955626b_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
