import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二十五条（节选）　公安、安全生产监督管理、交通运输、气象等部门应当依照各自职责
明示依据与义务适用事项
-/
def check_ee558237ce8d_25 : Rule :=
  ⟨"公安、安全生产监督管理、交通运输、气象等部门", "各自职责", "应当依照", .direct⟩
theorem rule_ee558237ce8d_25 (e : Evidence) :
    documented check_ee558237ce8d_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee558237ce8d_25.matter = .yes ∧
      e.identified check_ee558237ce8d_25.basis = .yes ∧ e.fits check_ee558237ce8d_25.matter check_ee558237ce8d_25.basis = .yes ∧
      condition check_ee558237ce8d_25.mode e = true ∧ e.performed check_ee558237ce8d_25.basis check_ee558237ce8d_25.action = .yes :=
  documented_iff check_ee558237ce8d_25 e
example : tests check_ee558237ce8d_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十八条（节选）　公路管理机构、公路经营者应当按照国家规定
明示依据与义务适用事项
-/
def check_fe13ece2359a_18 : Rule :=
  ⟨"公路管理机构、公路经营者", "国家规定", "应当按照", .direct⟩
theorem rule_fe13ece2359a_18 (e : Evidence) :
    documented check_fe13ece2359a_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_fe13ece2359a_18.matter = .yes ∧
      e.identified check_fe13ece2359a_18.basis = .yes ∧ e.fits check_fe13ece2359a_18.matter check_fe13ece2359a_18.basis = .yes ∧
      condition check_fe13ece2359a_18.mode e = true ∧ e.performed check_fe13ece2359a_18.basis check_fe13ece2359a_18.action = .yes :=
  documented_iff check_fe13ece2359a_18 e
example : tests check_fe13ece2359a_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十二条（节选）　实施公路养护作业，养护作业单位应当按照国家规定
明示依据与义务适用事项
-/
def check_fe13ece2359a_22 : Rule :=
  ⟨"实施公路养护作业，养护作业单位", "国家规定", "应当按照", .direct⟩
theorem rule_fe13ece2359a_22 (e : Evidence) :
    documented check_fe13ece2359a_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_fe13ece2359a_22.matter = .yes ∧
      e.identified check_fe13ece2359a_22.basis = .yes ∧ e.fits check_fe13ece2359a_22.matter check_fe13ece2359a_22.basis = .yes ∧
      condition check_fe13ece2359a_22.mode e = true ∧ e.performed check_fe13ece2359a_22.basis check_fe13ece2359a_22.action = .yes :=
  documented_iff check_fe13ece2359a_22 e
example : tests check_fe13ece2359a_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十一条（节选）　农产品生产者应当按照国家有关规定
明示依据与义务适用事项
-/
def check_3e277fbdb6ae_21 : Rule :=
  ⟨"农产品生产者", "国家有关规定", "应当按照", .direct⟩
theorem rule_3e277fbdb6ae_21 (e : Evidence) :
    documented check_3e277fbdb6ae_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_3e277fbdb6ae_21.matter = .yes ∧
      e.identified check_3e277fbdb6ae_21.basis = .yes ∧ e.fits check_3e277fbdb6ae_21.matter check_3e277fbdb6ae_21.basis = .yes ∧
      condition check_3e277fbdb6ae_21.mode e = true ∧ e.performed check_3e277fbdb6ae_21.basis check_3e277fbdb6ae_21.action = .yes :=
  documented_iff check_3e277fbdb6ae_21 e
example : tests check_3e277fbdb6ae_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第二十七条（节选）　在林木种苗生产基地内采集林木种植材料或者繁殖材料的，由种苗生产基地的经营者组织进行，采集应当按照国家有关标准
明示依据与义务适用事项
-/
def check_bf9b91065aed_27 : Rule :=
  ⟨"在林木种苗生产基地内采集林木种植材料或者繁殖材料的，由种苗生产基地的经营者组织进行，采集", "国家有关标准", "应当按照", .direct⟩
theorem rule_bf9b91065aed_27 (e : Evidence) :
    documented check_bf9b91065aed_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf9b91065aed_27.matter = .yes ∧
      e.identified check_bf9b91065aed_27.basis = .yes ∧ e.fits check_bf9b91065aed_27.matter check_bf9b91065aed_27.basis = .yes ∧
      condition check_bf9b91065aed_27.mode e = true ∧ e.performed check_bf9b91065aed_27.basis check_bf9b91065aed_27.action = .yes :=
  documented_iff check_bf9b91065aed_27 e
example : tests check_bf9b91065aed_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十一条（节选）　电子档案管理的全过程应当符合国家网络安全、数据安全、个人信息保护、保密管理、密码管理等相关法律、行政法规
明确适用的标准或规范
-/
def check_97a7792f7b11_41 : Rule :=
  ⟨"电子档案管理的全过程", "国家网络安全、数据安全、个人信息保护、保密管理、密码管理等相关法律、行政法规", "应当符合", .direct⟩
theorem rule_97a7792f7b11_41 (e : Evidence) :
    documented check_97a7792f7b11_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_97a7792f7b11_41.matter = .yes ∧
      e.identified check_97a7792f7b11_41.basis = .yes ∧ e.fits check_97a7792f7b11_41.matter check_97a7792f7b11_41.basis = .yes ∧
      condition check_97a7792f7b11_41.mode e = true ∧ e.performed check_97a7792f7b11_41.basis check_97a7792f7b11_41.action = .yes :=
  documented_iff check_97a7792f7b11_41 e
example : tests check_97a7792f7b11_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二条（节选）　在本省行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营、保护、管理活动，必须遵守本条例
明示的遵守事项与依据
-/
def check_b2061f3dfb25_2 : Rule :=
  ⟨"在本省行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营、保护、管理活动，", "本条例", "必须遵守", .direct⟩
theorem rule_b2061f3dfb25_2 (e : Evidence) :
    documented check_b2061f3dfb25_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_b2061f3dfb25_2.matter = .yes ∧
      e.identified check_b2061f3dfb25_2.basis = .yes ∧ e.fits check_b2061f3dfb25_2.matter check_b2061f3dfb25_2.basis = .yes ∧
      condition check_b2061f3dfb25_2.mode e = true ∧ e.performed check_b2061f3dfb25_2.basis check_b2061f3dfb25_2.action = .yes :=
  documented_iff check_b2061f3dfb25_2 e
example : tests check_b2061f3dfb25_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十九条（节选）　高风险旅游项目和高危险性体育项目经营者，应当按照国家规定
明示依据与义务适用事项
-/
def check_e89378e5bdcf_39 : Rule :=
  ⟨"高风险旅游项目和高危险性体育项目经营者，", "国家规定", "应当按照", .direct⟩
theorem rule_e89378e5bdcf_39 (e : Evidence) :
    documented check_e89378e5bdcf_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_e89378e5bdcf_39.matter = .yes ∧
      e.identified check_e89378e5bdcf_39.basis = .yes ∧ e.fits check_e89378e5bdcf_39.matter check_e89378e5bdcf_39.basis = .yes ∧
      condition check_e89378e5bdcf_39.mode e = true ∧ e.performed check_e89378e5bdcf_39.basis check_e89378e5bdcf_39.action = .yes :=
  documented_iff check_e89378e5bdcf_39 e
example : tests check_e89378e5bdcf_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十六条（节选）　畜禽定点屠宰场（点）屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_a05095de9da9_16 : Rule :=
  ⟨"畜禽定点屠宰场（点）屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_a05095de9da9_16 (e : Evidence) :
    documented check_a05095de9da9_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_a05095de9da9_16.matter = .yes ∧
      e.identified check_a05095de9da9_16.basis = .yes ∧ e.fits check_a05095de9da9_16.matter check_a05095de9da9_16.basis = .yes ∧
      condition check_a05095de9da9_16.mode e = true ∧ e.performed check_a05095de9da9_16.basis check_a05095de9da9_16.action = .yes :=
  documented_iff check_a05095de9da9_16 e
example : tests check_a05095de9da9_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
