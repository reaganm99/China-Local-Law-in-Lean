import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第八条（节选）　参加本市城镇职工（居民）基本医疗保险的精神障碍者的医疗费用，按照国家、省和本市基本医疗保险的规定执行。
明确转引的办理依据及事项
-/
def check_61745e5b11f8_8 : Rule :=
  ⟨"参加本市城镇职工（居民）基本医疗保险的精神障碍者的医疗费用，", "国家、省和本市基本医疗保险的规定", "执行", .direct⟩
theorem rule_61745e5b11f8_8 (e : Evidence) :
    documented check_61745e5b11f8_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_61745e5b11f8_8.matter = .yes ∧
      e.identified check_61745e5b11f8_8.basis = .yes ∧ e.fits check_61745e5b11f8_8.matter check_61745e5b11f8_8.basis = .yes ∧
      condition check_61745e5b11f8_8.mode e = true ∧ e.performed check_61745e5b11f8_8.basis check_61745e5b11f8_8.action = .yes :=
  documented_iff check_61745e5b11f8_8 e
example : tests check_61745e5b11f8_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
