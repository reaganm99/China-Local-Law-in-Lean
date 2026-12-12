import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十条（节选）　在土地供应前，由市、县（市、区）人民政府依法确定的单位按照规定开展有关评估和现状普查，形成评估结果和普查意见清单，在土地供应时一并交付用地单位。
依法办理主体核对
-/
def check_2def7840c361_30 : Rule := ⟨"在土地供应前，", "市、县（市、区）人民政府", .assigned, "确定的单位按照规定开展有关评估和现状普查，形成评估结果和普查意见清单，在土地供应时一并交付用地单位"⟩
theorem rule_2def7840c361_30 (e : Evidence) :
    review check_2def7840c361_30 e = .confirmed ↔ verified check_2def7840c361_30 e :=
  verified_iff check_2def7840c361_30 e
example : tests check_2def7840c361_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
