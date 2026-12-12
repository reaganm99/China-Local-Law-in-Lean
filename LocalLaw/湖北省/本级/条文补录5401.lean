import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第三十条（节选）　任何组织和个人都有权向卫生健康主管部门或者其他有关部门投诉、举报涉及人体器官捐献的违法行为；
并列主体权利核对
-/
def check_f66958f37e39_30 : Rule := ⟨"任何组织和个人都有权", .organization, .right, "向卫生健康主管部门或者其他有关部门投诉、举报涉及人体器官捐献的违法行为"⟩
theorem rule_f66958f37e39_30 (e : Evidence) (p : Party) :
    review check_f66958f37e39_30 e p = .excepted ↔ named check_f66958f37e39_30 p ∧
      (e check_f66958f37e39_30).scope = .yes ∧ (e check_f66958f37e39_30).exception p = .yes :=
  exception_iff check_f66958f37e39_30 e p
example : tests check_f66958f37e39_30 =
    [.right, .differentParty, .right, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第六条（节选）　任何单位和个人都有保护野生动物资源的义务，
并列主体义务核对
-/
def check_5354f9d80627_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护野生动物资源"⟩
theorem rule_5354f9d80627_6 (e : Evidence) (p : Party) :
    review check_5354f9d80627_6 e p = .excepted ↔ named check_5354f9d80627_6 p ∧
      (e check_5354f9d80627_6).scope = .yes ∧ (e check_5354f9d80627_6).exception p = .yes :=
  exception_iff check_5354f9d80627_6 e p
example : tests check_5354f9d80627_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第四条（节选）　任何单位和个人都有依法保护防洪工程设施和参加防汛抗洪的义务。
并列主体义务核对
-/
def check_b04108c9d107_4 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护防洪工程设施和参加防汛抗洪"⟩
theorem rule_b04108c9d107_4 (e : Evidence) (p : Party) :
    review check_b04108c9d107_4 e p = .excepted ↔ named check_b04108c9d107_4 p ∧
      (e check_b04108c9d107_4).scope = .yes ∧ (e check_b04108c9d107_4).exception p = .yes :=
  exception_iff check_b04108c9d107_4 e p
example : tests check_b04108c9d107_4 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
