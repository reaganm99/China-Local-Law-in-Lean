import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十五条（节选）　任何单位和个人都有保护客运服务设施的义务。
并列主体义务核对
-/
def check_abe2e8cb0423_35 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护客运服务设施"⟩
theorem rule_abe2e8cb0423_35 (e : Evidence) (p : Party) :
    review check_abe2e8cb0423_35 e p = .excepted ↔ named check_abe2e8cb0423_35 p ∧
      (e check_abe2e8cb0423_35).scope = .yes ∧ (e check_abe2e8cb0423_35).exception p = .yes :=
  exception_iff check_abe2e8cb0423_35 e p
example : tests check_abe2e8cb0423_35 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五条（节选）　任何单位和个人都有保护城市道路的义务，
并列主体义务核对
-/
def check_40c423ded152_5 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护城市道路"⟩
theorem rule_40c423ded152_5 (e : Evidence) (p : Party) :
    review check_40c423ded152_5 e p = .excepted ↔ named check_40c423ded152_5 p ∧
      (e check_40c423ded152_5).scope = .yes ∧ (e check_40c423ded152_5).exception p = .yes :=
  exception_iff check_40c423ded152_5 e p
example : tests check_40c423ded152_5 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第九条（节选）　任何单位和个人都有保护城市防洪工程设施和依法参加城市防洪的义务。
并列主体义务核对
-/
def check_0baf3510cd0c_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护城市防洪工程设施和依法参加城市防洪"⟩
theorem rule_0baf3510cd0c_9 (e : Evidence) (p : Party) :
    review check_0baf3510cd0c_9 e p = .excepted ↔ named check_0baf3510cd0c_9 p ∧
      (e check_0baf3510cd0c_9).scope = .yes ∧ (e check_0baf3510cd0c_9).exception p = .yes :=
  exception_iff check_0baf3510cd0c_9 e p
example : tests check_0baf3510cd0c_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第六条（节选）　任何单位和个人都有依法使用市政工程设施的权利和保护市政工程设施的义务。
并列主体义务核对
-/
def check_626236e74fa5_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法使用市政工程设施的权利和保护市政工程设施"⟩
theorem rule_626236e74fa5_6 (e : Evidence) (p : Party) :
    review check_626236e74fa5_6 e p = .excepted ↔ named check_626236e74fa5_6 p ∧
      (e check_626236e74fa5_6).scope = .yes ∧ (e check_626236e74fa5_6).exception p = .yes :=
  exception_iff check_626236e74fa5_6 e p
example : tests check_626236e74fa5_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
