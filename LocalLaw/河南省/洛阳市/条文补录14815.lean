import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十条（节选）　乡村集体企业职工民主权利的行使，可以参照《中华人民共和国城镇集体所有制企业条例》规定执行。
参照依据与可比性记录
-/
def check_7cbb41a6faf5_10 : Rule :=
  ⟨"乡村集体企业职工民主权利的行使，可以", "《中华人民共和国城镇集体所有制企业条例》规定", "执行", .reference⟩
theorem rule_7cbb41a6faf5_10 (e : Evidence) :
    documented check_7cbb41a6faf5_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_7cbb41a6faf5_10.matter = .yes ∧
      e.identified check_7cbb41a6faf5_10.basis = .yes ∧ e.fits check_7cbb41a6faf5_10.matter check_7cbb41a6faf5_10.basis = .yes ∧
      condition check_7cbb41a6faf5_10.mode e = true ∧ e.performed check_7cbb41a6faf5_10.basis check_7cbb41a6faf5_10.action = .yes :=
  documented_iff check_7cbb41a6faf5_10 e
example : tests check_7cbb41a6faf5_10 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十七条（节选）　实行企业化管理的事业单位职工的民主权利保障工作参照本条例执行。
参照依据与可比性记录
-/
def check_7cbb41a6faf5_27 : Rule :=
  ⟨"实行企业化管理的事业单位职工的民主权利保障工作", "本条例", "执行", .reference⟩
theorem rule_7cbb41a6faf5_27 (e : Evidence) :
    documented check_7cbb41a6faf5_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_7cbb41a6faf5_27.matter = .yes ∧
      e.identified check_7cbb41a6faf5_27.basis = .yes ∧ e.fits check_7cbb41a6faf5_27.matter check_7cbb41a6faf5_27.basis = .yes ∧
      condition check_7cbb41a6faf5_27.mode e = true ∧ e.performed check_7cbb41a6faf5_27.basis check_7cbb41a6faf5_27.action = .yes :=
  documented_iff check_7cbb41a6faf5_27 e
example : tests check_7cbb41a6faf5_27 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十八条（节选）　本市行政区域内其他见义勇为人员的保护和奖励，参照本条例执行。
参照依据与可比性记录
-/
def check_2cb6c1df2582_18 : Rule :=
  ⟨"本市行政区域内其他见义勇为人员的保护和奖励，", "本条例", "执行", .reference⟩
theorem rule_2cb6c1df2582_18 (e : Evidence) :
    documented check_2cb6c1df2582_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_2cb6c1df2582_18.matter = .yes ∧
      e.identified check_2cb6c1df2582_18.basis = .yes ∧ e.fits check_2cb6c1df2582_18.matter check_2cb6c1df2582_18.basis = .yes ∧
      condition check_2cb6c1df2582_18.mode e = true ∧ e.performed check_2cb6c1df2582_18.basis check_2cb6c1df2582_18.action = .yes :=
  documented_iff check_2cb6c1df2582_18 e
example : tests check_2cb6c1df2582_18 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
