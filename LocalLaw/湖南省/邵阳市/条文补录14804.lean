import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十五条（节选）　新建公共建筑及新建桥梁、大型环卫设施等市政公用设施，应当按照相关标准和技术规范实施立体绿化。
转引依据与办理记录
-/
def check_20e99a3c1324_15 : Rule :=
  ⟨"新建公共建筑及新建桥梁、大型环卫设施等市政公用设施，应当", "相关标准和技术规范", "实施立体绿化", .direct⟩
theorem rule_20e99a3c1324_15 (e : Evidence) :
    documented check_20e99a3c1324_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_20e99a3c1324_15.matter = .yes ∧
      e.identified check_20e99a3c1324_15.basis = .yes ∧ e.fits check_20e99a3c1324_15.matter check_20e99a3c1324_15.basis = .yes ∧
      condition check_20e99a3c1324_15.mode e = true ∧ e.performed check_20e99a3c1324_15.basis check_20e99a3c1324_15.action = .yes :=
  documented_iff check_20e99a3c1324_15 e
example : tests check_20e99a3c1324_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
