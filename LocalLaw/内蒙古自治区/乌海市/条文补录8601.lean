import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十六条（节选）　禁止在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库；但是以提升安全水平、生态环境保护水平为目的的改建除外。
禁止事项明示除外核对
-/
def check_913cf19ad073_16 : Rule :=
  ⟨"", .ban, "在黄河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库", "以提升安全水平、生态环境保护水平为目的的改建"⟩
theorem rule_913cf19ad073_16 (e : Evidence) :
    (review check_913cf19ad073_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_913cf19ad073_16.exception = .yes) ∧
    (review check_913cf19ad073_16 e = ordinary check_913cf19ad073_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_913cf19ad073_16.exception = .no ∧ e.happened check_913cf19ad073_16.action = .yes) :=
  ⟨exception_iff check_913cf19ad073_16 e, main_iff check_913cf19ad073_16 e⟩
example : tests check_913cf19ad073_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
