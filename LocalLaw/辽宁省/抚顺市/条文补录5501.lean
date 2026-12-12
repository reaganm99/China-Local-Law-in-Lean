import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第三十一条（节选）　自然资源、住房和城乡建设等部门应当依法对居家养老服务设施规划布局、规划设计、施工建设、验收等实施监督。
依法履行事项核对
-/
def check_2adb98857260_31 : Rule := ⟨"", "自然资源、住房和城乡建设等部门", .duty, "对居家养老服务设施规划布局、规划设计、施工建设、验收等实施监督"⟩
theorem rule_2adb98857260_31 (e : Evidence) :
    review check_2adb98857260_31 e = .confirmed ↔ verified check_2adb98857260_31 e :=
  verified_iff check_2adb98857260_31 e
example : tests check_2adb98857260_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十九条（节选）　涉及税收违法行为的，由税务机关依法处理；
依法办理主体核对
-/
def check_c890c1d4b3fe_19 : Rule := ⟨"涉及税收违法行为的，", "税务机关", .assigned, "处理"⟩
theorem rule_c890c1d4b3fe_19 (e : Evidence) :
    review check_c890c1d4b3fe_19 e = .confirmed ↔ verified check_c890c1d4b3fe_19 e :=
  verified_iff check_c890c1d4b3fe_19 e
example : tests check_c890c1d4b3fe_19 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
