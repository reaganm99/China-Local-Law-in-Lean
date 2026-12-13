import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十三条（节选）　县级以上人民政府发展改革、生态环境、市场监督管理、工业和信息化、财政、住房和城乡建设、交通、农业农村、商务、小企业发展促进、文化和旅游、城市管理、邮政、供销合作社等部门应当按照国家和本省规定的职责
明示依据与义务适用事项
-/
def check_87fdbc05e6f0_33 : Rule :=
  ⟨"县级以上人民政府发展改革、生态环境、市场监督管理、工业和信息化、财政、住房和城乡建设、交通、农业农村、商务、小企业发展促进、文化和旅游、城市管理、邮政、供销合作社等部门", "国家和本省规定的职责", "应当按照", .direct⟩
theorem rule_87fdbc05e6f0_33 (e : Evidence) :
    documented check_87fdbc05e6f0_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_87fdbc05e6f0_33.matter = .yes ∧
      e.identified check_87fdbc05e6f0_33.basis = .yes ∧ e.fits check_87fdbc05e6f0_33.matter check_87fdbc05e6f0_33.basis = .yes ∧
      condition check_87fdbc05e6f0_33.mode e = true ∧ e.performed check_87fdbc05e6f0_33.basis check_87fdbc05e6f0_33.action = .yes :=
  documented_iff check_87fdbc05e6f0_33 e
example : tests check_87fdbc05e6f0_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二条（节选）　在本省行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，必须遵守本办法
明示的遵守事项与依据
-/
def check_06e6f8ea9e51_2 : Rule :=
  ⟨"在本省行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，", "本办法", "必须遵守", .direct⟩
theorem rule_06e6f8ea9e51_2 (e : Evidence) :
    documented check_06e6f8ea9e51_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_06e6f8ea9e51_2.matter = .yes ∧
      e.identified check_06e6f8ea9e51_2.basis = .yes ∧ e.fits check_06e6f8ea9e51_2.matter check_06e6f8ea9e51_2.basis = .yes ∧
      condition check_06e6f8ea9e51_2.mode e = true ∧ e.performed check_06e6f8ea9e51_2.basis check_06e6f8ea9e51_2.action = .yes :=
  documented_iff check_06e6f8ea9e51_2 e
example : tests check_06e6f8ea9e51_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第十五条（节选）　畜禽定点屠宰厂（场）屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_0bf1c96b9d2f_15 : Rule :=
  ⟨"畜禽定点屠宰厂（场）屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_0bf1c96b9d2f_15 (e : Evidence) :
    documented check_0bf1c96b9d2f_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_0bf1c96b9d2f_15.matter = .yes ∧
      e.identified check_0bf1c96b9d2f_15.basis = .yes ∧ e.fits check_0bf1c96b9d2f_15.matter check_0bf1c96b9d2f_15.basis = .yes ∧
      condition check_0bf1c96b9d2f_15.mode e = true ∧ e.performed check_0bf1c96b9d2f_15.basis check_0bf1c96b9d2f_15.action = .yes :=
  documented_iff check_0bf1c96b9d2f_15 e
example : tests check_0bf1c96b9d2f_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
