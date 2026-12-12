import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十五条（节选）　城市绿化行政主管部门或者其委托的园林绿化工程质量安全监督机构应当依法加强对城市绿化工程质量安全和竣工验收的监督管理。
依法履行事项核对
-/
def check_e84057daca7b_15 : Rule := ⟨"", "城市绿化行政主管部门或者其委托的园林绿化工程质量安全监督机构", .duty, "加强对城市绿化工程质量安全和竣工验收的监督管理"⟩
theorem rule_e84057daca7b_15 (e : Evidence) :
    review check_e84057daca7b_15 e = .confirmed ↔ verified check_e84057daca7b_15 e :=
  verified_iff check_e84057daca7b_15 e
example : tests check_e84057daca7b_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
