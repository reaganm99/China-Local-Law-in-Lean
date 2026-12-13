import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第三十二条（节选）　从事动物诊疗和诊疗辅助活动,应当遵守有关动物诊疗的操作技术规范
明示的遵守事项与依据
-/
def check_971ca9ff90e5_32 : Rule :=
  ⟨"从事动物诊疗和诊疗辅助活动,", "有关动物诊疗的操作技术规范", "应当遵守", .direct⟩
theorem rule_971ca9ff90e5_32 (e : Evidence) :
    documented check_971ca9ff90e5_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_971ca9ff90e5_32.matter = .yes ∧
      e.identified check_971ca9ff90e5_32.basis = .yes ∧ e.fits check_971ca9ff90e5_32.matter check_971ca9ff90e5_32.basis = .yes ∧
      condition check_971ca9ff90e5_32.mode e = true ∧ e.performed check_971ca9ff90e5_32.basis check_971ca9ff90e5_32.action = .yes :=
  documented_iff check_971ca9ff90e5_32 e
example : tests check_971ca9ff90e5_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第七十八条（节选）　生态环境、经济和信息化、住房城乡建设、交通运输等有关部门应当按照各自职责
明示依据与义务适用事项
-/
def check_fc14fff78fca_78 : Rule :=
  ⟨"生态环境、经济和信息化、住房城乡建设、交通运输等有关部门", "各自职责", "应当按照", .direct⟩
theorem rule_fc14fff78fca_78 (e : Evidence) :
    documented check_fc14fff78fca_78 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc14fff78fca_78.matter = .yes ∧
      e.identified check_fc14fff78fca_78.basis = .yes ∧ e.fits check_fc14fff78fca_78.matter check_fc14fff78fca_78.basis = .yes ∧
      condition check_fc14fff78fca_78.mode e = true ∧ e.performed check_fc14fff78fca_78.basis check_fc14fff78fca_78.action = .yes :=
  documented_iff check_fc14fff78fca_78 e
example : tests check_fc14fff78fca_78 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十七条（节选）　个人应当遵守控制吸烟有关规定
明示的遵守事项与依据
-/
def check_8e0aa98900ac_27 : Rule :=
  ⟨"个人", "控制吸烟有关规定", "应当遵守", .direct⟩
theorem rule_8e0aa98900ac_27 (e : Evidence) :
    documented check_8e0aa98900ac_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e0aa98900ac_27.matter = .yes ∧
      e.identified check_8e0aa98900ac_27.basis = .yes ∧ e.fits check_8e0aa98900ac_27.matter check_8e0aa98900ac_27.basis = .yes ∧
      condition check_8e0aa98900ac_27.mode e = true ∧ e.performed check_8e0aa98900ac_27.basis check_8e0aa98900ac_27.action = .yes :=
  documented_iff check_8e0aa98900ac_27 e
example : tests check_8e0aa98900ac_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十四条（节选）　娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者应当按照有关规定
明示依据与义务适用事项
-/
def check_7458e3c7f8a3_24 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者", "有关规定", "应当按照", .direct⟩
theorem rule_7458e3c7f8a3_24 (e : Evidence) :
    documented check_7458e3c7f8a3_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_7458e3c7f8a3_24.matter = .yes ∧
      e.identified check_7458e3c7f8a3_24.basis = .yes ∧ e.fits check_7458e3c7f8a3_24.matter check_7458e3c7f8a3_24.basis = .yes ∧
      condition check_7458e3c7f8a3_24.mode e = true ∧ e.performed check_7458e3c7f8a3_24.basis check_7458e3c7f8a3_24.action = .yes :=
  documented_iff check_7458e3c7f8a3_24 e
example : tests check_7458e3c7f8a3_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第四十五条（节选）　红十字会应当根据国家和本省有关规定
明示依据与义务适用事项
-/
def check_1228c84fcc44_45 : Rule :=
  ⟨"红十字会", "国家和本省有关规定", "应当根据", .direct⟩
theorem rule_1228c84fcc44_45 (e : Evidence) :
    documented check_1228c84fcc44_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_1228c84fcc44_45.matter = .yes ∧
      e.identified check_1228c84fcc44_45.basis = .yes ∧ e.fits check_1228c84fcc44_45.matter check_1228c84fcc44_45.basis = .yes ∧
      condition check_1228c84fcc44_45.mode e = true ∧ e.performed check_1228c84fcc44_45.basis check_1228c84fcc44_45.action = .yes :=
  documented_iff check_1228c84fcc44_45 e
example : tests check_1228c84fcc44_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
