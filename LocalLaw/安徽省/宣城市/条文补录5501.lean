import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第十三条（节选）　城乡规划主管部门对城乡规划的实施进行监督管理，对违法建设出具认定意见，城市管理部门应当依法查处。
依法履行事项核对
-/
def check_48202f8019e7_13 : Rule := ⟨"城乡规划主管部门对城乡规划的实施进行监督管理，对违法建设出具认定意见，", "城市管理部门", .duty, "查处"⟩
theorem rule_48202f8019e7_13 (e : Evidence) :
    review check_48202f8019e7_13 e = .confirmed ↔ verified check_48202f8019e7_13 e :=
  verified_iff check_48202f8019e7_13 e
example : tests check_48202f8019e7_13 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
