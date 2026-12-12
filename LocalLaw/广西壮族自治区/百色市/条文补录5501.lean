import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第十二条（节选）　属于违法开办的，由县级人民政府依法处置。
依法办理主体核对
-/
def check_a218b639cc4c_12 : Rule := ⟨"属于违法开办的，", "县级人民政府", .assigned, "处置"⟩
theorem rule_a218b639cc4c_12 (e : Evidence) :
    review check_a218b639cc4c_12 e = .confirmed ↔ verified check_a218b639cc4c_12 e :=
  verified_iff check_a218b639cc4c_12 e
example : tests check_a218b639cc4c_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
