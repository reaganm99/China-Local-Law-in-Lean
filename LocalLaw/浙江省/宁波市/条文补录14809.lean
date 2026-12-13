import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十七条（节选）　从事矛盾纠纷化解工作的单位发现当事人恶意串通，损害国家利益、集体利益或者他人合法权益的，应当根据具体情形决定不予受理、中止化解或者撤销相应文书。
转引依据与办理记录
-/
def check_0e4e72e7324c_37 : Rule :=
  ⟨"从事矛盾纠纷化解工作的单位发现当事人恶意串通，损害国家利益、集体利益或者他人合法权益的，应当", "具体情形决定", "不予受理、中止化解或者撤销相应文书", .direct⟩
theorem rule_0e4e72e7324c_37 (e : Evidence) :
    documented check_0e4e72e7324c_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e4e72e7324c_37.matter = .yes ∧
      e.identified check_0e4e72e7324c_37.basis = .yes ∧ e.fits check_0e4e72e7324c_37.matter check_0e4e72e7324c_37.basis = .yes ∧
      condition check_0e4e72e7324c_37.mode e = true ∧ e.performed check_0e4e72e7324c_37.basis check_0e4e72e7324c_37.action = .yes :=
  documented_iff check_0e4e72e7324c_37 e
example : tests check_0e4e72e7324c_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
