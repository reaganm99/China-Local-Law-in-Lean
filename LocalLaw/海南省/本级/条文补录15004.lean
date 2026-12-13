import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门依照《中华人民共和国食品安全法》和《中华人民共和国农产品质量安全法》等法律、法规的规定，负责农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理。
转引依据与办理记录
-/
def check_bd1d39290ad4_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "《中华人民共和国食品安全法》和《中华人民共和国农产品质量安全法》等法律、法规的规定", "负责农产品进入批发、零售市场或者生产加工企业后的质量安全监督管理", .direct⟩
theorem rule_bd1d39290ad4_4 (e : Evidence) :
    documented check_bd1d39290ad4_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd1d39290ad4_4.matter = .yes ∧
      e.identified check_bd1d39290ad4_4.basis = .yes ∧ e.fits check_bd1d39290ad4_4.matter check_bd1d39290ad4_4.basis = .yes ∧
      condition check_bd1d39290ad4_4.mode e = true ∧ e.performed check_bd1d39290ad4_4.basis check_bd1d39290ad4_4.action = .yes :=
  documented_iff check_bd1d39290ad4_4 e
example : tests check_bd1d39290ad4_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四条（节选）　征集女性公民服现役，依照国家有关规定执行。
转引依据与办理记录
-/
def check_01ae8465a5f7_4 : Rule :=
  ⟨"征集女性公民服现役，", "国家有关规定", "执行", .direct⟩
theorem rule_01ae8465a5f7_4 (e : Evidence) :
    documented check_01ae8465a5f7_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_01ae8465a5f7_4.matter = .yes ∧
      e.identified check_01ae8465a5f7_4.basis = .yes ∧ e.fits check_01ae8465a5f7_4.matter check_01ae8465a5f7_4.basis = .yes ∧
      condition check_01ae8465a5f7_4.mode e = true ∧ e.performed check_01ae8465a5f7_4.basis check_01ae8465a5f7_4.action = .yes :=
  documented_iff check_01ae8465a5f7_4 e
example : tests check_01ae8465a5f7_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
