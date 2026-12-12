import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三十二条（节选）　违反本办法规定，损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施、应急设施的，由市、县级生态环境等部门依法责令停止违法行为，修复原状；
依法办理主体核对
-/
def check_a11bec652210_32 : Rule := ⟨"违反本办法规定，损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施、应急设施的，", "市、县级生态环境等部门", .assigned, "责令停止违法行为，修复原状"⟩
theorem rule_a11bec652210_32 (e : Evidence) :
    review check_a11bec652210_32 e = .confirmed ↔ verified check_a11bec652210_32 e :=
  verified_iff check_a11bec652210_32 e
example : tests check_a11bec652210_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
