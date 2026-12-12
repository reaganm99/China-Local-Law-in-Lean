import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五十条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除环境卫生设施；
并列主体禁令核对
-/
def check_de04d8fbddfd_50 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "侵占、损坏或者擅自拆除环境卫生设施"⟩
theorem rule_de04d8fbddfd_50 (e : Evidence) (p : Party) :
    review check_de04d8fbddfd_50 e p = .excepted ↔ named check_de04d8fbddfd_50 p ∧
      (e check_de04d8fbddfd_50).scope = .yes ∧ (e check_de04d8fbddfd_50).exception p = .yes :=
  exception_iff check_de04d8fbddfd_50 e p
example : tests check_de04d8fbddfd_50 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
