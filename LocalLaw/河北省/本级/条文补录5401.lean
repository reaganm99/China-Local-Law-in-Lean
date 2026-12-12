import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十一条（节选）　任何单位和个人不得扣压举报信件；
并列主体禁令核对
-/
def check_d731baccf2d4_11 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "扣压举报信件"⟩
theorem rule_d731baccf2d4_11 (e : Evidence) (p : Party) :
    review check_d731baccf2d4_11 e p = .excepted ↔ named check_d731baccf2d4_11 p ∧
      (e check_d731baccf2d4_11).scope = .yes ∧ (e check_d731baccf2d4_11).exception p = .yes :=
  exception_iff check_d731baccf2d4_11 e p
example : tests check_d731baccf2d4_11 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第十条（节选）　任何单位和个人都有权对家庭暴力行为予以劝阻、制止、举报。
并列主体权利核对
-/
def check_5afa12e380ba_10 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对家庭暴力行为予以劝阻、制止、举报"⟩
theorem rule_5afa12e380ba_10 (e : Evidence) (p : Party) :
    review check_5afa12e380ba_10 e p = .excepted ↔ named check_5afa12e380ba_10 p ∧
      (e check_5afa12e380ba_10).scope = .yes ∧ (e check_5afa12e380ba_10).exception p = .yes :=
  exception_iff check_5afa12e380ba_10 e p
example : tests check_5afa12e380ba_10 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第六条（节选）　任何单位和个人都有爱护地方铁路的义务，
并列主体义务核对
-/
def check_7f664a7cd69b_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "爱护地方铁路"⟩
theorem rule_7f664a7cd69b_6 (e : Evidence) (p : Party) :
    review check_7f664a7cd69b_6 e p = .excepted ↔ named check_7f664a7cd69b_6 p ∧
      (e check_7f664a7cd69b_6).scope = .yes ∧ (e check_7f664a7cd69b_6).exception p = .yes :=
  exception_iff check_7f664a7cd69b_6 e p
example : tests check_7f664a7cd69b_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
