import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十三条（节选）　轨道交通建设用地由政府依法划拨。
依法办理主体核对
-/
def check_29712bb6cde3_13 : Rule := ⟨"轨道交通建设用地", "政府", .assigned, "划拨"⟩
theorem rule_29712bb6cde3_13 (e : Evidence) :
    review check_29712bb6cde3_13 e = .confirmed ↔ verified check_29712bb6cde3_13 e :=
  verified_iff check_29712bb6cde3_13 e
example : tests check_29712bb6cde3_13 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
