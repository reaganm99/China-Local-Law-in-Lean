import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第三十四条（节选）　相关主管部门及其工作人员在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由有关机关依法处理。
依法办理主体核对
-/
def check_8f469c6285a3_34 : Rule := ⟨"相关主管部门及其工作人员在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "有关机关", .assigned, "处理"⟩
theorem rule_8f469c6285a3_34 (e : Evidence) :
    review check_8f469c6285a3_34 e = .confirmed ↔ verified check_8f469c6285a3_34 e :=
  verified_iff check_8f469c6285a3_34 e
example : tests check_8f469c6285a3_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
