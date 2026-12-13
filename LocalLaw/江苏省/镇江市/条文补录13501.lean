import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第二十一条（节选）　违反前款规定的，依照《中华人民共和国生态环境法典》等有关规定处理。
转引依据与办理记录
-/
def check_1fdde00d4b74_21 : Rule :=
  ⟨"违反前款规定的，", "《中华人民共和国生态环境法典》等有关规定", "处理", .direct⟩
theorem rule_1fdde00d4b74_21 (e : Evidence) :
    documented check_1fdde00d4b74_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_1fdde00d4b74_21.matter = .yes ∧
      e.identified check_1fdde00d4b74_21.basis = .yes ∧ e.fits check_1fdde00d4b74_21.matter check_1fdde00d4b74_21.basis = .yes ∧
      condition check_1fdde00d4b74_21.mode e = true ∧ e.performed check_1fdde00d4b74_21.basis check_1fdde00d4b74_21.action = .yes :=
  documented_iff check_1fdde00d4b74_21 e
example : tests check_1fdde00d4b74_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
