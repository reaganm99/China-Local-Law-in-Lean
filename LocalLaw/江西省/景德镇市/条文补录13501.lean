import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第三十六条（节选）　与御窑厂遗址相关的遗产要素的保护管理等活动参照本条例执行。
参照依据与可比性记录
-/
def check_8e12f0863989_36 : Rule :=
  ⟨"与御窑厂遗址相关的遗产要素的保护管理等活动", "本条例", "执行", .reference⟩
theorem rule_8e12f0863989_36 (e : Evidence) :
    documented check_8e12f0863989_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e12f0863989_36.matter = .yes ∧
      e.identified check_8e12f0863989_36.basis = .yes ∧ e.fits check_8e12f0863989_36.matter check_8e12f0863989_36.basis = .yes ∧
      condition check_8e12f0863989_36.mode e = true ∧ e.performed check_8e12f0863989_36.basis check_8e12f0863989_36.action = .yes :=
  documented_iff check_8e12f0863989_36 e
example : tests check_8e12f0863989_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
