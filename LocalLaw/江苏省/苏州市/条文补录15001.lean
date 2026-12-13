import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十条（节选）　保护和合理利用太湖渔业资源，并按照国家和省规定落实禁捕退捕要求，开展增殖放流活动。
转引依据与办理记录
-/
def check_a43f45a88a07_10 : Rule :=
  ⟨"保护和合理利用太湖渔业资源，并", "国家和省规定", "落实禁捕退捕要求，开展增殖放流活动", .direct⟩
theorem rule_a43f45a88a07_10 (e : Evidence) :
    documented check_a43f45a88a07_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_a43f45a88a07_10.matter = .yes ∧
      e.identified check_a43f45a88a07_10.basis = .yes ∧ e.fits check_a43f45a88a07_10.matter check_a43f45a88a07_10.basis = .yes ∧
      condition check_a43f45a88a07_10.mode e = true ∧ e.performed check_a43f45a88a07_10.basis check_a43f45a88a07_10.action = .yes :=
  documented_iff check_a43f45a88a07_10 e
example : tests check_a43f45a88a07_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
