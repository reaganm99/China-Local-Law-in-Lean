import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第三十八条（节选）　违反本条例第二十条第二项、第三项规定的，依照《中华人民共和国生态环境法典》的规定处理。
转引依据与办理记录
-/
def check_44fc5c5e9d0f_38 : Rule :=
  ⟨"违反本条例第二十条第二项、第三项规定的，", "《中华人民共和国生态环境法典》的规定", "处理", .direct⟩
theorem rule_44fc5c5e9d0f_38 (e : Evidence) :
    documented check_44fc5c5e9d0f_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_44fc5c5e9d0f_38.matter = .yes ∧
      e.identified check_44fc5c5e9d0f_38.basis = .yes ∧ e.fits check_44fc5c5e9d0f_38.matter check_44fc5c5e9d0f_38.basis = .yes ∧
      condition check_44fc5c5e9d0f_38.mode e = true ∧ e.performed check_44fc5c5e9d0f_38.basis check_44fc5c5e9d0f_38.action = .yes :=
  documented_iff check_44fc5c5e9d0f_38 e
example : tests check_44fc5c5e9d0f_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
