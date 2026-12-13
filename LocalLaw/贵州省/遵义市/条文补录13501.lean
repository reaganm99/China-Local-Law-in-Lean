import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三十八条（节选）　各县（市）集中式饮用水水源保护可以参照本条例的规定制定保护管理措施。
参照依据与可比性记录
-/
def check_45ea263bbe27_38 : Rule :=
  ⟨"各县（市）集中式饮用水水源保护可以", "本条例的规定", "制定保护管理措施", .reference⟩
theorem rule_45ea263bbe27_38 (e : Evidence) :
    documented check_45ea263bbe27_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_45ea263bbe27_38.matter = .yes ∧
      e.identified check_45ea263bbe27_38.basis = .yes ∧ e.fits check_45ea263bbe27_38.matter check_45ea263bbe27_38.basis = .yes ∧
      condition check_45ea263bbe27_38.mode e = true ∧ e.performed check_45ea263bbe27_38.basis check_45ea263bbe27_38.action = .yes :=
  documented_iff check_45ea263bbe27_38 e
example : tests check_45ea263bbe27_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三十一条（节选）　乡、村寨规划区内的违法建设需要强制拆除的，参照本条例第二十九条、第三十条规定的程序，由乡镇人民政府强制拆除。
参照依据与可比性记录
-/
def check_a47651b214d0_31 : Rule :=
  ⟨"乡、村寨规划区内的违法建设需要强制拆除的，", "本条例第二十九条、第三十条规定的程序", "由乡镇人民政府强制拆除", .reference⟩
theorem rule_a47651b214d0_31 (e : Evidence) :
    documented check_a47651b214d0_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_a47651b214d0_31.matter = .yes ∧
      e.identified check_a47651b214d0_31.basis = .yes ∧ e.fits check_a47651b214d0_31.matter check_a47651b214d0_31.basis = .yes ∧
      condition check_a47651b214d0_31.mode e = true ∧ e.performed check_a47651b214d0_31.basis check_a47651b214d0_31.action = .yes :=
  documented_iff check_a47651b214d0_31 e
example : tests check_a47651b214d0_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
