import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十五条（节选）　负有机动车停车管理职责的公职人员，在停车管理工作中不履行职责，由监察机关依法调查处置。
依法办理主体核对
-/
def check_32942594e3c1_35 : Rule := ⟨"负有机动车停车管理职责的公职人员，在停车管理工作中不履行职责，", "监察机关", .assigned, "调查处置"⟩
theorem rule_32942594e3c1_35 (e : Evidence) :
    review check_32942594e3c1_35 e = .confirmed ↔ verified check_32942594e3c1_35 e :=
  verified_iff check_32942594e3c1_35 e
example : tests check_32942594e3c1_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
