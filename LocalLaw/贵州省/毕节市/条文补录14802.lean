import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第三十九条（节选）　城市规划区外的公园、道路等公共绿地的园林绿化管理，参照本条例执行。
参照依据与可比性记录
-/
def check_5ffff0f50957_39 : Rule :=
  ⟨"城市规划区外的公园、道路等公共绿地的园林绿化管理，", "本条例", "执行", .reference⟩
theorem rule_5ffff0f50957_39 (e : Evidence) :
    documented check_5ffff0f50957_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_5ffff0f50957_39.matter = .yes ∧
      e.identified check_5ffff0f50957_39.basis = .yes ∧ e.fits check_5ffff0f50957_39.matter check_5ffff0f50957_39.basis = .yes ∧
      condition check_5ffff0f50957_39.mode e = true ∧ e.performed check_5ffff0f50957_39.basis check_5ffff0f50957_39.action = .yes :=
  documented_iff check_5ffff0f50957_39 e
example : tests check_5ffff0f50957_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
