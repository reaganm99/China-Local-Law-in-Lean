import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十五条（节选）　新建建筑供热设施保修期为两个供热期，保修期内供热设施工程质量问题按照有关技术标准和规范执行。
转引依据与办理记录
-/
def check_787e04958ef7_15 : Rule :=
  ⟨"新建建筑供热设施保修期为两个供热期，保修期内供热设施工程质量问题", "有关技术标准和规范", "执行", .direct⟩
theorem rule_787e04958ef7_15 (e : Evidence) :
    documented check_787e04958ef7_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_787e04958ef7_15.matter = .yes ∧
      e.identified check_787e04958ef7_15.basis = .yes ∧ e.fits check_787e04958ef7_15.matter check_787e04958ef7_15.basis = .yes ∧
      condition check_787e04958ef7_15.mode e = true ∧ e.performed check_787e04958ef7_15.basis check_787e04958ef7_15.action = .yes :=
  documented_iff check_787e04958ef7_15 e
example : tests check_787e04958ef7_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十一条（节选）　高层建筑地下车库、车位安装供热设施的，应当按照合同约定收取热费。
转引依据与办理记录
-/
def check_787e04958ef7_31 : Rule :=
  ⟨"高层建筑地下车库、车位安装供热设施的，应当", "合同约定", "收取热费", .direct⟩
theorem rule_787e04958ef7_31 (e : Evidence) :
    documented check_787e04958ef7_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_787e04958ef7_31.matter = .yes ∧
      e.identified check_787e04958ef7_31.basis = .yes ∧ e.fits check_787e04958ef7_31.matter check_787e04958ef7_31.basis = .yes ∧
      condition check_787e04958ef7_31.mode e = true ∧ e.performed check_787e04958ef7_31.basis check_787e04958ef7_31.action = .yes :=
  documented_iff check_787e04958ef7_31 e
example : tests check_787e04958ef7_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十八条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_787e04958ef7_38 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_787e04958ef7_38 (e : Evidence) :
    documented check_787e04958ef7_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_787e04958ef7_38.matter = .yes ∧
      e.identified check_787e04958ef7_38.basis = .yes ∧ e.fits check_787e04958ef7_38.matter check_787e04958ef7_38.basis = .yes ∧
      condition check_787e04958ef7_38.mode e = true ∧ e.performed check_787e04958ef7_38.basis check_787e04958ef7_38.action = .yes :=
  documented_iff check_787e04958ef7_38 e
example : tests check_787e04958ef7_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第二十条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_f50eb2e5cae2_20 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_f50eb2e5cae2_20 (e : Evidence) :
    documented check_f50eb2e5cae2_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_f50eb2e5cae2_20.matter = .yes ∧
      e.identified check_f50eb2e5cae2_20.basis = .yes ∧ e.fits check_f50eb2e5cae2_20.matter check_f50eb2e5cae2_20.basis = .yes ∧
      condition check_f50eb2e5cae2_20.mode e = true ∧ e.performed check_f50eb2e5cae2_20.basis check_f50eb2e5cae2_20.action = .yes :=
  documented_iff check_f50eb2e5cae2_20 e
example : tests check_f50eb2e5cae2_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第二十二条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_3751c6989b44_22 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_3751c6989b44_22 (e : Evidence) :
    documented check_3751c6989b44_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_3751c6989b44_22.matter = .yes ∧
      e.identified check_3751c6989b44_22.basis = .yes ∧ e.fits check_3751c6989b44_22.matter check_3751c6989b44_22.basis = .yes ∧
      condition check_3751c6989b44_22.mode e = true ∧ e.performed check_3751c6989b44_22.basis check_3751c6989b44_22.action = .yes :=
  documented_iff check_3751c6989b44_22 e
example : tests check_3751c6989b44_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十五条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_fd538ac1607f_25 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_fd538ac1607f_25 (e : Evidence) :
    documented check_fd538ac1607f_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd538ac1607f_25.matter = .yes ∧
      e.identified check_fd538ac1607f_25.basis = .yes ∧ e.fits check_fd538ac1607f_25.matter check_fd538ac1607f_25.basis = .yes ∧
      condition check_fd538ac1607f_25.mode e = true ∧ e.performed check_fd538ac1607f_25.basis check_fd538ac1607f_25.action = .yes :=
  documented_iff check_fd538ac1607f_25 e
example : tests check_fd538ac1607f_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第十条（节选）　违反本规定应当承担法律责任的行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_fe5cde4812da_10 : Rule :=
  ⟨"违反本规定应当承担法律责任的行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_fe5cde4812da_10 (e : Evidence) :
    documented check_fe5cde4812da_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_fe5cde4812da_10.matter = .yes ∧
      e.identified check_fe5cde4812da_10.basis = .yes ∧ e.fits check_fe5cde4812da_10.matter check_fe5cde4812da_10.basis = .yes ∧
      condition check_fe5cde4812da_10.mode e = true ∧ e.performed check_fe5cde4812da_10.basis check_fe5cde4812da_10.action = .yes :=
  documented_iff check_fe5cde4812da_10 e
example : tests check_fe5cde4812da_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
