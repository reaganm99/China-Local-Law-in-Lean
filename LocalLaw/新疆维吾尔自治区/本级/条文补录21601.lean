import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十九条（节选）　对中药材新品种，按照法定程序进行品种登记。
明确转引的办理依据及事项
-/
def check_731d4972a73f_19 : Rule :=
  ⟨"对中药材新品种，", "法定程序", "进行品种登记", .direct⟩
theorem rule_731d4972a73f_19 (e : Evidence) :
    documented check_731d4972a73f_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_731d4972a73f_19.matter = .yes ∧
      e.identified check_731d4972a73f_19.basis = .yes ∧ e.fits check_731d4972a73f_19.matter check_731d4972a73f_19.basis = .yes ∧
      condition check_731d4972a73f_19.mode e = true ∧ e.performed check_731d4972a73f_19.basis check_731d4972a73f_19.action = .yes :=
  documented_iff check_731d4972a73f_19 e
example : tests check_731d4972a73f_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第九条（节选）　外观形象和标识参照公安派出所有关标准进行设计、建设。
参照办理的可比性及事项
-/
def check_9b4a4ddc488d_9 : Rule :=
  ⟨"外观形象和标识", "公安派出所有关标准", "进行设计、建设", .reference⟩
theorem rule_9b4a4ddc488d_9 (e : Evidence) :
    documented check_9b4a4ddc488d_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_9b4a4ddc488d_9.matter = .yes ∧
      e.identified check_9b4a4ddc488d_9.basis = .yes ∧ e.fits check_9b4a4ddc488d_9.matter check_9b4a4ddc488d_9.basis = .yes ∧
      condition check_9b4a4ddc488d_9.mode e = true ∧ e.performed check_9b4a4ddc488d_9.basis check_9b4a4ddc488d_9.action = .yes :=
  documented_iff check_9b4a4ddc488d_9 e
example : tests check_9b4a4ddc488d_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十三条（节选）　对在保守、保护国家秘密工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_9e7a6b658a8c_13 : Rule :=
  ⟨"对在保守、保护国家秘密工作中做出突出贡献的组织和个人，", "国家和自治区有关规定", "给予表彰和奖励", .direct⟩
theorem rule_9e7a6b658a8c_13 (e : Evidence) :
    documented check_9e7a6b658a8c_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e7a6b658a8c_13.matter = .yes ∧
      e.identified check_9e7a6b658a8c_13.basis = .yes ∧ e.fits check_9e7a6b658a8c_13.matter check_9e7a6b658a8c_13.basis = .yes ∧
      condition check_9e7a6b658a8c_13.mode e = true ∧ e.performed check_9e7a6b658a8c_13.basis check_9e7a6b658a8c_13.action = .yes :=
  documented_iff check_9e7a6b658a8c_13 e
example : tests check_9e7a6b658a8c_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十三条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，依照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_bffa01816302_53 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_bffa01816302_53 (e : Evidence) :
    documented check_bffa01816302_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_bffa01816302_53.matter = .yes ∧
      e.identified check_bffa01816302_53.basis = .yes ∧ e.fits check_bffa01816302_53.matter check_bffa01816302_53.basis = .yes ∧
      condition check_bffa01816302_53.mode e = true ∧ e.performed check_bffa01816302_53.basis check_bffa01816302_53.action = .yes :=
  documented_iff check_bffa01816302_53 e
example : tests check_bffa01816302_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第六条（节选）　自然保护区管理机构、国有林管理机构按照管理权限，负责管辖范围内野生动物保护管理工作。
明确转引的办理依据及事项
-/
def check_305ee87dcfeb_6 : Rule :=
  ⟨"自然保护区管理机构、国有林管理机构", "管理权限", "负责管辖范围内野生动物保护管理工作", .direct⟩
theorem rule_305ee87dcfeb_6 (e : Evidence) :
    documented check_305ee87dcfeb_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_305ee87dcfeb_6.matter = .yes ∧
      e.identified check_305ee87dcfeb_6.basis = .yes ∧ e.fits check_305ee87dcfeb_6.matter check_305ee87dcfeb_6.basis = .yes ∧
      condition check_305ee87dcfeb_6.mode e = true ∧ e.performed check_305ee87dcfeb_6.basis check_305ee87dcfeb_6.action = .yes :=
  documented_iff check_305ee87dcfeb_6 e
example : tests check_305ee87dcfeb_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第八条（节选）　对工作中表现突出、有显著成绩或者作出突出贡献的辅警，按照国家和自治区的规定给予相应表彰奖励。
明确转引的办理依据及事项
-/
def check_9287342dd5f6_8 : Rule :=
  ⟨"对工作中表现突出、有显著成绩或者作出突出贡献的辅警，", "国家和自治区的规定", "给予相应表彰奖励", .direct⟩
theorem rule_9287342dd5f6_8 (e : Evidence) :
    documented check_9287342dd5f6_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_9287342dd5f6_8.matter = .yes ∧
      e.identified check_9287342dd5f6_8.basis = .yes ∧ e.fits check_9287342dd5f6_8.matter check_9287342dd5f6_8.basis = .yes ∧
      condition check_9287342dd5f6_8.mode e = true ∧ e.performed check_9287342dd5f6_8.basis check_9287342dd5f6_8.action = .yes :=
  documented_iff check_9287342dd5f6_8 e
example : tests check_9287342dd5f6_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十七条（节选）　跨境经贸合作区根据我国与邻国签订的协定划定和调整。
明确转引的办理依据及事项
-/
def check_a83d2f297a4a_17 : Rule :=
  ⟨"跨境经贸合作区", "我国与邻国签订的协定", "划定和调整", .direct⟩
theorem rule_a83d2f297a4a_17 (e : Evidence) :
    documented check_a83d2f297a4a_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_a83d2f297a4a_17.matter = .yes ∧
      e.identified check_a83d2f297a4a_17.basis = .yes ∧ e.fits check_a83d2f297a4a_17.matter check_a83d2f297a4a_17.basis = .yes ∧
      condition check_a83d2f297a4a_17.mode e = true ∧ e.performed check_a83d2f297a4a_17.basis check_a83d2f297a4a_17.action = .yes :=
  documented_iff check_a83d2f297a4a_17 e
example : tests check_a83d2f297a4a_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
