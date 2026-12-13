import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十八条（节选）　在本条例施行前结婚，且婚后未生育又未收养子女的夫妻，仍可以按照《上海市计划生育条例》第二十七条的规定享受奖励待遇。
转引依据与办理记录
-/
def check_638d23623fa4_48 : Rule :=
  ⟨"在本条例施行前结婚，且婚后未生育又未收养子女的夫妻，仍可以", "《上海市计划生育条例》第二十七条的规定", "享受奖励待遇", .direct⟩
theorem rule_638d23623fa4_48 (e : Evidence) :
    documented check_638d23623fa4_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_638d23623fa4_48.matter = .yes ∧
      e.identified check_638d23623fa4_48.basis = .yes ∧ e.fits check_638d23623fa4_48.matter check_638d23623fa4_48.basis = .yes ∧
      condition check_638d23623fa4_48.mode e = true ∧ e.performed check_638d23623fa4_48.basis check_638d23623fa4_48.action = .yes :=
  documented_iff check_638d23623fa4_48 e
example : tests check_638d23623fa4_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
