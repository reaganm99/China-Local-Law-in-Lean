import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十八条（节选）　对在茶产业发展中做出突出贡献的单位和个人，州、县（市）人民政府应当按照国家和省有关规定给予奖励。
转引依据与办理记录
-/
def check_da81aaf6bfe0_18 : Rule :=
  ⟨"对在茶产业发展中做出突出贡献的单位和个人，州、县（市）人民政府应当", "国家和省有关规定", "给予奖励", .direct⟩
theorem rule_da81aaf6bfe0_18 (e : Evidence) :
    documented check_da81aaf6bfe0_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_da81aaf6bfe0_18.matter = .yes ∧
      e.identified check_da81aaf6bfe0_18.basis = .yes ∧ e.fits check_da81aaf6bfe0_18.matter check_da81aaf6bfe0_18.basis = .yes ∧
      condition check_da81aaf6bfe0_18.mode e = true ∧ e.performed check_da81aaf6bfe0_18.basis check_da81aaf6bfe0_18.action = .yes :=
  documented_iff check_da81aaf6bfe0_18 e
example : tests check_da81aaf6bfe0_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第三十条（节选）　对在爱国卫生工作中做出突出贡献的单位和个人，州、县（市）人民政府应当按照国家和省有关规定给予褒扬、激励。
转引依据与办理记录
-/
def check_5dcd7165284e_30 : Rule :=
  ⟨"对在爱国卫生工作中做出突出贡献的单位和个人，州、县（市）人民政府应当", "国家和省有关规定", "给予褒扬、激励", .direct⟩
theorem rule_5dcd7165284e_30 (e : Evidence) :
    documented check_5dcd7165284e_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_5dcd7165284e_30.matter = .yes ∧
      e.identified check_5dcd7165284e_30.basis = .yes ∧ e.fits check_5dcd7165284e_30.matter check_5dcd7165284e_30.basis = .yes ∧
      condition check_5dcd7165284e_30.mode e = true ∧ e.performed check_5dcd7165284e_30.basis check_5dcd7165284e_30.action = .yes :=
  documented_iff check_5dcd7165284e_30 e
example : tests check_5dcd7165284e_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十条（节选）　因公共利益需要，调整饮用水水源保护区和保护范围的，应当按照原划定程序报请批准或者备案。
转引依据与办理记录
-/
def check_ed6b243ef825_10 : Rule :=
  ⟨"因公共利益需要，调整饮用水水源保护区和保护范围的，应当", "原划定程序", "报请批准或者备案", .direct⟩
theorem rule_ed6b243ef825_10 (e : Evidence) :
    documented check_ed6b243ef825_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_ed6b243ef825_10.matter = .yes ∧
      e.identified check_ed6b243ef825_10.basis = .yes ∧ e.fits check_ed6b243ef825_10.matter check_ed6b243ef825_10.basis = .yes ∧
      condition check_ed6b243ef825_10.mode e = true ∧ e.performed check_ed6b243ef825_10.basis check_ed6b243ef825_10.action = .yes :=
  documented_iff check_ed6b243ef825_10 e
example : tests check_ed6b243ef825_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
