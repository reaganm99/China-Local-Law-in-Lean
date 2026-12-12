import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第六条（节选）　任何单位和个人都有权就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询。
并列主体权利核对
-/
def check_a828623c4362_6 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "就涉及其利害关系的建设活动是否符合城乡规划向城乡规划主管部门进行查询"⟩
theorem rule_a828623c4362_6 (e : Evidence) (p : Party) :
    review check_a828623c4362_6 e p = .excepted ↔ named check_a828623c4362_6 p ∧
      (e check_a828623c4362_6).scope = .yes ∧ (e check_a828623c4362_6).exception p = .yes :=
  exception_iff check_a828623c4362_6 e p
example : tests check_a828623c4362_6 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第六条（节选）　任何单位和个人都有依法保护风景区资源、生态环境、设施的义务，
并列主体义务核对
-/
def check_0db1a9cfba58_6 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护风景区资源、生态环境、设施"⟩
theorem rule_0db1a9cfba58_6 (e : Evidence) (p : Party) :
    review check_0db1a9cfba58_6 e p = .excepted ↔ named check_0db1a9cfba58_6 p ∧
      (e check_0db1a9cfba58_6).scope = .yes ∧ (e check_0db1a9cfba58_6).exception p = .yes :=
  exception_iff check_0db1a9cfba58_6 e p
example : tests check_0db1a9cfba58_6 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
