import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第八条（节选）　任何单位和个人都有依法保护白河水系水环境的义务，
并列主体义务核对
-/
def check_041fa2996583_8 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "依法保护白河水系水环境"⟩
theorem rule_041fa2996583_8 (e : Evidence) (p : Party) :
    review check_041fa2996583_8 e p = .excepted ↔ named check_041fa2996583_8 p ∧
      (e check_041fa2996583_8).scope = .yes ∧ (e check_041fa2996583_8).exception p = .yes :=
  exception_iff check_041fa2996583_8 e p
example : tests check_041fa2996583_8 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
