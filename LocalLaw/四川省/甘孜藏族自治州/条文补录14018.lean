import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第五十二条（节选）　自治州人民政府可以根据本条例制定实施办法。
转引依据与办理记录
-/
def check_e735523eaed2_52 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_e735523eaed2_52 (e : Evidence) :
    documented check_e735523eaed2_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_e735523eaed2_52.matter = .yes ∧
      e.identified check_e735523eaed2_52.basis = .yes ∧ e.fits check_e735523eaed2_52.matter check_e735523eaed2_52.basis = .yes ∧
      condition check_e735523eaed2_52.mode e = true ∧ e.performed check_e735523eaed2_52.basis check_e735523eaed2_52.action = .yes :=
  documented_iff check_e735523eaed2_52 e
example : tests check_e735523eaed2_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十条（节选）　各级河湖长按照有关规定开展河湖巡查，组织协调与饮用水水源有关的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，监督政府相关部门履行饮用水水源保护法定职责，协调解决突出问题。
转引依据与办理记录
-/
def check_723ccc214c44_10 : Rule :=
  ⟨"各级河湖长", "有关规定", "开展河湖巡查，组织协调与饮用水水源有关的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，监督政府相关部门履行饮用水水源保护法定职责，协调解决突出问题", .direct⟩
theorem rule_723ccc214c44_10 (e : Evidence) :
    documented check_723ccc214c44_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_723ccc214c44_10.matter = .yes ∧
      e.identified check_723ccc214c44_10.basis = .yes ∧ e.fits check_723ccc214c44_10.matter check_723ccc214c44_10.basis = .yes ∧
      condition check_723ccc214c44_10.mode e = true ∧ e.performed check_723ccc214c44_10.basis check_723ccc214c44_10.action = .yes :=
  documented_iff check_723ccc214c44_10 e
example : tests check_723ccc214c44_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
