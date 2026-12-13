import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第四十六条（节选）　涉及国家秘密的信息化工程建设和管理，按照国家保密有关规定执行。
明确转引的办理依据及事项
-/
def check_ad01ba2e01b0_46 : Rule :=
  ⟨"涉及国家秘密的信息化工程建设和管理，", "国家保密有关规定", "执行", .direct⟩
theorem rule_ad01ba2e01b0_46 (e : Evidence) :
    documented check_ad01ba2e01b0_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_ad01ba2e01b0_46.matter = .yes ∧
      e.identified check_ad01ba2e01b0_46.basis = .yes ∧ e.fits check_ad01ba2e01b0_46.matter check_ad01ba2e01b0_46.basis = .yes ∧
      condition check_ad01ba2e01b0_46.mode e = true ∧ e.performed check_ad01ba2e01b0_46.basis check_ad01ba2e01b0_46.action = .yes :=
  documented_iff check_ad01ba2e01b0_46 e
example : tests check_ad01ba2e01b0_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十条（节选）　役前教育的时间、内容、方式以及相关保障等按照省人民政府征兵办公室有关规定执行。
明确转引的办理依据及事项
-/
def check_26decd41d314_20 : Rule :=
  ⟨"役前教育的时间、内容、方式以及相关保障等", "省人民政府征兵办公室有关规定", "执行", .direct⟩
theorem rule_26decd41d314_20 (e : Evidence) :
    documented check_26decd41d314_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_26decd41d314_20.matter = .yes ∧
      e.identified check_26decd41d314_20.basis = .yes ∧ e.fits check_26decd41d314_20.matter check_26decd41d314_20.basis = .yes ∧
      condition check_26decd41d314_20.mode e = true ∧ e.performed check_26decd41d314_20.basis check_26decd41d314_20.action = .yes :=
  documented_iff check_26decd41d314_20 e
example : tests check_26decd41d314_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
