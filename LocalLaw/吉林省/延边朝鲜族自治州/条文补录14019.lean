import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十四条（节选）　自治州人民政府可以根据本条例制定具体管理办法。
转引依据与办理记录
-/
def check_ee8032f9c823_44 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定具体管理办法", .direct⟩
theorem rule_ee8032f9c823_44 (e : Evidence) :
    documented check_ee8032f9c823_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee8032f9c823_44.matter = .yes ∧
      e.identified check_ee8032f9c823_44.basis = .yes ∧ e.fits check_ee8032f9c823_44.matter check_ee8032f9c823_44.basis = .yes ∧
      condition check_ee8032f9c823_44.mode e = true ∧ e.performed check_ee8032f9c823_44.basis check_ee8032f9c823_44.action = .yes :=
  documented_iff check_ee8032f9c823_44 e
example : tests check_ee8032f9c823_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
