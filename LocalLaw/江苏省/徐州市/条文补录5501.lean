import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第四十九条（节选）　市、县（市）、区物业管理主管部门应当依法将业主、物业服务企业、项目负责人的信用信息记录、归集、录入公共信用系统；
依法履行事项核对
-/
def check_80715d826da0_49 : Rule := ⟨"", "市、县（市）、区物业管理主管部门", .duty, "将业主、物业服务企业、项目负责人的信用信息记录、归集、录入公共信用系统"⟩
theorem rule_80715d826da0_49 (e : Evidence) :
    review check_80715d826da0_49 e = .confirmed ↔ verified check_80715d826da0_49 e :=
  verified_iff check_80715d826da0_49 e
example : tests check_80715d826da0_49 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第四十五条（节选）　因撤销行政许可给当事人合法权益造成损失的，由作出许可的机关依法赔偿。
依法办理主体核对
-/
def check_759c76a728db_45 : Rule := ⟨"因撤销行政许可给当事人合法权益造成损失的，", "作出许可的机关", .assigned, "赔偿"⟩
theorem rule_759c76a728db_45 (e : Evidence) :
    review check_759c76a728db_45 e = .confirmed ↔ verified check_759c76a728db_45 e :=
  verified_iff check_759c76a728db_45 e
example : tests check_759c76a728db_45 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第十六条（节选）　设立农贸市场，农贸市场经营管理者应当依法申请办理企业登记。
依法履行事项核对
-/
def check_43566d1db24d_16 : Rule := ⟨"设立农贸市场，", "农贸市场经营管理者", .duty, "申请办理企业登记"⟩
theorem rule_43566d1db24d_16 (e : Evidence) :
    review check_43566d1db24d_16 e = .confirmed ↔ verified check_43566d1db24d_16 e :=
  verified_iff check_43566d1db24d_16 e
example : tests check_43566d1db24d_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
