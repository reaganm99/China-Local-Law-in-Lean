import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十一条（节选）　在紧急防汛期，防汛抗旱指挥机构应当依法采取应急措施。
依法履行事项核对
-/
def check_e4bb4907277a_31 : Rule := ⟨"在紧急防汛期，", "防汛抗旱指挥机构", .duty, "采取应急措施"⟩
theorem rule_e4bb4907277a_31 (e : Evidence) :
    review check_e4bb4907277a_31 e = .confirmed ↔ verified check_e4bb4907277a_31 e :=
  verified_iff check_e4bb4907277a_31 e
example : tests check_e4bb4907277a_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
