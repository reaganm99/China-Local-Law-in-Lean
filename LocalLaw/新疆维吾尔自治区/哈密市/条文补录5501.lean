import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十六条（节选）　无法协商一致，涉及业主共同决定事项的，由业主依法表决确定实施主体。
依法办理主体核对
-/
def check_cf8fad24ff9a_16 : Rule := ⟨"无法协商一致，涉及业主共同决定事项的，", "业主", .assigned, "表决确定实施主体"⟩
theorem rule_cf8fad24ff9a_16 (e : Evidence) :
    review check_cf8fad24ff9a_16 e = .confirmed ↔ verified check_cf8fad24ff9a_16 e :=
  verified_iff check_cf8fad24ff9a_16 e
example : tests check_cf8fad24ff9a_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
