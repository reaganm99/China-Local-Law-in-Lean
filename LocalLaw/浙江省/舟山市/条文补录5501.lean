import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十八条（节选）　民宿经营者或者其他有关人员在民宿建设和经营活动中违反法律、法规规定的，由有关部门依法处理。
依法办理主体核对
-/
def check_2c5f88ec1d8a_18 : Rule := ⟨"民宿经营者或者其他有关人员在民宿建设和经营活动中违反法律、法规规定的，", "有关部门", .assigned, "处理"⟩
theorem rule_2c5f88ec1d8a_18 (e : Evidence) :
    review check_2c5f88ec1d8a_18 e = .confirmed ↔ verified check_2c5f88ec1d8a_18 e :=
  verified_iff check_2c5f88ec1d8a_18 e
example : tests check_2c5f88ec1d8a_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
