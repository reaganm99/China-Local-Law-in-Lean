import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四十四条（节选）　科学技术研究开发机构、高等院校面向企业开展的技术开发、技术咨询、技术转让、技术服务等收益，视为科技成果转化收益并依照有关规定进行奖励。
转引依据与办理记录
-/
def check_cbd3cffa2f55_44 : Rule :=
  ⟨"科学技术研究开发机构、高等院校面向企业开展的技术开发、技术咨询、技术转让、技术服务等收益，视为科技成果转化收益并", "有关规定", "进行奖励", .direct⟩
theorem rule_cbd3cffa2f55_44 (e : Evidence) :
    documented check_cbd3cffa2f55_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_cbd3cffa2f55_44.matter = .yes ∧
      e.identified check_cbd3cffa2f55_44.basis = .yes ∧ e.fits check_cbd3cffa2f55_44.matter check_cbd3cffa2f55_44.basis = .yes ∧
      condition check_cbd3cffa2f55_44.mode e = true ∧ e.performed check_cbd3cffa2f55_44.basis check_cbd3cffa2f55_44.action = .yes :=
  documented_iff check_cbd3cffa2f55_44 e
example : tests check_cbd3cffa2f55_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
