import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十四条（节选）　违反本条例第十条规定的行为，依据《中华人民共和国食品安全法》《中华人民共和国产品质量法》《中华人民共和国商标法》《中华人民共和国广告法》等有关法律、法规处理。
转引依据与办理记录
-/
def check_5203a01d21d4_24 : Rule :=
  ⟨"违反本条例第十条规定的行为，", "《中华人民共和国食品安全法》《中华人民共和国产品质量法》《中华人民共和国商标法》《中华人民共和国广告法》等有关法律、法规", "处理", .direct⟩
theorem rule_5203a01d21d4_24 (e : Evidence) :
    documented check_5203a01d21d4_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_5203a01d21d4_24.matter = .yes ∧
      e.identified check_5203a01d21d4_24.basis = .yes ∧ e.fits check_5203a01d21d4_24.matter check_5203a01d21d4_24.basis = .yes ∧
      condition check_5203a01d21d4_24.mode e = true ∧ e.performed check_5203a01d21d4_24.basis check_5203a01d21d4_24.action = .yes :=
  documented_iff check_5203a01d21d4_24 e
example : tests check_5203a01d21d4_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
