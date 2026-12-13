import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第三十条（节选）　情节严重的，由州、县人民政府草原防火主管部门依法处罚。
依法办理主体核对
-/
def check_d4116681597b_30 : Rule := ⟨"情节严重的，", "州、县人民政府草原防火主管部门", .assigned, "处罚"⟩
theorem rule_d4116681597b_30 (e : Evidence) :
    review check_d4116681597b_30 e = .confirmed ↔ verified check_d4116681597b_30 e :=
  verified_iff check_d4116681597b_30 e
example : tests check_d4116681597b_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
