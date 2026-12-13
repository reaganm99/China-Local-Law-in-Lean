import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十六条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城乡规划主管部门应当依据控制性详细规划提出出让地块的规划条件，作为国有土地使用权出让合同的组成部分。
转引依据与办理记录
-/
def check_01de1bcc0d36_26 : Rule :=
  ⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城乡规划主管部门应当", "控制性详细规划提出出让地块的规划条件", "作为国有土地使用权出让合同的组成部分", .direct⟩
theorem rule_01de1bcc0d36_26 (e : Evidence) :
    documented check_01de1bcc0d36_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_01de1bcc0d36_26.matter = .yes ∧
      e.identified check_01de1bcc0d36_26.basis = .yes ∧ e.fits check_01de1bcc0d36_26.matter check_01de1bcc0d36_26.basis = .yes ∧
      condition check_01de1bcc0d36_26.mode e = true ∧ e.performed check_01de1bcc0d36_26.basis check_01de1bcc0d36_26.action = .yes :=
  documented_iff check_01de1bcc0d36_26 e
example : tests check_01de1bcc0d36_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四十六条（节选）　新建、改建、扩建幼儿园的，按照中小学建设的有关规定减免相关费用。
转引依据与办理记录
-/
def check_a2ace94286c2_46 : Rule :=
  ⟨"新建、改建、扩建幼儿园的，", "中小学建设的有关规定", "减免相关费用", .direct⟩
theorem rule_a2ace94286c2_46 (e : Evidence) :
    documented check_a2ace94286c2_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_a2ace94286c2_46.matter = .yes ∧
      e.identified check_a2ace94286c2_46.basis = .yes ∧ e.fits check_a2ace94286c2_46.matter check_a2ace94286c2_46.basis = .yes ∧
      condition check_a2ace94286c2_46.mode e = true ∧ e.performed check_a2ace94286c2_46.basis check_a2ace94286c2_46.action = .yes :=
  documented_iff check_a2ace94286c2_46 e
example : tests check_a2ace94286c2_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十一条（节选）　举报事项经核查属实的，按照有关规定对举报人给予奖励。
转引依据与办理记录
-/
def check_95956739203e_11 : Rule :=
  ⟨"举报事项经核查属实的，", "有关规定", "对举报人给予奖励", .direct⟩
theorem rule_95956739203e_11 (e : Evidence) :
    documented check_95956739203e_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_95956739203e_11.matter = .yes ∧
      e.identified check_95956739203e_11.basis = .yes ∧ e.fits check_95956739203e_11.matter check_95956739203e_11.basis = .yes ∧
      condition check_95956739203e_11.mode e = true ∧ e.performed check_95956739203e_11.basis check_95956739203e_11.action = .yes :=
  documented_iff check_95956739203e_11 e
example : tests check_95956739203e_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
