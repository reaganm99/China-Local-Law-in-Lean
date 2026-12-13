import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第十二条（节选）　涉及专有部分的，由房屋安全责任人依法承担。
依法办理主体核对
-/
def check_60382a2061a4_12 : Rule := ⟨"涉及专有部分的，", "房屋安全责任人", .assigned, "承担"⟩
theorem rule_60382a2061a4_12 (e : Evidence) :
    review check_60382a2061a4_12 e = .confirmed ↔ verified check_60382a2061a4_12 e :=
  verified_iff check_60382a2061a4_12 e
example : tests check_60382a2061a4_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
