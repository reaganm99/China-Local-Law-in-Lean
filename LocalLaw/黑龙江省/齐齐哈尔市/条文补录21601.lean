import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十五条（节选）　贫困残疾人、重度残疾人缴纳城乡居民基本医疗保险，按照有关规定予以照顾。
明确转引的办理依据及事项
-/
def check_c2108b97db0c_35 : Rule :=
  ⟨"贫困残疾人、重度残疾人缴纳城乡居民基本医疗保险，", "有关规定", "予以照顾", .direct⟩
theorem rule_c2108b97db0c_35 (e : Evidence) :
    documented check_c2108b97db0c_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_c2108b97db0c_35.matter = .yes ∧
      e.identified check_c2108b97db0c_35.basis = .yes ∧ e.fits check_c2108b97db0c_35.matter check_c2108b97db0c_35.basis = .yes ∧
      condition check_c2108b97db0c_35.mode e = true ∧ e.performed check_c2108b97db0c_35.basis check_c2108b97db0c_35.action = .yes :=
  documented_iff check_c2108b97db0c_35 e
example : tests check_c2108b97db0c_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
