import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第五条（节选）　经省人民政府农业、林业行政部门（以下统称注册机关）注册登记的园艺植物新品种，按照本条例给予保护。
转引依据与办理记录
-/
def check_d5fb545428a6_5 : Rule :=
  ⟨"经省人民政府农业、林业行政部门（以下统称注册机关）注册登记的园艺植物新品种，", "本条例", "给予保护", .direct⟩
theorem rule_d5fb545428a6_5 (e : Evidence) :
    documented check_d5fb545428a6_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5fb545428a6_5.matter = .yes ∧
      e.identified check_d5fb545428a6_5.basis = .yes ∧ e.fits check_d5fb545428a6_5.matter check_d5fb545428a6_5.basis = .yes ∧
      condition check_d5fb545428a6_5.mode e = true ∧ e.performed check_d5fb545428a6_5.basis check_d5fb545428a6_5.action = .yes :=
  documented_iff check_d5fb545428a6_5 e
example : tests check_d5fb545428a6_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十八条（节选）　确需出境的，按照国家有关规定办理审批手续。
转引依据与办理记录
-/
def check_771023c484ae_28 : Rule :=
  ⟨"确需出境的，", "国家有关规定", "办理审批手续", .direct⟩
theorem rule_771023c484ae_28 (e : Evidence) :
    documented check_771023c484ae_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_771023c484ae_28.matter = .yes ∧
      e.identified check_771023c484ae_28.basis = .yes ∧ e.fits check_771023c484ae_28.matter check_771023c484ae_28.basis = .yes ∧
      condition check_771023c484ae_28.mode e = true ∧ e.performed check_771023c484ae_28.basis check_771023c484ae_28.action = .yes :=
  documented_iff check_771023c484ae_28 e
example : tests check_771023c484ae_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
