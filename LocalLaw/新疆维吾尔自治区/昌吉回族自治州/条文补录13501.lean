import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依据《中华人民共和国文物保护法》及有关法律法规的规定予以执行。
转引依据与办理记录
-/
def check_557ac8777303_26 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "《中华人民共和国文物保护法》及有关法律法规的规定", "予以执行", .direct⟩
theorem rule_557ac8777303_26 (e : Evidence) :
    documented check_557ac8777303_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_557ac8777303_26.matter = .yes ∧
      e.identified check_557ac8777303_26.basis = .yes ∧ e.fits check_557ac8777303_26.matter check_557ac8777303_26.basis = .yes ∧
      condition check_557ac8777303_26.mode e = true ∧ e.performed check_557ac8777303_26.basis check_557ac8777303_26.action = .yes :=
  documented_iff check_557ac8777303_26 e
example : tests check_557ac8777303_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第十二条（节选）　国家级工业园区和农业园区总体规划和控制性详细规划，应当与城市或者县人民政府所在地镇的总体规划相衔接，由其管理机构会同所在地县（市）人民政府组织编制，按照法定程序报批。
转引依据与办理记录
-/
def check_da8b8b846083_12 : Rule :=
  ⟨"国家级工业园区和农业园区总体规划和控制性详细规划，应当与城市或者县人民政府所在地镇的总体规划相衔接，由其管理机构会同所在地县（市）人民政府组织编制，", "法定程序", "报批", .direct⟩
theorem rule_da8b8b846083_12 (e : Evidence) :
    documented check_da8b8b846083_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_da8b8b846083_12.matter = .yes ∧
      e.identified check_da8b8b846083_12.basis = .yes ∧ e.fits check_da8b8b846083_12.matter check_da8b8b846083_12.basis = .yes ∧
      condition check_da8b8b846083_12.mode e = true ∧ e.performed check_da8b8b846083_12.basis check_da8b8b846083_12.action = .yes :=
  documented_iff check_da8b8b846083_12 e
example : tests check_da8b8b846083_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
