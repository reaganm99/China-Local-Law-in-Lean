import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十二条（节选）　除管理文物的单位外，其他任何单位或个人不得对古代石刻、壁画拓印、临摹。
禁止事项明示除外核对
-/
def check_68dcd8146f67_32 : Rule :=
  ⟨"其他任何单位或个人", .ban, "对古代石刻、壁画拓印、临摹", "管理文物的单位"⟩
theorem rule_68dcd8146f67_32 (e : Evidence) :
    (review check_68dcd8146f67_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_68dcd8146f67_32.exception = .yes) ∧
    (review check_68dcd8146f67_32 e = ordinary check_68dcd8146f67_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_68dcd8146f67_32.exception = .no ∧ e.happened check_68dcd8146f67_32.action = .yes) :=
  ⟨exception_iff check_68dcd8146f67_32 e, main_iff check_68dcd8146f67_32 e⟩
example : tests check_68dcd8146f67_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
