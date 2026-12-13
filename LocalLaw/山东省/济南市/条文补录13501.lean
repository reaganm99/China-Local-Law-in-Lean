import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第九条（节选）　重大事项年度工作计划确需调整的，应当按照前款规定的程序报批。
转引依据与办理记录
-/
def check_a7862a613140_9 : Rule :=
  ⟨"重大事项年度工作计划确需调整的，应当", "前款规定的程序", "报批", .direct⟩
theorem rule_a7862a613140_9 (e : Evidence) :
    documented check_a7862a613140_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_a7862a613140_9.matter = .yes ∧
      e.identified check_a7862a613140_9.basis = .yes ∧ e.fits check_a7862a613140_9.matter check_a7862a613140_9.basis = .yes ∧
      condition check_a7862a613140_9.mode e = true ∧ e.performed check_a7862a613140_9.basis check_a7862a613140_9.action = .yes :=
  documented_iff check_a7862a613140_9 e
example : tests check_a7862a613140_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第四十二条（节选）　对在城市道路以外的公共区域内，私自设置停车泊位或者私自在既有停车泊位内设置障碍物阻碍机动车停放或者通行的，由相关职能部门按照有关规定，依法查处。
转引依据与办理记录
-/
def check_097c51d32d21_42 : Rule :=
  ⟨"对在城市道路以外的公共区域内，私自设置停车泊位或者私自在既有停车泊位内设置障碍物阻碍机动车停放或者通行的，由相关职能部门", "有关规定", "依法查处", .direct⟩
theorem rule_097c51d32d21_42 (e : Evidence) :
    documented check_097c51d32d21_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_097c51d32d21_42.matter = .yes ∧
      e.identified check_097c51d32d21_42.basis = .yes ∧ e.fits check_097c51d32d21_42.matter check_097c51d32d21_42.basis = .yes ∧
      condition check_097c51d32d21_42.mode e = true ∧ e.performed check_097c51d32d21_42.basis check_097c51d32d21_42.action = .yes :=
  documented_iff check_097c51d32d21_42 e
example : tests check_097c51d32d21_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十四条（节选）　对于违反城市更新有关规定的行为，任何单位和个人有权向市、区县人民政府有关部门投诉、举报，相关部门应当按照有关规定进行核实处理。
转引依据与办理记录
-/
def check_ee104240cedd_44 : Rule :=
  ⟨"对于违反城市更新有关规定的行为，任何单位和个人有权向市、区县人民政府有关部门投诉、举报，相关部门应当", "有关规定", "进行核实处理", .direct⟩
theorem rule_ee104240cedd_44 (e : Evidence) :
    documented check_ee104240cedd_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee104240cedd_44.matter = .yes ∧
      e.identified check_ee104240cedd_44.basis = .yes ∧ e.fits check_ee104240cedd_44.matter check_ee104240cedd_44.basis = .yes ∧
      condition check_ee104240cedd_44.mode e = true ∧ e.performed check_ee104240cedd_44.basis check_ee104240cedd_44.action = .yes :=
  documented_iff check_ee104240cedd_44 e
example : tests check_ee104240cedd_44 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十三条（节选）　违反本规定其他条款的,按照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_beff04350110_23 : Rule :=
  ⟨"违反本规定其他条款的,", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_beff04350110_23 (e : Evidence) :
    documented check_beff04350110_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_beff04350110_23.matter = .yes ∧
      e.identified check_beff04350110_23.basis = .yes ∧ e.fits check_beff04350110_23.matter check_beff04350110_23.basis = .yes ∧
      condition check_beff04350110_23.mode e = true ∧ e.performed check_beff04350110_23.basis check_beff04350110_23.action = .yes :=
  documented_iff check_beff04350110_23 e
example : tests check_beff04350110_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十八条（节选）　市人民政府可根据本条例制定实施细则。
转引依据与办理记录
-/
def check_a73b39daba73_38 : Rule :=
  ⟨"市人民政府可", "本条例", "制定实施细则", .direct⟩
theorem rule_a73b39daba73_38 (e : Evidence) :
    documented check_a73b39daba73_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_a73b39daba73_38.matter = .yes ∧
      e.identified check_a73b39daba73_38.basis = .yes ∧ e.fits check_a73b39daba73_38.matter check_a73b39daba73_38.basis = .yes ∧
      condition check_a73b39daba73_38.mode e = true ∧ e.performed check_a73b39daba73_38.basis check_a73b39daba73_38.action = .yes :=
  documented_iff check_a73b39daba73_38 e
example : tests check_a73b39daba73_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十六条（节选）　行政村应按照济南市行政村档案保管期限规定，制定档案鉴定、销毁制度。
转引依据与办理记录
-/
def check_3e43724c290b_16 : Rule :=
  ⟨"行政村应", "济南市行政村档案保管期限规定", "制定档案鉴定、销毁制度", .direct⟩
theorem rule_3e43724c290b_16 (e : Evidence) :
    documented check_3e43724c290b_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_3e43724c290b_16.matter = .yes ∧
      e.identified check_3e43724c290b_16.basis = .yes ∧ e.fits check_3e43724c290b_16.matter check_3e43724c290b_16.basis = .yes ∧
      condition check_3e43724c290b_16.mode e = true ∧ e.performed check_3e43724c290b_16.basis check_3e43724c290b_16.action = .yes :=
  documented_iff check_3e43724c290b_16 e
example : tests check_3e43724c290b_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
