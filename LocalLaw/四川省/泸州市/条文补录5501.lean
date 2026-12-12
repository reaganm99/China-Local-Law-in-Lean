import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十四条（节选）　对新发现的红色资源信息、线索，由市、县（区）人民政府有关部门依法启动调查认定程序。
依法办理主体核对
-/
def check_4236045c0ac9_14 : Rule := ⟨"对新发现的红色资源信息、线索，", "市、县（区）人民政府有关部门", .assigned, "启动调查认定程序"⟩
theorem rule_4236045c0ac9_14 (e : Evidence) :
    review check_4236045c0ac9_14 e = .confirmed ↔ verified check_4236045c0ac9_14 e :=
  verified_iff check_4236045c0ac9_14 e
example : tests check_4236045c0ac9_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十一条（节选）　对不可移动红色资源建设控制地带内已经存在的与其历史风貌不相协调的建筑物、构筑物，市、县（区）人民政府应当依法治理。
依法履行事项核对
-/
def check_4236045c0ac9_21 : Rule := ⟨"对不可移动红色资源建设控制地带内已经存在的与其历史风貌不相协调的建筑物、构筑物，", "市、县（区）人民政府", .duty, "治理"⟩
theorem rule_4236045c0ac9_21 (e : Evidence) :
    review check_4236045c0ac9_21 e = .confirmed ↔ verified check_4236045c0ac9_21 e :=
  verified_iff check_4236045c0ac9_21 e
example : tests check_4236045c0ac9_21 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
