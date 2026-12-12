import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第三十一条（节选）　任何单位和个人不得在市、县(市、区)人民政府禁止的时段和区域内进行露天烧烤或者为露天烧烤提供场地。
并列主体禁令核对
-/
def check_cb7414ef6d48_31 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在市、县(市、区)人民政府禁止的时段和区域内进行露天烧烤或者为露天烧烤提供场地"⟩
theorem rule_cb7414ef6d48_31 (e : Evidence) (p : Party) :
    review check_cb7414ef6d48_31 e p = .excepted ↔ named check_cb7414ef6d48_31 p ∧
      (e check_cb7414ef6d48_31).scope = .yes ∧ (e check_cb7414ef6d48_31).exception p = .yes :=
  exception_iff check_cb7414ef6d48_31 e p
example : tests check_cb7414ef6d48_31 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
