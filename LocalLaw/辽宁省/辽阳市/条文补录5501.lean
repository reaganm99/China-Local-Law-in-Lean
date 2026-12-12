import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十五条（节选）　在城市、镇规划区内，违反规划管理的建设行为由城市管理综合执法部门依法处理。
依法办理主体核对
-/
def check_bfe44ea86808_55 : Rule := ⟨"在城市、镇规划区内，违反规划管理的建设行为", "城市管理综合执法部门", .assigned, "处理"⟩
theorem rule_bfe44ea86808_55 (e : Evidence) :
    review check_bfe44ea86808_55 e = .confirmed ↔ verified check_bfe44ea86808_55 e :=
  verified_iff check_bfe44ea86808_55 e
example : tests check_bfe44ea86808_55 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
