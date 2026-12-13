import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十四条（节选）　建设工程承包人违法将工程转包的，按照前款规定处理。
转引依据与办理记录
-/
def check_6a04c9e59538_34 : Rule :=
  ⟨"建设工程承包人违法将工程转包的，", "前款规定", "处理", .direct⟩
theorem rule_6a04c9e59538_34 (e : Evidence) :
    documented check_6a04c9e59538_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_6a04c9e59538_34.matter = .yes ∧
      e.identified check_6a04c9e59538_34.basis = .yes ∧ e.fits check_6a04c9e59538_34.matter check_6a04c9e59538_34.basis = .yes ∧
      condition check_6a04c9e59538_34.mode e = true ∧ e.performed check_6a04c9e59538_34.basis check_6a04c9e59538_34.action = .yes :=
  documented_iff check_6a04c9e59538_34 e
example : tests check_6a04c9e59538_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十七条（节选）　本规定施行前已经使用海域的，需按照本规定办理登记申请。
转引依据与办理记录
-/
def check_f2cb1e6fbf80_27 : Rule :=
  ⟨"本规定施行前已经使用海域的，需", "本规定", "办理登记申请", .direct⟩
theorem rule_f2cb1e6fbf80_27 (e : Evidence) :
    documented check_f2cb1e6fbf80_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_f2cb1e6fbf80_27.matter = .yes ∧
      e.identified check_f2cb1e6fbf80_27.basis = .yes ∧ e.fits check_f2cb1e6fbf80_27.matter check_f2cb1e6fbf80_27.basis = .yes ∧
      condition check_f2cb1e6fbf80_27.mode e = true ∧ e.performed check_f2cb1e6fbf80_27.basis check_f2cb1e6fbf80_27.action = .yes :=
  documented_iff check_f2cb1e6fbf80_27 e
example : tests check_f2cb1e6fbf80_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第二十三条（节选）　河砂管理依照河道管理有关法律、法规执行。
转引依据与办理记录
-/
def check_ec0c86a69adf_23 : Rule :=
  ⟨"河砂管理", "河道管理有关法律、法规", "执行", .direct⟩
theorem rule_ec0c86a69adf_23 (e : Evidence) :
    documented check_ec0c86a69adf_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_ec0c86a69adf_23.matter = .yes ∧
      e.identified check_ec0c86a69adf_23.basis = .yes ∧ e.fits check_ec0c86a69adf_23.matter check_ec0c86a69adf_23.basis = .yes ∧
      condition check_ec0c86a69adf_23.mode e = true ∧ e.performed check_ec0c86a69adf_23.basis check_ec0c86a69adf_23.action = .yes :=
  documented_iff check_ec0c86a69adf_23 e
example : tests check_ec0c86a69adf_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十七条（节选）　市场监督管理部门以及其他行政部门发现获得厦门老字号称号的商事主体有本办法第二十六条规定违法行为的，抄告商务主管部门依照本办法规定予以处理。
转引依据与办理记录
-/
def check_43d34c56fa59_27 : Rule :=
  ⟨"市场监督管理部门以及其他行政部门发现获得厦门老字号称号的商事主体有本办法第二十六条规定违法行为的，抄告商务主管部门", "本办法规定", "予以处理", .direct⟩
theorem rule_43d34c56fa59_27 (e : Evidence) :
    documented check_43d34c56fa59_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_43d34c56fa59_27.matter = .yes ∧
      e.identified check_43d34c56fa59_27.basis = .yes ∧ e.fits check_43d34c56fa59_27.matter check_43d34c56fa59_27.basis = .yes ∧
      condition check_43d34c56fa59_27.mode e = true ∧ e.performed check_43d34c56fa59_27.basis check_43d34c56fa59_27.action = .yes :=
  documented_iff check_43d34c56fa59_27 e
example : tests check_43d34c56fa59_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
