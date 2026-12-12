import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十六条（节选）　任何单位和个人都有权对妨害农村生活环境保护管理的行为进行劝导、制止或者举报。
并列主体权利核对
-/
def check_b4f1c5c264b9_16 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对妨害农村生活环境保护管理的行为进行劝导、制止或者举报"⟩
theorem rule_b4f1c5c264b9_16 (e : Evidence) (p : Party) :
    review check_b4f1c5c264b9_16 e p = .excepted ↔ named check_b4f1c5c264b9_16 p ∧
      (e check_b4f1c5c264b9_16).scope = .yes ∧ (e check_b4f1c5c264b9_16).exception p = .yes :=
  exception_iff check_b4f1c5c264b9_16 e p
example : tests check_b4f1c5c264b9_16 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
