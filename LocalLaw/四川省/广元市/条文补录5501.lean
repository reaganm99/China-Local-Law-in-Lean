import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十八条（节选）　擅自移动、损毁皇泽寺和千佛崖摩崖造像界碑界桩和标志标识等设施的，由市人民政府文物行政部门依法给予行政处罚。
依法办理主体核对
-/
def check_c754e6bd564d_28 : Rule := ⟨"擅自移动、损毁皇泽寺和千佛崖摩崖造像界碑界桩和标志标识等设施的，", "市人民政府文物行政部门", .assigned, "给予行政处罚"⟩
theorem rule_c754e6bd564d_28 (e : Evidence) :
    review check_c754e6bd564d_28 e = .confirmed ↔ verified check_c754e6bd564d_28 e :=
  verified_iff check_c754e6bd564d_28 e
example : tests check_c754e6bd564d_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十九条（节选）　在皇泽寺和千佛崖摩崖造像保护范围和建设控制地带内建设污染文物保护单位及其环境的设施的，由生态环境主管部门依法给予处罚。
依法办理主体核对
-/
def check_c754e6bd564d_29 : Rule := ⟨"在皇泽寺和千佛崖摩崖造像保护范围和建设控制地带内建设污染文物保护单位及其环境的设施的，", "生态环境主管部门", .assigned, "给予处罚"⟩
theorem rule_c754e6bd564d_29 (e : Evidence) :
    review check_c754e6bd564d_29 e = .confirmed ↔ verified check_c754e6bd564d_29 e :=
  verified_iff check_c754e6bd564d_29 e
example : tests check_c754e6bd564d_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
