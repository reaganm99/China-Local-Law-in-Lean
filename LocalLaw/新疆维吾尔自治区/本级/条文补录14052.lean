import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十一条（节选）　情节严重的，由原发证部门依法吊销其执业许可证件。
依法办理主体核对
-/
def check_ff72401dd178_51 : Rule := ⟨"情节严重的，", "原发证部门", .assigned, "吊销其执业许可证件"⟩
theorem rule_ff72401dd178_51 (e : Evidence) :
    review check_ff72401dd178_51 e = .confirmed ↔ verified check_ff72401dd178_51 e :=
  verified_iff check_ff72401dd178_51 e
example : tests check_ff72401dd178_51 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
