import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第九条（节选）　任何单位和个人都有保护城市防洪排涝工程设施和依法参加城市防洪排涝的义务。
并列主体义务核对
-/
def check_1d6a08926a99_9 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护城市防洪排涝工程设施和依法参加城市防洪排涝"⟩
theorem rule_1d6a08926a99_9 (e : Evidence) (p : Party) :
    review check_1d6a08926a99_9 e p = .excepted ↔ named check_1d6a08926a99_9 p ∧
      (e check_1d6a08926a99_9).scope = .yes ∧ (e check_1d6a08926a99_9).exception p = .yes :=
  exception_iff check_1d6a08926a99_9 e p
example : tests check_1d6a08926a99_9 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第六条（节选）　单位和个人应当结合自身实际积极参与、支持文明行为促进工作。
并列主体义务核对
-/
def check_f5323bec3bc2_6 : Rule := ⟨"单位和个人应当", .unit, .duty, "结合自身实际积极参与、支持文明行为促进工作"⟩
theorem rule_f5323bec3bc2_6 (e : Evidence) (p : Party) :
    review check_f5323bec3bc2_6 e p = .excepted ↔ named check_f5323bec3bc2_6 p ∧
      (e check_f5323bec3bc2_6).scope = .yes ∧ (e check_f5323bec3bc2_6).exception p = .yes :=
  exception_iff check_f5323bec3bc2_6 e p
example : tests check_f5323bec3bc2_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
