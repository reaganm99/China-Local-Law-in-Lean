import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十七条（节选）　任何单位和个人不得在人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地。
并列主体禁令核对
-/
def check_c9df224107f8_17 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_c9df224107f8_17 (e : Evidence) (p : Party) :
    review check_c9df224107f8_17 e p = .excepted ↔ named check_c9df224107f8_17 p ∧
      (e check_c9df224107f8_17).scope = .yes ∧ (e check_c9df224107f8_17).exception p = .yes :=
  exception_iff check_c9df224107f8_17 e p
example : tests check_c9df224107f8_17 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
