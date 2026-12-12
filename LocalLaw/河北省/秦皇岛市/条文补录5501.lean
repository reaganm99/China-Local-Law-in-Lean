import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第十五条（节选）　市、区文物主管部门应当依法加强山海关古城文物本体以及周边环境的保护，组织编制、完善文物保护规划，通过数字化保护等科技手段提高文物保护水平。
依法履行事项核对
-/
def check_0dc296fb761a_15 : Rule := ⟨"", "市、区文物主管部门", .duty, "加强山海关古城文物本体以及周边环境的保护，组织编制、完善文物保护规划，通过数字化保护等科技手段提高文物保护水平"⟩
theorem rule_0dc296fb761a_15 (e : Evidence) :
    review check_0dc296fb761a_15 e = .confirmed ↔ verified check_0dc296fb761a_15 e :=
  verified_iff check_0dc296fb761a_15 e
example : tests check_0dc296fb761a_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
