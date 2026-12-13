import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十条（节选）　单位和个人违反规定向村经济合作社收费、集资、罚款或者摊派的，由县级以上农民负担监督管理部门依法查处。
依法办理主体核对
-/
def check_edb23f184acc_40 : Rule := ⟨"单位和个人违反规定向村经济合作社收费、集资、罚款或者摊派的，", "县级以上农民负担监督管理部门", .assigned, "查处"⟩
theorem rule_edb23f184acc_40 (e : Evidence) :
    review check_edb23f184acc_40 e = .confirmed ↔ verified check_edb23f184acc_40 e :=
  verified_iff check_edb23f184acc_40 e
example : tests check_edb23f184acc_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
