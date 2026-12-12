import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第九条（节选）　具体筹集办法和使用范围由太湖县人民政府依法按照国家有关规定另行制定。
依法办理主体核对
-/
def check_d08131d3167d_9 : Rule := ⟨"具体筹集办法和使用范围", "太湖县人民政府", .assigned, "按照国家有关规定另行制定"⟩
theorem rule_d08131d3167d_9 (e : Evidence) :
    review check_d08131d3167d_9 e = .confirmed ↔ verified check_d08131d3167d_9 e :=
  verified_iff check_d08131d3167d_9 e
example : tests check_d08131d3167d_9 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
