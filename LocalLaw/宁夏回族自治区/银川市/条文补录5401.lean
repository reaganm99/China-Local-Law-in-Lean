import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第五条（节选）　任何组织和个人都有权对家庭暴力行为进行劝阻、制止、投诉和举报。
并列主体权利核对
-/
def check_ca49136fdf95_5 : Rule := ⟨"任何组织和个人都有权", .organization, .right, "对家庭暴力行为进行劝阻、制止、投诉和举报"⟩
theorem rule_ca49136fdf95_5 (e : Evidence) (p : Party) :
    review check_ca49136fdf95_5 e p = .excepted ↔ named check_ca49136fdf95_5 p ∧
      (e check_ca49136fdf95_5).scope = .yes ∧ (e check_ca49136fdf95_5).exception p = .yes :=
  exception_iff check_ca49136fdf95_5 e p
example : tests check_ca49136fdf95_5 =
    [.right, .differentParty, .right, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
