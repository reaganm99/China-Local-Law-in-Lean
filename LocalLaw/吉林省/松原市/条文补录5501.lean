import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十三条（节选）　因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当依法依规报经相关行业主管部门审批或者备案，并承担包括恢复、改建和采取临时措施在内的全部费用，且恢复和改建后仍需满足原海绵城市目标。
依法履行事项核对
-/
def check_cf90b48eede3_23 : Rule := ⟨"因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施的，", "建设单位", .duty, "依规报经相关行业主管部门审批或者备案，并承担包括恢复、改建和采取临时措施在内的全部费用，且恢复和改建后仍需满足原海绵城市目标"⟩
theorem rule_cf90b48eede3_23 (e : Evidence) :
    review check_cf90b48eede3_23 e = .confirmed ↔ verified check_cf90b48eede3_23 e :=
  verified_iff check_cf90b48eede3_23 e
example : tests check_cf90b48eede3_23 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
