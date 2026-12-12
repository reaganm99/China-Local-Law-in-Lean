import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第六条（节选）　任何单位和个人都有保护公园的义务。
并列主体义务核对
-/
def check_88088082a1b0_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护公园"⟩
theorem rule_88088082a1b0_6 (e : Evidence) (p : Party) :
    review check_88088082a1b0_6 e p = .excepted ↔ named check_88088082a1b0_6 p ∧
      (e check_88088082a1b0_6).scope = .yes ∧ (e check_88088082a1b0_6).exception p = .yes :=
  exception_iff check_88088082a1b0_6 e p
example : tests check_88088082a1b0_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十八条（节选）　任何单位和个人不得在禁止的区域内进行露天烧烤或者为露天烧烤提供场地。
并列主体禁令核对
-/
def check_d944cdefc289_28 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在禁止的区域内进行露天烧烤或者为露天烧烤提供场地"⟩
theorem rule_d944cdefc289_28 (e : Evidence) (p : Party) :
    review check_d944cdefc289_28 e p = .excepted ↔ named check_d944cdefc289_28 p ∧
      (e check_d944cdefc289_28).scope = .yes ∧ (e check_d944cdefc289_28).exception p = .yes :=
  exception_iff check_d944cdefc289_28 e p
example : tests check_d944cdefc289_28 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
