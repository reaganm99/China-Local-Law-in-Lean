import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十六条（节选）　未经许可擅自经营的，由负责许可的部门依法予以处理。
依法办理主体核对
-/
def check_3e788260db51_26 : Rule := ⟨"未经许可擅自经营的，", "负责许可的部门", .assigned, "予以处理"⟩
theorem rule_3e788260db51_26 (e : Evidence) :
    review check_3e788260db51_26 e = .confirmed ↔ verified check_3e788260db51_26 e :=
  verified_iff check_3e788260db51_26 e
example : tests check_3e788260db51_26 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
