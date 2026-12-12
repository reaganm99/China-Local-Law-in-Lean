import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十九条（节选）　造成损失的，由管线工程建设单位依法承担赔偿责任。
依法办理主体核对
-/
def check_2321b96cf4fd_49 : Rule := ⟨"造成损失的，", "管线工程建设单位", .assigned, "承担赔偿责任"⟩
theorem rule_2321b96cf4fd_49 (e : Evidence) :
    review check_2321b96cf4fd_49 e = .confirmed ↔ verified check_2321b96cf4fd_49 e :=
  verified_iff check_2321b96cf4fd_49 e
example : tests check_2321b96cf4fd_49 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
