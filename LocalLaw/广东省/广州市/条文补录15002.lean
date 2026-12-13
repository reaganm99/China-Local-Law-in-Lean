import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第九条（节选）　重要湿地包括国际重要湿地、国家重要湿地、省级重要湿地和市级重要湿地，分别按照国家、省和本市规定的条件和程序予以认定。
转引依据与办理记录
-/
def check_67d15eb20b3b_9 : Rule :=
  ⟨"重要湿地包括国际重要湿地、国家重要湿地、省级重要湿地和市级重要湿地，分别", "国家、省和本市规定的条件和程序", "予以认定", .direct⟩
theorem rule_67d15eb20b3b_9 (e : Evidence) :
    documented check_67d15eb20b3b_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_67d15eb20b3b_9.matter = .yes ∧
      e.identified check_67d15eb20b3b_9.basis = .yes ∧ e.fits check_67d15eb20b3b_9.matter check_67d15eb20b3b_9.basis = .yes ∧
      condition check_67d15eb20b3b_9.mode e = true ∧ e.performed check_67d15eb20b3b_9.basis check_67d15eb20b3b_9.action = .yes :=
  documented_iff check_67d15eb20b3b_9 e
example : tests check_67d15eb20b3b_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
