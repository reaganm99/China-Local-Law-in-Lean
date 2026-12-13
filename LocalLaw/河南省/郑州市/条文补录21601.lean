import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第五十二条（节选）　在市、县（市）城市规划区以外的国有土地范围内的房地产市场管理，按本条例执行。
明确转引的办理依据及事项
-/
def check_1f60d6f30c91_52 : Rule :=
  ⟨"在市、县（市）城市规划区以外的国有土地范围内的房地产市场管理，", "本条例", "执行", .direct⟩
theorem rule_1f60d6f30c91_52 (e : Evidence) :
    documented check_1f60d6f30c91_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f60d6f30c91_52.matter = .yes ∧
      e.identified check_1f60d6f30c91_52.basis = .yes ∧ e.fits check_1f60d6f30c91_52.matter check_1f60d6f30c91_52.basis = .yes ∧
      condition check_1f60d6f30c91_52.mode e = true ∧ e.performed check_1f60d6f30c91_52.basis check_1f60d6f30c91_52.action = .yes :=
  documented_iff check_1f60d6f30c91_52 e
example : tests check_1f60d6f30c91_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十五条（节选）　前款所列场所的具体周边距离，按省人民政府的规定执行。
明确转引的办理依据及事项
-/
def check_7acf1d803c0b_25 : Rule :=
  ⟨"前款所列场所的具体周边距离，", "省人民政府的规定", "执行", .direct⟩
theorem rule_7acf1d803c0b_25 (e : Evidence) :
    documented check_7acf1d803c0b_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_7acf1d803c0b_25.matter = .yes ∧
      e.identified check_7acf1d803c0b_25.basis = .yes ∧ e.fits check_7acf1d803c0b_25.matter check_7acf1d803c0b_25.basis = .yes ∧
      condition check_7acf1d803c0b_25.mode e = true ∧ e.performed check_7acf1d803c0b_25.basis check_7acf1d803c0b_25.action = .yes :=
  documented_iff check_7acf1d803c0b_25 e
example : tests check_7acf1d803c0b_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
