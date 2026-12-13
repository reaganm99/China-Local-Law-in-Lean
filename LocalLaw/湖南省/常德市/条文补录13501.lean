import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第三十七条（节选）　地方性法规解释草案经常务委员会会议审议后，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，再由法制委员会统一审议，提出地方性法规解释草案表决稿。
转引依据与办理记录
-/
def check_5754e60f6ea6_37 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议后，由常务委员会法制工作委员会", "常务委员会组成人员的审议意见", "进行修改，再由法制委员会统一审议，提出地方性法规解释草案表决稿", .direct⟩
theorem rule_5754e60f6ea6_37 (e : Evidence) :
    documented check_5754e60f6ea6_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_5754e60f6ea6_37.matter = .yes ∧
      e.identified check_5754e60f6ea6_37.basis = .yes ∧ e.fits check_5754e60f6ea6_37.matter check_5754e60f6ea6_37.basis = .yes ∧
      condition check_5754e60f6ea6_37.mode e = true ∧ e.performed check_5754e60f6ea6_37.basis check_5754e60f6ea6_37.action = .yes :=
  documented_iff check_5754e60f6ea6_37 e
example : tests check_5754e60f6ea6_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
