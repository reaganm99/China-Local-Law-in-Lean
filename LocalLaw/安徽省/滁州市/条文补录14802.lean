import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十七条（节选）　城市公共建筑物、高架道路、轨道交通等公共基础设施具备立体绿化条件的，应当按照有关标准和技术规范实施立体绿化。
转引依据与办理记录
-/
def check_49cd2bc0ffd3_17 : Rule :=
  ⟨"城市公共建筑物、高架道路、轨道交通等公共基础设施具备立体绿化条件的，应当", "有关标准和技术规范", "实施立体绿化", .direct⟩
theorem rule_49cd2bc0ffd3_17 (e : Evidence) :
    documented check_49cd2bc0ffd3_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_49cd2bc0ffd3_17.matter = .yes ∧
      e.identified check_49cd2bc0ffd3_17.basis = .yes ∧ e.fits check_49cd2bc0ffd3_17.matter check_49cd2bc0ffd3_17.basis = .yes ∧
      condition check_49cd2bc0ffd3_17.mode e = true ∧ e.performed check_49cd2bc0ffd3_17.basis check_49cd2bc0ffd3_17.action = .yes :=
  documented_iff check_49cd2bc0ffd3_17 e
example : tests check_49cd2bc0ffd3_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
