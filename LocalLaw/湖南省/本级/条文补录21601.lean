import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十八条（节选）　县级以上人民政府建设行政主管部门和交通、水利等行政主管部门，按照法定权限制定建设工程重大质量安全事故应急预案，并组织实施。
明确转引的办理依据及事项
-/
def check_c7d028f60503_38 : Rule :=
  ⟨"县级以上人民政府建设行政主管部门和交通、水利等行政主管部门，", "法定权限", "制定建设工程重大质量安全事故应急预案，并组织实施", .direct⟩
theorem rule_c7d028f60503_38 (e : Evidence) :
    documented check_c7d028f60503_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_c7d028f60503_38.matter = .yes ∧
      e.identified check_c7d028f60503_38.basis = .yes ∧ e.fits check_c7d028f60503_38.matter check_c7d028f60503_38.basis = .yes ∧
      condition check_c7d028f60503_38.mode e = true ∧ e.performed check_c7d028f60503_38.basis check_c7d028f60503_38.action = .yes :=
  documented_iff check_c7d028f60503_38 e
example : tests check_c7d028f60503_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十二条（节选）　机场控制区人员、车辆通行证件按照国家有关规定办理。
明确转引的办理依据及事项
-/
def check_98fe292538e0_12 : Rule :=
  ⟨"机场控制区人员、车辆通行证件", "国家有关规定", "办理", .direct⟩
theorem rule_98fe292538e0_12 (e : Evidence) :
    documented check_98fe292538e0_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_98fe292538e0_12.matter = .yes ∧
      e.identified check_98fe292538e0_12.basis = .yes ∧ e.fits check_98fe292538e0_12.matter check_98fe292538e0_12.basis = .yes ∧
      condition check_98fe292538e0_12.mode e = true ∧ e.performed check_98fe292538e0_12.basis check_98fe292538e0_12.action = .yes :=
  documented_iff check_98fe292538e0_12 e
example : tests check_98fe292538e0_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
