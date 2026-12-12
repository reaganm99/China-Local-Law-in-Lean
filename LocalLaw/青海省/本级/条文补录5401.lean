import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十九条（节选）　任何单位和个人都有保护测量标志的义务，
并列主体义务核对
-/
def check_21a7bf31c675_39 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护测量标志"⟩
theorem rule_21a7bf31c675_39 (e : Evidence) (p : Party) :
    review check_21a7bf31c675_39 e p = .excepted ↔ named check_21a7bf31c675_39 p ∧
      (e check_21a7bf31c675_39).scope = .yes ∧ (e check_21a7bf31c675_39).exception p = .yes :=
  exception_iff check_21a7bf31c675_39 e p
example : tests check_21a7bf31c675_39 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第四条（节选）　任何单位和个人都有保护野生动物资源的义务，
并列主体义务核对
-/
def check_af9bf155eacf_4 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护野生动物资源"⟩
theorem rule_af9bf155eacf_4 (e : Evidence) (p : Party) :
    review check_af9bf155eacf_4 e p = .excepted ↔ named check_af9bf155eacf_4 p ∧
      (e check_af9bf155eacf_4).scope = .yes ∧ (e check_af9bf155eacf_4).exception p = .yes :=
  exception_iff check_af9bf155eacf_4 e p
example : tests check_af9bf155eacf_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
