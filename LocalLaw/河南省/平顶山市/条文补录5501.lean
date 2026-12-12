import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十条（节选）　对符合条件的不动产登记申请，不动产登记机构应当依法向申请人办理不动产登记。
依法履行事项核对
-/
def check_64d87ce544c6_10 : Rule := ⟨"对符合条件的不动产登记申请，", "不动产登记机构", .duty, "向申请人办理不动产登记"⟩
theorem rule_64d87ce544c6_10 (e : Evidence) :
    review check_64d87ce544c6_10 e = .confirmed ↔ verified check_64d87ce544c6_10 e :=
  verified_iff check_64d87ce544c6_10 e
example : tests check_64d87ce544c6_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
