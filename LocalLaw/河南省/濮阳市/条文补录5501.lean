import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二十条（节选）　造成其他损失的，由建设单位依法赔偿。
依法办理主体核对
-/
def check_076c07539ec0_20 : Rule := ⟨"造成其他损失的，", "建设单位", .assigned, "赔偿"⟩
theorem rule_076c07539ec0_20 (e : Evidence) :
    review check_076c07539ec0_20 e = .confirmed ↔ verified check_076c07539ec0_20 e :=
  verified_iff check_076c07539ec0_20 e
example : tests check_076c07539ec0_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
