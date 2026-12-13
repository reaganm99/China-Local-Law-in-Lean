import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第十六条（节选）　违反前款规定的，按照本条例相关规定处理。
转引依据与办理记录
-/
def check_433b3eab09f7_16 : Rule :=
  ⟨"违反前款规定的，", "本条例相关规定", "处理", .direct⟩
theorem rule_433b3eab09f7_16 (e : Evidence) :
    documented check_433b3eab09f7_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_433b3eab09f7_16.matter = .yes ∧
      e.identified check_433b3eab09f7_16.basis = .yes ∧ e.fits check_433b3eab09f7_16.matter check_433b3eab09f7_16.basis = .yes ∧
      condition check_433b3eab09f7_16.mode e = true ∧ e.performed check_433b3eab09f7_16.basis check_433b3eab09f7_16.action = .yes :=
  documented_iff check_433b3eab09f7_16 e
example : tests check_433b3eab09f7_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
