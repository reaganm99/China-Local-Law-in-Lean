import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第四十四条（节选）　城市管理部门、城市管理相关部门之间对职权范围发生争议的，由同级人民政府依法明确。
依法办理主体核对
-/
def check_28ac0bec9152_44 : Rule := ⟨"城市管理部门、城市管理相关部门之间对职权范围发生争议的，", "同级人民政府", .assigned, "明确"⟩
theorem rule_28ac0bec9152_44 (e : Evidence) :
    review check_28ac0bec9152_44 e = .confirmed ↔ verified check_28ac0bec9152_44 e :=
  verified_iff check_28ac0bec9152_44 e
example : tests check_28ac0bec9152_44 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
