import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十四条（节选）　无法协商一致，涉及业主共同决定事项的，由业主依法表决确定实施主体；
依法办理主体核对
-/
def check_5c2b80da91fe_14 : Rule := ⟨"无法协商一致，涉及业主共同决定事项的，", "业主", .assigned, "表决确定实施主体"⟩
theorem rule_5c2b80da91fe_14 (e : Evidence) :
    review check_5c2b80da91fe_14 e = .confirmed ↔ verified check_5c2b80da91fe_14 e :=
  verified_iff check_5c2b80da91fe_14 e
example : tests check_5c2b80da91fe_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
