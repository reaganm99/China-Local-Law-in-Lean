import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四条（节选）　任何单位和个人都有权对正在发生的家庭暴力予以劝阻、制止。
并列主体权利核对
-/
def check_dd8c7fba045f_4 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "对正在发生的家庭暴力予以劝阻、制止"⟩
theorem rule_dd8c7fba045f_4 (e : Evidence) (p : Party) :
    review check_dd8c7fba045f_4 e p = .excepted ↔ named check_dd8c7fba045f_4 p ∧
      (e check_dd8c7fba045f_4).scope = .yes ∧ (e check_dd8c7fba045f_4).exception p = .yes :=
  exception_iff check_dd8c7fba045f_4 e p
example : tests check_dd8c7fba045f_4 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十八条（节选）　任何单位和个人都有保护水文监测环境的义务。
并列主体义务核对
-/
def check_ea3356327426_28 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护水文监测环境"⟩
theorem rule_ea3356327426_28 (e : Evidence) (p : Party) :
    review check_ea3356327426_28 e p = .excepted ↔ named check_ea3356327426_28 p ∧
      (e check_ea3356327426_28).scope = .yes ∧ (e check_ea3356327426_28).exception p = .yes :=
  exception_iff check_ea3356327426_28 e p
example : tests check_ea3356327426_28 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十五条（节选）　一切单位和个人都应当参与、支持科普活动。
并列主体义务核对
-/
def check_612dcd9a0340_15 : Rule := ⟨"一切单位和个人都应当", .unit, .duty, "参与、支持科普活动"⟩
theorem rule_612dcd9a0340_15 (e : Evidence) (p : Party) :
    review check_612dcd9a0340_15 e p = .excepted ↔ named check_612dcd9a0340_15 p ∧
      (e check_612dcd9a0340_15).scope = .yes ∧ (e check_612dcd9a0340_15).exception p = .yes :=
  exception_iff check_612dcd9a0340_15 e p
example : tests check_612dcd9a0340_15 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十三条（节选）　任何单位和个人不得交寄、夹寄法律、行政法规和国务院及其有关部门规定禁止寄递的物品。
并列主体禁令核对
-/
def check_9bfbcb0f3f29_43 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "交寄、夹寄法律、行政法规和国务院及其有关部门规定禁止寄递的物品"⟩
theorem rule_9bfbcb0f3f29_43 (e : Evidence) (p : Party) :
    review check_9bfbcb0f3f29_43 e p = .excepted ↔ named check_9bfbcb0f3f29_43 p ∧
      (e check_9bfbcb0f3f29_43).scope = .yes ∧ (e check_9bfbcb0f3f29_43).exception p = .yes :=
  exception_iff check_9bfbcb0f3f29_43 e p
example : tests check_9bfbcb0f3f29_43 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
