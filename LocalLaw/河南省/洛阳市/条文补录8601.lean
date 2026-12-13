import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十二条（节选）　禁止在伊洛河干流岸线管控范围内新建、改建、扩建尾矿库，但是以提升安全水平、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_935c4c01bb83_12 : Rule :=
  ⟨"", .ban, "在伊洛河干流岸线管控范围内新建、改建、扩建尾矿库", "以提升安全水平、生态环境保护水平为目的的改建"⟩
theorem rule_935c4c01bb83_12 (e : Evidence) :
    (review check_935c4c01bb83_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_935c4c01bb83_12.exception = .yes) ∧
    (review check_935c4c01bb83_12 e = ordinary check_935c4c01bb83_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_935c4c01bb83_12.exception = .no ∧ e.happened check_935c4c01bb83_12.action = .yes) :=
  ⟨exception_iff check_935c4c01bb83_12 e, main_iff check_935c4c01bb83_12 e⟩
example : tests check_935c4c01bb83_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
