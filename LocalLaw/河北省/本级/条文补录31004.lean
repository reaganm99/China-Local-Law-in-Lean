import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十七条（节选）　河流、淀泊的水位或者流量达到规定的分洪标准，或者为保障防洪重点区域和设施的安全需要启用蓄滞洪区时，永定河泛区、小清河分洪区、文安洼、贾口洼、东淀、大名泛区等蓄滞洪区，按照国家防汛指挥机构批准的防御洪水方案执行；
明确转引的办理依据及事项
-/
def check_b1dc87ef592f_37 : Rule :=
  ⟨"河流、淀泊的水位或者流量达到规定的分洪标准，或者为保障防洪重点区域和设施的安全需要启用蓄滞洪区时，永定河泛区、小清河分洪区、文安洼、贾口洼、东淀、大名泛区等蓄滞洪区，", "国家防汛指挥机构批准的防御洪水方案", "执行", .direct⟩
theorem rule_b1dc87ef592f_37 (e : Evidence) :
    documented check_b1dc87ef592f_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_b1dc87ef592f_37.matter = .yes ∧
      e.identified check_b1dc87ef592f_37.basis = .yes ∧ e.fits check_b1dc87ef592f_37.matter check_b1dc87ef592f_37.basis = .yes ∧
      condition check_b1dc87ef592f_37.mode e = true ∧ e.performed check_b1dc87ef592f_37.basis check_b1dc87ef592f_37.action = .yes :=
  documented_iff check_b1dc87ef592f_37 e
example : tests check_b1dc87ef592f_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
