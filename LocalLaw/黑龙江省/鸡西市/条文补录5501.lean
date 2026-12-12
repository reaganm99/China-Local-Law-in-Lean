import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二十七条（节选）　有关部门工作人员在城市二次供水管理中存在滥用职权、徇私舞弊、玩忽职守行为的，由其所在单位或相关部门依法依规予以处理。
依法办理主体核对
-/
def check_8bd34c755d81_27 : Rule := ⟨"有关部门工作人员在城市二次供水管理中存在滥用职权、徇私舞弊、玩忽职守行为的，", "其所在单位或相关部门", .assigned, "依规予以处理"⟩
theorem rule_8bd34c755d81_27 (e : Evidence) :
    review check_8bd34c755d81_27 e = .confirmed ↔ verified check_8bd34c755d81_27 e :=
  verified_iff check_8bd34c755d81_27 e
example : tests check_8bd34c755d81_27 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
