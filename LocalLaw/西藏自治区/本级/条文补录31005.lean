import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十七条（节选）　跨市(地)江河水位或者流量达到规定的分洪标准，需要启用蓄滞洪区，由自治区防汛指挥机构按照自治区人民政府批准的防御洪水方案执行；
明确转引的办理依据及事项
-/
def check_ccf0a55f88fc_27 : Rule :=
  ⟨"跨市(地)江河水位或者流量达到规定的分洪标准，需要启用蓄滞洪区，由自治区防汛指挥机构", "自治区人民政府批准的防御洪水方案", "执行", .direct⟩
theorem rule_ccf0a55f88fc_27 (e : Evidence) :
    documented check_ccf0a55f88fc_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_ccf0a55f88fc_27.matter = .yes ∧
      e.identified check_ccf0a55f88fc_27.basis = .yes ∧ e.fits check_ccf0a55f88fc_27.matter check_ccf0a55f88fc_27.basis = .yes ∧
      condition check_ccf0a55f88fc_27.mode e = true ∧ e.performed check_ccf0a55f88fc_27.basis check_ccf0a55f88fc_27.action = .yes :=
  documented_iff check_ccf0a55f88fc_27 e
example : tests check_ccf0a55f88fc_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
