import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第五十一条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法依规对市场主体因此受到的损失给予补偿。
转引依据与办理记录
-/
def check_8f1bbb8eef54_51 : Rule :=
  ⟨"因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当", "法定权限和程序", "进行，并依法依规对市场主体因此受到的损失给予补偿", .direct⟩
theorem rule_8f1bbb8eef54_51 (e : Evidence) :
    documented check_8f1bbb8eef54_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_8f1bbb8eef54_51.matter = .yes ∧
      e.identified check_8f1bbb8eef54_51.basis = .yes ∧ e.fits check_8f1bbb8eef54_51.matter check_8f1bbb8eef54_51.basis = .yes ∧
      condition check_8f1bbb8eef54_51.mode e = true ∧ e.performed check_8f1bbb8eef54_51.basis check_8f1bbb8eef54_51.action = .yes :=
  documented_iff check_8f1bbb8eef54_51 e
example : tests check_8f1bbb8eef54_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十五条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_731d4972a73f_55 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_731d4972a73f_55 (e : Evidence) :
    documented check_731d4972a73f_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_731d4972a73f_55.matter = .yes ∧
      e.identified check_731d4972a73f_55.basis = .yes ∧ e.fits check_731d4972a73f_55.matter check_731d4972a73f_55.basis = .yes ∧
      condition check_731d4972a73f_55.mode e = true ∧ e.performed check_731d4972a73f_55.basis check_731d4972a73f_55.action = .yes :=
  documented_iff check_731d4972a73f_55 e
example : tests check_731d4972a73f_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十二条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_9e7a6b658a8c_42 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_9e7a6b658a8c_42 (e : Evidence) :
    documented check_9e7a6b658a8c_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e7a6b658a8c_42.matter = .yes ∧
      e.identified check_9e7a6b658a8c_42.basis = .yes ∧ e.fits check_9e7a6b658a8c_42.matter check_9e7a6b658a8c_42.basis = .yes ∧
      condition check_9e7a6b658a8c_42.mode e = true ∧ e.performed check_9e7a6b658a8c_42.basis check_9e7a6b658a8c_42.action = .yes :=
  documented_iff check_9e7a6b658a8c_42 e
example : tests check_9e7a6b658a8c_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十六条（节选）　违反本办法规定应当承担法律责任的行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_305ee87dcfeb_26 : Rule :=
  ⟨"违反本办法规定应当承担法律责任的行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_305ee87dcfeb_26 (e : Evidence) :
    documented check_305ee87dcfeb_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_305ee87dcfeb_26.matter = .yes ∧
      e.identified check_305ee87dcfeb_26.basis = .yes ∧ e.fits check_305ee87dcfeb_26.matter check_305ee87dcfeb_26.basis = .yes ∧
      condition check_305ee87dcfeb_26.mode e = true ∧ e.performed check_305ee87dcfeb_26.basis check_305ee87dcfeb_26.action = .yes :=
  documented_iff check_305ee87dcfeb_26 e
example : tests check_305ee87dcfeb_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十四条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_2931ddd6b3a4_54 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_2931ddd6b3a4_54 (e : Evidence) :
    documented check_2931ddd6b3a4_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_2931ddd6b3a4_54.matter = .yes ∧
      e.identified check_2931ddd6b3a4_54.basis = .yes ∧ e.fits check_2931ddd6b3a4_54.matter check_2931ddd6b3a4_54.basis = .yes ∧
      condition check_2931ddd6b3a4_54.mode e = true ∧ e.performed check_2931ddd6b3a4_54.basis check_2931ddd6b3a4_54.action = .yes :=
  documented_iff check_2931ddd6b3a4_54 e
example : tests check_2931ddd6b3a4_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十七条（节选）　违反本条例规定的其他行为，应当承担法律责任的，依照有关法律法规执行。
转引依据与办理记录
-/
def check_9287342dd5f6_47 : Rule :=
  ⟨"违反本条例规定的其他行为，应当承担法律责任的，", "有关法律法规", "执行", .direct⟩
theorem rule_9287342dd5f6_47 (e : Evidence) :
    documented check_9287342dd5f6_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_9287342dd5f6_47.matter = .yes ∧
      e.identified check_9287342dd5f6_47.basis = .yes ∧ e.fits check_9287342dd5f6_47.matter check_9287342dd5f6_47.basis = .yes ∧
      condition check_9287342dd5f6_47.mode e = true ∧ e.performed check_9287342dd5f6_47.basis check_9287342dd5f6_47.action = .yes :=
  documented_iff check_9287342dd5f6_47 e
example : tests check_9287342dd5f6_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
