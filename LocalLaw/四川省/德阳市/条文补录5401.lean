import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第七条（节选）　单位和个人应当支持和参与文明行为促进工作。
并列主体义务核对
-/
def check_75944c281c74_7 : Rule := ⟨"单位和个人应当", .unit, .duty, "支持和参与文明行为促进工作"⟩
theorem rule_75944c281c74_7 (e : Evidence) (p : Party) :
    review check_75944c281c74_7 e p = .excepted ↔ named check_75944c281c74_7 p ∧
      (e check_75944c281c74_7).scope = .yes ∧ (e check_75944c281c74_7).exception p = .yes :=
  exception_iff check_75944c281c74_7 e p
example : tests check_75944c281c74_7 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
