import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第九条（节选）　具体行政处罚事项由市、县（市）人民政府依法确定，并向社会公布。
依法办理主体核对
-/
def check_075d1a84ec31_9 : Rule := ⟨"具体行政处罚事项", "市、县（市）人民政府", .assigned, "确定，并向社会公布"⟩
theorem rule_075d1a84ec31_9 (e : Evidence) :
    review check_075d1a84ec31_9 e = .confirmed ↔ verified check_075d1a84ec31_9 e :=
  verified_iff check_075d1a84ec31_9 e
example : tests check_075d1a84ec31_9 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
