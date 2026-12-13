import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十五条（节选）　建设系统各专业部门形成的业务管理和业务技术档案，凡具有永久保存价值的，在本单位保管使用一至五年后，按照归档要求向市城建档案馆或者区、县（市）城建档案馆（室）移交。
转引依据与办理记录
-/
def check_0567c9cbefc0_15 : Rule :=
  ⟨"建设系统各专业部门形成的业务管理和业务技术档案，凡具有永久保存价值的，在本单位保管使用一至五年后，", "归档要求", "向市城建档案馆或者区、县（市）城建档案馆（室）移交", .direct⟩
theorem rule_0567c9cbefc0_15 (e : Evidence) :
    documented check_0567c9cbefc0_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_0567c9cbefc0_15.matter = .yes ∧
      e.identified check_0567c9cbefc0_15.basis = .yes ∧ e.fits check_0567c9cbefc0_15.matter check_0567c9cbefc0_15.basis = .yes ∧
      condition check_0567c9cbefc0_15.mode e = true ∧ e.performed check_0567c9cbefc0_15.basis check_0567c9cbefc0_15.action = .yes :=
  documented_iff check_0567c9cbefc0_15 e
example : tests check_0567c9cbefc0_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十一条（节选）　机关、团体、企业事业单位和其他组织以及个人，对档案所有权、管理权及档案范围的界定有争议的，按照管辖范围，由市或者县、区档案行政管理部门作出决定，并书面通知当事人。
转引依据与办理记录
-/
def check_f70145dd7620_21 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织以及个人，对档案所有权、管理权及档案范围的界定有争议的，", "管辖范围", "由市或者县、区档案行政管理部门作出决定，并书面通知当事人", .direct⟩
theorem rule_f70145dd7620_21 (e : Evidence) :
    documented check_f70145dd7620_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_f70145dd7620_21.matter = .yes ∧
      e.identified check_f70145dd7620_21.basis = .yes ∧ e.fits check_f70145dd7620_21.matter check_f70145dd7620_21.basis = .yes ∧
      condition check_f70145dd7620_21.mode e = true ∧ e.performed check_f70145dd7620_21.basis check_f70145dd7620_21.action = .yes :=
  documented_iff check_f70145dd7620_21 e
example : tests check_f70145dd7620_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十五条（节选）　在公共场所设立科普画廊、橱窗及开展科普宣传，经市人民政府科学技术行政主管部门认定并依照有关规定履行审批手续后，可减免收费。
转引依据与办理记录
-/
def check_8911e70accc4_35 : Rule :=
  ⟨"在公共场所设立科普画廊、橱窗及开展科普宣传，经市人民政府科学技术行政主管部门认定并", "有关规定", "履行审批手续后，可减免收费", .direct⟩
theorem rule_8911e70accc4_35 (e : Evidence) :
    documented check_8911e70accc4_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_8911e70accc4_35.matter = .yes ∧
      e.identified check_8911e70accc4_35.basis = .yes ∧ e.fits check_8911e70accc4_35.matter check_8911e70accc4_35.basis = .yes ∧
      condition check_8911e70accc4_35.mode e = true ∧ e.performed check_8911e70accc4_35.basis check_8911e70accc4_35.action = .yes :=
  documented_iff check_8911e70accc4_35 e
example : tests check_8911e70accc4_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
