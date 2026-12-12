import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第二十六条（节选）　任何单位和个人不得擅自在公共区域内设置固定或者可移动障碍物阻碍机动车停放或者通行；
并列主体禁令核对
-/
def check_b1f0c753829c_26 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "擅自在公共区域内设置固定或者可移动障碍物阻碍机动车停放或者通行"⟩
theorem rule_b1f0c753829c_26 (e : Evidence) (p : Party) :
    review check_b1f0c753829c_26 e p = .excepted ↔ named check_b1f0c753829c_26 p ∧
      (e check_b1f0c753829c_26).scope = .yes ∧ (e check_b1f0c753829c_26).exception p = .yes :=
  exception_iff check_b1f0c753829c_26 e p
example : tests check_b1f0c753829c_26 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
