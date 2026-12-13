import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第八条（节选）　市、区县（自治县）人民政府对在中医药事业中做出突出贡献的组织和个人，按照国家和市级有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_d630eb2dfddc_8 : Rule :=
  ⟨"市、区县（自治县）人民政府对在中医药事业中做出突出贡献的组织和个人，", "国家和市级有关规定", "给予表彰、奖励", .direct⟩
theorem rule_d630eb2dfddc_8 (e : Evidence) :
    documented check_d630eb2dfddc_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_d630eb2dfddc_8.matter = .yes ∧
      e.identified check_d630eb2dfddc_8.basis = .yes ∧ e.fits check_d630eb2dfddc_8.matter check_d630eb2dfddc_8.basis = .yes ∧
      condition check_d630eb2dfddc_8.mode e = true ∧ e.performed check_d630eb2dfddc_8.basis check_d630eb2dfddc_8.action = .yes :=
  documented_iff check_d630eb2dfddc_8 e
example : tests check_d630eb2dfddc_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第七十条（节选）　外国人在本市行政区域内开设医疗机构以及香港、澳门、台湾居民在本市行政区域内开设医疗机构，按照国务院卫生健康主管部门规定执行。
明确转引的办理依据及事项
-/
def check_7f757487f8e1_70 : Rule :=
  ⟨"外国人在本市行政区域内开设医疗机构以及香港、澳门、台湾居民在本市行政区域内开设医疗机构，", "国务院卫生健康主管部门规定", "执行", .direct⟩
theorem rule_7f757487f8e1_70 (e : Evidence) :
    documented check_7f757487f8e1_70 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f757487f8e1_70.matter = .yes ∧
      e.identified check_7f757487f8e1_70.basis = .yes ∧ e.fits check_7f757487f8e1_70.matter check_7f757487f8e1_70.basis = .yes ∧
      condition check_7f757487f8e1_70.mode e = true ∧ e.performed check_7f757487f8e1_70.basis check_7f757487f8e1_70.action = .yes :=
  documented_iff check_7f757487f8e1_70 e
example : tests check_7f757487f8e1_70 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十一条（节选）　复建补偿资金按照国家核定的投资计划拨付。
明确转引的办理依据及事项
-/
def check_540e00300e52_31 : Rule :=
  ⟨"复建补偿资金", "国家核定的投资计划", "拨付", .direct⟩
theorem rule_540e00300e52_31 (e : Evidence) :
    documented check_540e00300e52_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_540e00300e52_31.matter = .yes ∧
      e.identified check_540e00300e52_31.basis = .yes ∧ e.fits check_540e00300e52_31.matter check_540e00300e52_31.basis = .yes ∧
      condition check_540e00300e52_31.mode e = true ∧ e.performed check_540e00300e52_31.basis check_540e00300e52_31.action = .yes :=
  documented_iff check_540e00300e52_31 e
example : tests check_540e00300e52_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第十三条（节选）　对在预防未成年人犯罪工作中有显著成绩的组织和个人，按照国家和本市有关规定给予表彰奖励。
明确转引的办理依据及事项
-/
def check_da9d7d22325c_13 : Rule :=
  ⟨"对在预防未成年人犯罪工作中有显著成绩的组织和个人，", "国家和本市有关规定", "给予表彰奖励", .direct⟩
theorem rule_da9d7d22325c_13 (e : Evidence) :
    documented check_da9d7d22325c_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_da9d7d22325c_13.matter = .yes ∧
      e.identified check_da9d7d22325c_13.basis = .yes ∧ e.fits check_da9d7d22325c_13.matter check_da9d7d22325c_13.basis = .yes ∧
      condition check_da9d7d22325c_13.mode e = true ∧ e.performed check_da9d7d22325c_13.basis check_da9d7d22325c_13.action = .yes :=
  documented_iff check_da9d7d22325c_13 e
example : tests check_da9d7d22325c_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
