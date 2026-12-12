import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二十八条（节选）　在大佛寺石窟保护范围或者建设控制地带内建设污染文物保护单位及其环境的设施的，由生态环境主管部门依法给予处罚。
依法办理主体核对
-/
def check_09534db470f8_28 : Rule := ⟨"在大佛寺石窟保护范围或者建设控制地带内建设污染文物保护单位及其环境的设施的，", "生态环境主管部门", .assigned, "给予处罚"⟩
theorem rule_09534db470f8_28 (e : Evidence) :
    review check_09534db470f8_28 e = .confirmed ↔ verified check_09534db470f8_28 e :=
  verified_iff check_09534db470f8_28 e
example : tests check_09534db470f8_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
