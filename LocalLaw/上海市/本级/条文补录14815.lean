import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十六条（节选）　华侨中来沪定居工作或者创新创业被认定为高层次人才、原户籍注销地非本市的，其本人、随同其回国的配偶、子女或者国内随同其调动、迁移的配偶以及其十六周岁以下或者在普通中学就读的子女，可以按照本市有关规定，向市人力资源社会保障部门申请办理本市常住户口或者《上海市居住证》。
转引依据与办理记录
-/
def check_16b1c498444e_26 : Rule :=
  ⟨"华侨中来沪定居工作或者创新创业被认定为高层次人才、原户籍注销地非本市的，其本人、随同其回国的配偶、子女或者国内随同其调动、迁移的配偶以及其十六周岁以下或者在普通中学就读的子女，可以", "本市有关规定", "向市人力资源社会保障部门申请办理本市常住户口或者《上海市居住证》", .direct⟩
theorem rule_16b1c498444e_26 (e : Evidence) :
    documented check_16b1c498444e_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_16b1c498444e_26.matter = .yes ∧
      e.identified check_16b1c498444e_26.basis = .yes ∧ e.fits check_16b1c498444e_26.matter check_16b1c498444e_26.basis = .yes ∧
      condition check_16b1c498444e_26.mode e = true ∧ e.performed check_16b1c498444e_26.basis check_16b1c498444e_26.action = .yes :=
  documented_iff check_16b1c498444e_26 e
example : tests check_16b1c498444e_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十四条（节选）　建设工程开工应当按照国家有关规定，取得施工许可。
转引依据与办理记录
-/
def check_0520e5e1d2ae_14 : Rule :=
  ⟨"建设工程开工应当", "国家有关规定", "取得施工许可", .direct⟩
theorem rule_0520e5e1d2ae_14 (e : Evidence) :
    documented check_0520e5e1d2ae_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_0520e5e1d2ae_14.matter = .yes ∧
      e.identified check_0520e5e1d2ae_14.basis = .yes ∧ e.fits check_0520e5e1d2ae_14.matter check_0520e5e1d2ae_14.basis = .yes ∧
      condition check_0520e5e1d2ae_14.mode e = true ∧ e.performed check_0520e5e1d2ae_14.basis check_0520e5e1d2ae_14.action = .yes :=
  documented_iff check_0520e5e1d2ae_14 e
example : tests check_0520e5e1d2ae_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第六十四条（节选）　建设工程新建、改建、扩建、修缮或者拆除中产生的弃料和其他废弃物，以及房屋装饰装修过程中产生的弃料和其他废弃物，其投放、收集、运输和处置，按照国家和本市建筑垃圾相关规定处理。
转引依据与办理记录
-/
def check_247de5fb2342_64 : Rule :=
  ⟨"建设工程新建、改建、扩建、修缮或者拆除中产生的弃料和其他废弃物，以及房屋装饰装修过程中产生的弃料和其他废弃物，其投放、收集、运输和处置，", "国家和本市建筑垃圾相关规定", "处理", .direct⟩
theorem rule_247de5fb2342_64 (e : Evidence) :
    documented check_247de5fb2342_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_247de5fb2342_64.matter = .yes ∧
      e.identified check_247de5fb2342_64.basis = .yes ∧ e.fits check_247de5fb2342_64.matter check_247de5fb2342_64.basis = .yes ∧
      condition check_247de5fb2342_64.mode e = true ∧ e.performed check_247de5fb2342_64.basis check_247de5fb2342_64.action = .yes :=
  documented_iff check_247de5fb2342_64 e
example : tests check_247de5fb2342_64 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
