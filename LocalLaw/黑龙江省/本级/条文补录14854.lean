import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十三条（节选）　任何单位和个人不准招用应受义务教育的学龄儿童、少年就业。
并列主体禁令核对
-/
def check_32b7abce4e02_13 : Rule := ⟨"任何单位和个人不准", .unit, .ban, "招用应受义务教育的学龄儿童、少年就业"⟩
theorem rule_32b7abce4e02_13 (e : Evidence) (p : Party) :
    review check_32b7abce4e02_13 e p = .excepted ↔ named check_32b7abce4e02_13 p ∧
      (e check_32b7abce4e02_13).scope = .yes ∧ (e check_32b7abce4e02_13).exception p = .yes :=
  exception_iff check_32b7abce4e02_13 e p
example : tests check_32b7abce4e02_13 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第四条（节选）　任何单位和个人不准干预和阻挠水利工程管理人员履行职责。
并列主体禁令核对
-/
def check_8db6c6f9919e_4 : Rule := ⟨"任何单位和个人不准", .unit, .ban, "干预和阻挠水利工程管理人员履行职责"⟩
theorem rule_8db6c6f9919e_4 (e : Evidence) (p : Party) :
    review check_8db6c6f9919e_4 e p = .excepted ↔ named check_8db6c6f9919e_4 p ∧
      (e check_8db6c6f9919e_4).scope = .yes ∧ (e check_8db6c6f9919e_4).exception p = .yes :=
  exception_iff check_8db6c6f9919e_4 e p
example : tests check_8db6c6f9919e_4 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
