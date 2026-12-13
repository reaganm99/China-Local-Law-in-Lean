import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第二十条（节选）　动物饲养场、屠宰加工场和动物隔离场所以及动物和动物产品无害化处理场所应当符合国家规定
明确适用的标准或规范
-/
def check_00325e101a4f_20 : Rule :=
  ⟨"动物饲养场、屠宰加工场和动物隔离场所以及动物和动物产品无害化处理场所", "国家规定", "应当符合", .direct⟩
theorem rule_00325e101a4f_20 (e : Evidence) :
    documented check_00325e101a4f_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_00325e101a4f_20.matter = .yes ∧
      e.identified check_00325e101a4f_20.basis = .yes ∧ e.fits check_00325e101a4f_20.matter check_00325e101a4f_20.basis = .yes ∧
      condition check_00325e101a4f_20.mode e = true ∧ e.performed check_00325e101a4f_20.basis check_00325e101a4f_20.action = .yes :=
  documented_iff check_00325e101a4f_20 e
example : tests check_00325e101a4f_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二条（节选）　在本省境内从事野生动物的保护管理、驯养繁殖、教学研究、资源开发、经营利用等活动，必须遵守本办法
明示的遵守事项与依据
-/
def check_af9bf155eacf_2 : Rule :=
  ⟨"在本省境内从事野生动物的保护管理、驯养繁殖、教学研究、资源开发、经营利用等活动，", "本办法", "必须遵守", .direct⟩
theorem rule_af9bf155eacf_2 (e : Evidence) :
    documented check_af9bf155eacf_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_af9bf155eacf_2.matter = .yes ∧
      e.identified check_af9bf155eacf_2.basis = .yes ∧ e.fits check_af9bf155eacf_2.matter check_af9bf155eacf_2.basis = .yes ∧
      condition check_af9bf155eacf_2.mode e = true ∧ e.performed check_af9bf155eacf_2.basis check_af9bf155eacf_2.action = .yes :=
  documented_iff check_af9bf155eacf_2 e
example : tests check_af9bf155eacf_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第二十二条（节选）　公安、卫生健康、市场监管、应急管理、生态环境、交通运输、商务、司法行政等部门以及互联网信息管理、海关、邮政管理等单位应当按照各自职责
明示依据与义务适用事项
-/
def check_dc3f6704bba5_22 : Rule :=
  ⟨"公安、卫生健康、市场监管、应急管理、生态环境、交通运输、商务、司法行政等部门以及互联网信息管理、海关、邮政管理等单位", "各自职责", "应当按照", .direct⟩
theorem rule_dc3f6704bba5_22 (e : Evidence) :
    documented check_dc3f6704bba5_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_dc3f6704bba5_22.matter = .yes ∧
      e.identified check_dc3f6704bba5_22.basis = .yes ∧ e.fits check_dc3f6704bba5_22.matter check_dc3f6704bba5_22.basis = .yes ∧
      condition check_dc3f6704bba5_22.mode e = true ∧ e.performed check_dc3f6704bba5_22.basis check_dc3f6704bba5_22.action = .yes :=
  documented_iff check_dc3f6704bba5_22 e
example : tests check_dc3f6704bba5_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十六条（节选）　公路、铁路、水路、航空等经营单位应当根据有关规定
明示依据与义务适用事项
-/
def check_58cc30052bb3_26 : Rule :=
  ⟨"公路、铁路、水路、航空等经营单位", "有关规定", "应当根据", .direct⟩
theorem rule_58cc30052bb3_26 (e : Evidence) :
    documented check_58cc30052bb3_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_58cc30052bb3_26.matter = .yes ∧
      e.identified check_58cc30052bb3_26.basis = .yes ∧ e.fits check_58cc30052bb3_26.matter check_58cc30052bb3_26.basis = .yes ∧
      condition check_58cc30052bb3_26.mode e = true ∧ e.performed check_58cc30052bb3_26.basis check_58cc30052bb3_26.action = .yes :=
  documented_iff check_58cc30052bb3_26 e
example : tests check_58cc30052bb3_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
