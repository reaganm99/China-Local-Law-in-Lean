import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第七条（节选）　一切单位和个人都有依法保护不可移动文物的义务，
并列主体义务核对
-/
def check_6d93b3acc809_7 : Rule := ⟨"一切单位和个人都有", .unit, .duty, "依法保护不可移动文物"⟩
theorem rule_6d93b3acc809_7 (e : Evidence) (p : Party) :
    review check_6d93b3acc809_7 e p = .excepted ↔ named check_6d93b3acc809_7 p ∧
      (e check_6d93b3acc809_7).scope = .yes ∧ (e check_6d93b3acc809_7).exception p = .yes :=
  exception_iff check_6d93b3acc809_7 e p
example : tests check_6d93b3acc809_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十二条（节选）　一切单位和个人都应当按照环境卫生主管部门规定的时间、地点、方式倾倒垃圾、粪便。
并列主体义务核对
-/
def check_48e1b85af5a7_22 : Rule := ⟨"一切单位和个人都应当", .unit, .duty, "按照环境卫生主管部门规定的时间、地点、方式倾倒垃圾、粪便"⟩
theorem rule_48e1b85af5a7_22 (e : Evidence) (p : Party) :
    review check_48e1b85af5a7_22 e p = .excepted ↔ named check_48e1b85af5a7_22 p ∧
      (e check_48e1b85af5a7_22).scope = .yes ∧ (e check_48e1b85af5a7_22).exception p = .yes :=
  exception_iff check_48e1b85af5a7_22 e p
example : tests check_48e1b85af5a7_22 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
