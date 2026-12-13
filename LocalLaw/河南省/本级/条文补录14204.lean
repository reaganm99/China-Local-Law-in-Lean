import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第一百条（节选）　《河南省黄河工程管理条例》、《河南省黄河防汛条例》、《河南省黄河河道管理条例》以及本省其他有关黄河保护的地方性法规，与本办法规定不一致的，按照本办法执行。
转引依据与办理记录
-/
def check_4cc19201a494_100 : Rule :=
  ⟨"《河南省黄河工程管理条例》、《河南省黄河防汛条例》、《河南省黄河河道管理条例》以及本省其他有关黄河保护的地方性法规，与本办法规定不一致的，", "本办法", "执行", .direct⟩
theorem rule_4cc19201a494_100 (e : Evidence) :
    documented check_4cc19201a494_100 e = true ↔ e.sameVersion = true ∧ e.inScope check_4cc19201a494_100.matter = .yes ∧
      e.identified check_4cc19201a494_100.basis = .yes ∧ e.fits check_4cc19201a494_100.matter check_4cc19201a494_100.basis = .yes ∧
      condition check_4cc19201a494_100.mode e = true ∧ e.performed check_4cc19201a494_100.basis check_4cc19201a494_100.action = .yes :=
  documented_iff check_4cc19201a494_100 e
example : tests check_4cc19201a494_100 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
