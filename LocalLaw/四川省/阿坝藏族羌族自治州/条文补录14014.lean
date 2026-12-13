import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十条（节选）　获得或者复查中保持称号的各级文明城市、文明单位、文明村镇、文明校园、文明家庭，按照中央和省、自治州有关规定给予奖励。
转引依据与办理记录
-/
def check_14bbec03dc81_30 : Rule :=
  ⟨"获得或者复查中保持称号的各级文明城市、文明单位、文明村镇、文明校园、文明家庭，", "中央和省、自治州有关规定", "给予奖励", .direct⟩
theorem rule_14bbec03dc81_30 (e : Evidence) :
    documented check_14bbec03dc81_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_14bbec03dc81_30.matter = .yes ∧
      e.identified check_14bbec03dc81_30.basis = .yes ∧ e.fits check_14bbec03dc81_30.matter check_14bbec03dc81_30.basis = .yes ∧
      condition check_14bbec03dc81_30.mode e = true ∧ e.performed check_14bbec03dc81_30.basis check_14bbec03dc81_30.action = .yes :=
  documented_iff check_14bbec03dc81_30 e
example : tests check_14bbec03dc81_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第七条（节选）　对文物保护工作中作出突出贡献的单位或者个人，按照国家有关规定给予精神鼓励或者物质奖励。
转引依据与办理记录
-/
def check_af0ef165764b_7 : Rule :=
  ⟨"对文物保护工作中作出突出贡献的单位或者个人，", "国家有关规定", "给予精神鼓励或者物质奖励", .direct⟩
theorem rule_af0ef165764b_7 (e : Evidence) :
    documented check_af0ef165764b_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_af0ef165764b_7.matter = .yes ∧
      e.identified check_af0ef165764b_7.basis = .yes ∧ e.fits check_af0ef165764b_7.matter check_af0ef165764b_7.basis = .yes ∧
      condition check_af0ef165764b_7.mode e = true ∧ e.performed check_af0ef165764b_7.basis check_af0ef165764b_7.action = .yes :=
  documented_iff check_af0ef165764b_7 e
example : tests check_af0ef165764b_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第五十一条（节选）　自治州人民政府应当根据本条例制定实施办法。
转引依据与办理记录
-/
def check_16a9b8ecc40f_51 : Rule :=
  ⟨"自治州人民政府应当", "本条例", "制定实施办法", .direct⟩
theorem rule_16a9b8ecc40f_51 (e : Evidence) :
    documented check_16a9b8ecc40f_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_16a9b8ecc40f_51.matter = .yes ∧
      e.identified check_16a9b8ecc40f_51.basis = .yes ∧ e.fits check_16a9b8ecc40f_51.matter check_16a9b8ecc40f_51.basis = .yes ∧
      condition check_16a9b8ecc40f_51.mode e = true ∧ e.performed check_16a9b8ecc40f_51.basis check_16a9b8ecc40f_51.action = .yes :=
  documented_iff check_16a9b8ecc40f_51 e
example : tests check_16a9b8ecc40f_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
