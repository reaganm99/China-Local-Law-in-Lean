import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十七条（节选）　市、县（市、区）人民政府，乡(镇)人民政府和街道办事处应当依法为当事人提供公平公正、便捷高效的纠纷化解服务。
依法履行事项核对
-/
def check_12f1d109c61f_27 : Rule := ⟨"市、县（市、区）人民政府，", "乡(镇)人民政府和街道办事处", .duty, "为当事人提供公平公正、便捷高效的纠纷化解服务"⟩
theorem rule_12f1d109c61f_27 (e : Evidence) :
    review check_12f1d109c61f_27 e = .confirmed ↔ verified check_12f1d109c61f_27 e :=
  verified_iff check_12f1d109c61f_27 e
example : tests check_12f1d109c61f_27 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
