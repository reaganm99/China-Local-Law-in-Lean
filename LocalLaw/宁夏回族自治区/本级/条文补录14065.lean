import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十四条（节选）　违反本条例第二十七条规定，有（一）、（二）、（三）、（四）项违法行为之一的，依照产品质量法的有关规定处理。
转引依据与办理记录
-/
def check_1b117e7da3da_34 : Rule :=
  ⟨"违反本条例第二十七条规定，有（一）、（二）、（三）、（四）项违法行为之一的，", "产品质量法的有关规定", "处理", .direct⟩
theorem rule_1b117e7da3da_34 (e : Evidence) :
    documented check_1b117e7da3da_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_1b117e7da3da_34.matter = .yes ∧
      e.identified check_1b117e7da3da_34.basis = .yes ∧ e.fits check_1b117e7da3da_34.matter check_1b117e7da3da_34.basis = .yes ∧
      condition check_1b117e7da3da_34.mode e = true ∧ e.performed check_1b117e7da3da_34.basis check_1b117e7da3da_34.action = .yes :=
  documented_iff check_1b117e7da3da_34 e
example : tests check_1b117e7da3da_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第七条（节选）　对在人口与计划生育工作中做出显著成绩的单位和个人，县级以上人民政府应当按照国家有关规定予以表彰、奖励。
转引依据与办理记录
-/
def check_d5e54530b5b8_7 : Rule :=
  ⟨"对在人口与计划生育工作中做出显著成绩的单位和个人，县级以上人民政府应当", "国家有关规定", "予以表彰、奖励", .direct⟩
theorem rule_d5e54530b5b8_7 (e : Evidence) :
    documented check_d5e54530b5b8_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5e54530b5b8_7.matter = .yes ∧
      e.identified check_d5e54530b5b8_7.basis = .yes ∧ e.fits check_d5e54530b5b8_7.matter check_d5e54530b5b8_7.basis = .yes ∧
      condition check_d5e54530b5b8_7.mode e = true ∧ e.performed check_d5e54530b5b8_7.basis check_d5e54530b5b8_7.action = .yes :=
  documented_iff check_d5e54530b5b8_7 e
example : tests check_d5e54530b5b8_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十五条（节选）　夫妻一方为外国人或者香港、澳门特别行政区居民、台湾同胞、华侨、出国留学人员的，按照国家有关生育规定执行。
转引依据与办理记录
-/
def check_d5e54530b5b8_25 : Rule :=
  ⟨"夫妻一方为外国人或者香港、澳门特别行政区居民、台湾同胞、华侨、出国留学人员的，", "国家有关生育规定", "执行", .direct⟩
theorem rule_d5e54530b5b8_25 (e : Evidence) :
    documented check_d5e54530b5b8_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5e54530b5b8_25.matter = .yes ∧
      e.identified check_d5e54530b5b8_25.basis = .yes ∧ e.fits check_d5e54530b5b8_25.matter check_d5e54530b5b8_25.basis = .yes ∧
      condition check_d5e54530b5b8_25.mode e = true ∧ e.performed check_d5e54530b5b8_25.basis check_d5e54530b5b8_25.action = .yes :=
  documented_iff check_d5e54530b5b8_25 e
example : tests check_d5e54530b5b8_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十六条（节选）　生育登记服务,按照国家有关规定执行。
转引依据与办理记录
-/
def check_d5e54530b5b8_26 : Rule :=
  ⟨"生育登记服务,", "国家有关规定", "执行", .direct⟩
theorem rule_d5e54530b5b8_26 (e : Evidence) :
    documented check_d5e54530b5b8_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5e54530b5b8_26.matter = .yes ∧
      e.identified check_d5e54530b5b8_26.basis = .yes ∧ e.fits check_d5e54530b5b8_26.matter check_d5e54530b5b8_26.basis = .yes ∧
      condition check_d5e54530b5b8_26.mode e = true ∧ e.performed check_d5e54530b5b8_26.basis check_d5e54530b5b8_26.action = .yes :=
  documented_iff check_d5e54530b5b8_26 e
example : tests check_d5e54530b5b8_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十四条（节选）　设区的市、县（市、区）人民代表大会代表建议、批评和意见的办理工作，参照本条例执行。
参照依据与可比性记录
-/
def check_8ced354526ef_44 : Rule :=
  ⟨"设区的市、县（市、区）人民代表大会代表建议、批评和意见的办理工作，", "本条例", "执行", .reference⟩
theorem rule_8ced354526ef_44 (e : Evidence) :
    documented check_8ced354526ef_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_8ced354526ef_44.matter = .yes ∧
      e.identified check_8ced354526ef_44.basis = .yes ∧ e.fits check_8ced354526ef_44.matter check_8ced354526ef_44.basis = .yes ∧
      condition check_8ced354526ef_44.mode e = true ∧ e.performed check_8ced354526ef_44.basis check_8ced354526ef_44.action = .yes :=
  documented_iff check_8ced354526ef_44 e
example : tests check_8ced354526ef_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第四十条（节选）　设区的市、县（市、区）人大常务委员会的人事任免工作参照本条例执行。
参照依据与可比性记录
-/
def check_68a99bfa92ab_40 : Rule :=
  ⟨"设区的市、县（市、区）人大常务委员会的人事任免工作", "本条例", "执行", .reference⟩
theorem rule_68a99bfa92ab_40 (e : Evidence) :
    documented check_68a99bfa92ab_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_68a99bfa92ab_40.matter = .yes ∧
      e.identified check_68a99bfa92ab_40.basis = .yes ∧ e.fits check_68a99bfa92ab_40.matter check_68a99bfa92ab_40.basis = .yes ∧
      condition check_68a99bfa92ab_40.mode e = true ∧ e.performed check_68a99bfa92ab_40.basis check_68a99bfa92ab_40.action = .yes :=
  documented_iff check_68a99bfa92ab_40 e
example : tests check_68a99bfa92ab_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第八条（节选）　县级以上人民政府对有突出贡献的人民调解委员会和人民调解员按照国家规定给予表彰奖励。
转引依据与办理记录
-/
def check_ccf5c4647fde_8 : Rule :=
  ⟨"县级以上人民政府对有突出贡献的人民调解委员会和人民调解员", "国家规定", "给予表彰奖励", .direct⟩
theorem rule_ccf5c4647fde_8 (e : Evidence) :
    documented check_ccf5c4647fde_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_ccf5c4647fde_8.matter = .yes ∧
      e.identified check_ccf5c4647fde_8.basis = .yes ∧ e.fits check_ccf5c4647fde_8.matter check_ccf5c4647fde_8.basis = .yes ∧
      condition check_ccf5c4647fde_8.mode e = true ∧ e.performed check_ccf5c4647fde_8.basis check_ccf5c4647fde_8.action = .yes :=
  documented_iff check_ccf5c4647fde_8 e
example : tests check_ccf5c4647fde_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第四十一条（节选）　自治区行政区域内的事业单位和民办非企业单位实行民主管理，参照本条例执行。
参照依据与可比性记录
-/
def check_aa984d44aca1_41 : Rule :=
  ⟨"自治区行政区域内的事业单位和民办非企业单位实行民主管理，", "本条例", "执行", .reference⟩
theorem rule_aa984d44aca1_41 (e : Evidence) :
    documented check_aa984d44aca1_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa984d44aca1_41.matter = .yes ∧
      e.identified check_aa984d44aca1_41.basis = .yes ∧ e.fits check_aa984d44aca1_41.matter check_aa984d44aca1_41.basis = .yes ∧
      condition check_aa984d44aca1_41.mode e = true ∧ e.performed check_aa984d44aca1_41.basis check_aa984d44aca1_41.action = .yes :=
  documented_iff check_aa984d44aca1_41 e
example : tests check_aa984d44aca1_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第四十二条（节选）　企业实行厂务公开依照《宁夏回族自治区厂务公开条例》的规定执行。
转引依据与办理记录
-/
def check_aa984d44aca1_42 : Rule :=
  ⟨"企业实行厂务公开", "《宁夏回族自治区厂务公开条例》的规定", "执行", .direct⟩
theorem rule_aa984d44aca1_42 (e : Evidence) :
    documented check_aa984d44aca1_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa984d44aca1_42.matter = .yes ∧
      e.identified check_aa984d44aca1_42.basis = .yes ∧ e.fits check_aa984d44aca1_42.matter check_aa984d44aca1_42.basis = .yes ∧
      condition check_aa984d44aca1_42.mode e = true ∧ e.performed check_aa984d44aca1_42.basis check_aa984d44aca1_42.action = .yes :=
  documented_iff check_aa984d44aca1_42 e
example : tests check_aa984d44aca1_42 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十一条（节选）　在优化营商环境工作中做出显著成绩的单位和个人，县级以上人民政府应当按照有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_5c38f80eb4a8_11 : Rule :=
  ⟨"在优化营商环境工作中做出显著成绩的单位和个人，县级以上人民政府应当", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_5c38f80eb4a8_11 (e : Evidence) :
    documented check_5c38f80eb4a8_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_5c38f80eb4a8_11.matter = .yes ∧
      e.identified check_5c38f80eb4a8_11.basis = .yes ∧ e.fits check_5c38f80eb4a8_11.matter check_5c38f80eb4a8_11.basis = .yes ∧
      condition check_5c38f80eb4a8_11.mode e = true ∧ e.performed check_5c38f80eb4a8_11.basis check_5c38f80eb4a8_11.action = .yes :=
  documented_iff check_5c38f80eb4a8_11 e
example : tests check_5c38f80eb4a8_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当简化市场主体注销办理流程，协同办理市场监管、税务、社会保险、海关等各类注销业务，对未开展经营活动、申请注销登记前未发生债权债务或者已将债权债务清偿完结的市场主体，可以按照简易程序办理注销登记。
转引依据与办理记录
-/
def check_5c38f80eb4a8_26 : Rule :=
  ⟨"县级以上人民政府有关部门应当简化市场主体注销办理流程，协同办理市场监管、税务、社会保险、海关等各类注销业务，对未开展经营活动、申请注销登记前未发生债权债务或者已将债权债务清偿完结的市场主体，可以", "简易程序", "办理注销登记", .direct⟩
theorem rule_5c38f80eb4a8_26 (e : Evidence) :
    documented check_5c38f80eb4a8_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_5c38f80eb4a8_26.matter = .yes ∧
      e.identified check_5c38f80eb4a8_26.basis = .yes ∧ e.fits check_5c38f80eb4a8_26.matter check_5c38f80eb4a8_26.basis = .yes ∧
      condition check_5c38f80eb4a8_26.mode e = true ∧ e.performed check_5c38f80eb4a8_26.basis check_5c38f80eb4a8_26.action = .yes :=
  documented_iff check_5c38f80eb4a8_26 e
example : tests check_5c38f80eb4a8_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第九条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_d998ad322815_9 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "国家和自治区有关规定", "给予表彰和奖励", .direct⟩
theorem rule_d998ad322815_9 (e : Evidence) :
    documented check_d998ad322815_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_d998ad322815_9.matter = .yes ∧
      e.identified check_d998ad322815_9.basis = .yes ∧ e.fits check_d998ad322815_9.matter check_d998ad322815_9.basis = .yes ∧
      condition check_d998ad322815_9.mode e = true ∧ e.performed check_d998ad322815_9.basis check_d998ad322815_9.action = .yes :=
  documented_iff check_d998ad322815_9 e
example : tests check_d998ad322815_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十八条（节选）　科技人员取得职务科技成果转化现金奖励的，依照国家规定享受个人所得税优惠。
转引依据与办理记录
-/
def check_5b27dbb86639_38 : Rule :=
  ⟨"科技人员取得职务科技成果转化现金奖励的，", "国家规定", "享受个人所得税优惠", .direct⟩
theorem rule_5b27dbb86639_38 (e : Evidence) :
    documented check_5b27dbb86639_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_5b27dbb86639_38.matter = .yes ∧
      e.identified check_5b27dbb86639_38.basis = .yes ∧ e.fits check_5b27dbb86639_38.matter check_5b27dbb86639_38.basis = .yes ∧
      condition check_5b27dbb86639_38.mode e = true ∧ e.performed check_5b27dbb86639_38.basis check_5b27dbb86639_38.action = .yes :=
  documented_iff check_5b27dbb86639_38 e
example : tests check_5b27dbb86639_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第七条（节选）　经营者销售商品或者提供服务，应当依照有关法律、法规的规定履行义务。
转引依据与办理记录
-/
def check_3bcca7453f14_7 : Rule :=
  ⟨"经营者销售商品或者提供服务，应当", "有关法律、法规的规定", "履行义务", .direct⟩
theorem rule_3bcca7453f14_7 (e : Evidence) :
    documented check_3bcca7453f14_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_3bcca7453f14_7.matter = .yes ∧
      e.identified check_3bcca7453f14_7.basis = .yes ∧ e.fits check_3bcca7453f14_7.matter check_3bcca7453f14_7.basis = .yes ∧
      condition check_3bcca7453f14_7.mode e = true ∧ e.performed check_3bcca7453f14_7.basis check_3bcca7453f14_7.action = .yes :=
  documented_iff check_3bcca7453f14_7 e
example : tests check_3bcca7453f14_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十五条（节选）　新建、改建、扩建公共文化设施，应当按照国家和自治区规定的标准建设和配置无障碍设施设备。
转引依据与办理记录
-/
def check_c500cf2f13d9_15 : Rule :=
  ⟨"新建、改建、扩建公共文化设施，应当", "国家和自治区规定的标准", "建设和配置无障碍设施设备", .direct⟩
theorem rule_c500cf2f13d9_15 (e : Evidence) :
    documented check_c500cf2f13d9_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_c500cf2f13d9_15.matter = .yes ∧
      e.identified check_c500cf2f13d9_15.basis = .yes ∧ e.fits check_c500cf2f13d9_15.matter check_c500cf2f13d9_15.basis = .yes ∧
      condition check_c500cf2f13d9_15.mode e = true ∧ e.performed check_c500cf2f13d9_15.basis check_c500cf2f13d9_15.action = .yes :=
  documented_iff check_c500cf2f13d9_15 e
example : tests check_c500cf2f13d9_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第十七条（节选）　新建、改建、扩建居民住宅区应当按照有关规定和标准规划、建设配套的公共文化设施。
转引依据与办理记录
-/
def check_c500cf2f13d9_17 : Rule :=
  ⟨"新建、改建、扩建居民住宅区应当", "有关规定和标准", "规划、建设配套的公共文化设施", .direct⟩
theorem rule_c500cf2f13d9_17 (e : Evidence) :
    documented check_c500cf2f13d9_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_c500cf2f13d9_17.matter = .yes ∧
      e.identified check_c500cf2f13d9_17.basis = .yes ∧ e.fits check_c500cf2f13d9_17.matter check_c500cf2f13d9_17.basis = .yes ∧
      condition check_c500cf2f13d9_17.mode e = true ∧ e.performed check_c500cf2f13d9_17.basis check_c500cf2f13d9_17.action = .yes :=
  documented_iff check_c500cf2f13d9_17 e
example : tests check_c500cf2f13d9_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十八条（节选）　对社会力量参与公共文化服务的，县级以上人民政府应当在用地、资金等方面按照国家和自治区有关规定给予支持。
转引依据与办理记录
-/
def check_c500cf2f13d9_38 : Rule :=
  ⟨"对社会力量参与公共文化服务的，县级以上人民政府应当在用地、资金等方面", "国家和自治区有关规定", "给予支持", .direct⟩
theorem rule_c500cf2f13d9_38 (e : Evidence) :
    documented check_c500cf2f13d9_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_c500cf2f13d9_38.matter = .yes ∧
      e.identified check_c500cf2f13d9_38.basis = .yes ∧ e.fits check_c500cf2f13d9_38.matter check_c500cf2f13d9_38.basis = .yes ∧
      condition check_c500cf2f13d9_38.mode e = true ∧ e.performed check_c500cf2f13d9_38.basis check_c500cf2f13d9_38.action = .yes :=
  documented_iff check_c500cf2f13d9_38 e
example : tests check_c500cf2f13d9_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十一条（节选）　公路养护、改建所需砂、石、土料场、生产用地等，应当按照有关规定报请县级以上人民政府有关行政主管部门划定。
转引依据与办理记录
-/
def check_1db3dfbe6d54_11 : Rule :=
  ⟨"公路养护、改建所需砂、石、土料场、生产用地等，应当", "有关规定", "报请县级以上人民政府有关行政主管部门划定", .direct⟩
theorem rule_1db3dfbe6d54_11 (e : Evidence) :
    documented check_1db3dfbe6d54_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_1db3dfbe6d54_11.matter = .yes ∧
      e.identified check_1db3dfbe6d54_11.basis = .yes ∧ e.fits check_1db3dfbe6d54_11.matter check_1db3dfbe6d54_11.basis = .yes ∧
      condition check_1db3dfbe6d54_11.mode e = true ∧ e.performed check_1db3dfbe6d54_11.basis check_1db3dfbe6d54_11.action = .yes :=
  documented_iff check_1db3dfbe6d54_11 e
example : tests check_1db3dfbe6d54_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十五条（节选）　公路穿越城镇的路段，建筑控制区管理由交通运输主管部门和建设部门共同确定城市道路与公路的界线后，依照有关规定，按各自的职责负责控制公路两侧建筑物、构筑物和工程设施的建设。
转引依据与办理记录
-/
def check_1db3dfbe6d54_35 : Rule :=
  ⟨"公路穿越城镇的路段，建筑控制区管理由交通运输主管部门和建设部门共同确定城市道路与公路的界线后，", "有关规定", "按各自的职责负责控制公路两侧建筑物、构筑物和工程设施的建设", .direct⟩
theorem rule_1db3dfbe6d54_35 (e : Evidence) :
    documented check_1db3dfbe6d54_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_1db3dfbe6d54_35.matter = .yes ∧
      e.identified check_1db3dfbe6d54_35.basis = .yes ∧ e.fits check_1db3dfbe6d54_35.matter check_1db3dfbe6d54_35.basis = .yes ∧
      condition check_1db3dfbe6d54_35.mode e = true ∧ e.performed check_1db3dfbe6d54_35.basis check_1db3dfbe6d54_35.action = .yes :=
  documented_iff check_1db3dfbe6d54_35 e
example : tests check_1db3dfbe6d54_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十四条（节选）　闲置的国有宾馆、招待所、培训中心、办公楼等适宜改造为养老服务设施的，财政、国有资产管理、国土资源等主管部门应当按照有关规定办理相关手续。
转引依据与办理记录
-/
def check_89febef5e369_14 : Rule :=
  ⟨"闲置的国有宾馆、招待所、培训中心、办公楼等适宜改造为养老服务设施的，财政、国有资产管理、国土资源等主管部门应当", "有关规定", "办理相关手续", .direct⟩
theorem rule_89febef5e369_14 (e : Evidence) :
    documented check_89febef5e369_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_89febef5e369_14.matter = .yes ∧
      e.identified check_89febef5e369_14.basis = .yes ∧ e.fits check_89febef5e369_14.matter check_89febef5e369_14.basis = .yes ∧
      condition check_89febef5e369_14.mode e = true ∧ e.performed check_89febef5e369_14.basis check_89febef5e369_14.action = .yes :=
  documented_iff check_89febef5e369_14 e
example : tests check_89febef5e369_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二条（节选）　前款规定以外从事其他司法鉴定业务的鉴定机构、鉴定人，依照相关法律、行政法规进行管理。
转引依据与办理记录
-/
def check_9325cd749710_2 : Rule :=
  ⟨"前款规定以外从事其他司法鉴定业务的鉴定机构、鉴定人，", "相关法律、行政法规", "进行管理", .direct⟩
theorem rule_9325cd749710_2 (e : Evidence) :
    documented check_9325cd749710_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_9325cd749710_2.matter = .yes ∧
      e.identified check_9325cd749710_2.basis = .yes ∧ e.fits check_9325cd749710_2.matter check_9325cd749710_2.basis = .yes ∧
      condition check_9325cd749710_2.mode e = true ∧ e.performed check_9325cd749710_2.basis check_9325cd749710_2.action = .yes :=
  documented_iff check_9325cd749710_2 e
example : tests check_9325cd749710_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十条（节选）　个人、法人和非法人组织认为司法鉴定机构或者司法鉴定人在司法鉴定活动中有违法违规情形的，可以向司法行政部门或者司法鉴定行业协会投诉，司法行政部门或者司法鉴定行业协会应当依法受理，按照规定的权限和要求进行调查处理并书面答复投诉人。
转引依据与办理记录
-/
def check_9325cd749710_40 : Rule :=
  ⟨"个人、法人和非法人组织认为司法鉴定机构或者司法鉴定人在司法鉴定活动中有违法违规情形的，可以向司法行政部门或者司法鉴定行业协会投诉，司法行政部门或者司法鉴定行业协会应当依法受理，", "规定的权限和要求", "进行调查处理并书面答复投诉人", .direct⟩
theorem rule_9325cd749710_40 (e : Evidence) :
    documented check_9325cd749710_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_9325cd749710_40.matter = .yes ∧
      e.identified check_9325cd749710_40.basis = .yes ∧ e.fits check_9325cd749710_40.matter check_9325cd749710_40.basis = .yes ∧
      condition check_9325cd749710_40.mode e = true ∧ e.performed check_9325cd749710_40.basis check_9325cd749710_40.action = .yes :=
  documented_iff check_9325cd749710_40 e
example : tests check_9325cd749710_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十二条（节选）　新建、改建、扩建产生、贮存、利用、处置固体废物的建设项目，生态环境影响报告书、生态环境影响报告表应当详细分析固体废物种类、产生量、贮存、利用、处置情况以及污染防治措施，并按照国家和自治区有关规定开展生态环境影响后评价。
转引依据与办理记录
-/
def check_81eb94a0b204_12 : Rule :=
  ⟨"新建、改建、扩建产生、贮存、利用、处置固体废物的建设项目，生态环境影响报告书、生态环境影响报告表应当详细分析固体废物种类、产生量、贮存、利用、处置情况以及污染防治措施，并", "国家和自治区有关规定", "开展生态环境影响后评价", .direct⟩
theorem rule_81eb94a0b204_12 (e : Evidence) :
    documented check_81eb94a0b204_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_81eb94a0b204_12.matter = .yes ∧
      e.identified check_81eb94a0b204_12.basis = .yes ∧ e.fits check_81eb94a0b204_12.matter check_81eb94a0b204_12.basis = .yes ∧
      condition check_81eb94a0b204_12.mode e = true ∧ e.performed check_81eb94a0b204_12.basis check_81eb94a0b204_12.action = .yes :=
  documented_iff check_81eb94a0b204_12 e
example : tests check_81eb94a0b204_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十二条（节选）　修改国土空间详细规划的，组织编制机关应当对修改的必要性进行论证，公开征求利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后方可修改，按照原审批程序报批。
转引依据与办理记录
-/
def check_2621b1950e60_22 : Rule :=
  ⟨"修改国土空间详细规划的，组织编制机关应当对修改的必要性进行论证，公开征求利害关系人的意见，并向原审批机关提出专题报告，经原审批机关同意后方可修改，", "原审批程序", "报批", .direct⟩
theorem rule_2621b1950e60_22 (e : Evidence) :
    documented check_2621b1950e60_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_2621b1950e60_22.matter = .yes ∧
      e.identified check_2621b1950e60_22.basis = .yes ∧ e.fits check_2621b1950e60_22.matter check_2621b1950e60_22.basis = .yes ∧
      condition check_2621b1950e60_22.mode e = true ∧ e.performed check_2621b1950e60_22.basis check_2621b1950e60_22.action = .yes :=
  documented_iff check_2621b1950e60_22 e
example : tests check_2621b1950e60_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十条（节选）　临时建设的规划管理，按照自治区有关规定执行。
转引依据与办理记录
-/
def check_2621b1950e60_50 : Rule :=
  ⟨"临时建设的规划管理，", "自治区有关规定", "执行", .direct⟩
theorem rule_2621b1950e60_50 (e : Evidence) :
    documented check_2621b1950e60_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_2621b1950e60_50.matter = .yes ∧
      e.identified check_2621b1950e60_50.basis = .yes ∧ e.fits check_2621b1950e60_50.matter check_2621b1950e60_50.basis = .yes ∧
      condition check_2621b1950e60_50.mode e = true ∧ e.performed check_2621b1950e60_50.basis check_2621b1950e60_50.action = .yes :=
  documented_iff check_2621b1950e60_50 e
example : tests check_2621b1950e60_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十一条（节选）　临时使用土地的期限按照国家有关规定执行。
转引依据与办理记录
-/
def check_ff1f1d0a0ad6_31 : Rule :=
  ⟨"临时使用土地的期限", "国家有关规定", "执行", .direct⟩
theorem rule_ff1f1d0a0ad6_31 (e : Evidence) :
    documented check_ff1f1d0a0ad6_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff1f1d0a0ad6_31.matter = .yes ∧
      e.identified check_ff1f1d0a0ad6_31.basis = .yes ∧ e.fits check_ff1f1d0a0ad6_31.matter check_ff1f1d0a0ad6_31.basis = .yes ∧
      condition check_ff1f1d0a0ad6_31.mode e = true ∧ e.performed check_ff1f1d0a0ad6_31.basis check_ff1f1d0a0ad6_31.action = .yes :=
  documented_iff check_ff1f1d0a0ad6_31 e
example : tests check_ff1f1d0a0ad6_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十二条（节选）　涉及房地产转让的，按照房地产转让相关法律、法规的规定办理转让手续。
转引依据与办理记录
-/
def check_ff1f1d0a0ad6_52 : Rule :=
  ⟨"涉及房地产转让的，", "房地产转让相关法律、法规的规定", "办理转让手续", .direct⟩
theorem rule_ff1f1d0a0ad6_52 (e : Evidence) :
    documented check_ff1f1d0a0ad6_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff1f1d0a0ad6_52.matter = .yes ∧
      e.identified check_ff1f1d0a0ad6_52.basis = .yes ∧ e.fits check_ff1f1d0a0ad6_52.matter check_ff1f1d0a0ad6_52.basis = .yes ∧
      condition check_ff1f1d0a0ad6_52.mode e = true ∧ e.performed check_ff1f1d0a0ad6_52.basis check_ff1f1d0a0ad6_52.action = .yes :=
  documented_iff check_ff1f1d0a0ad6_52 e
example : tests check_ff1f1d0a0ad6_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十三条（节选）　以划拨方式取得的国有建设用地使用权出租的，应当按照有关规定申报并缴纳租金中所含土地收益，纳入土地出让收入管理。
转引依据与办理记录
-/
def check_ff1f1d0a0ad6_53 : Rule :=
  ⟨"以划拨方式取得的国有建设用地使用权出租的，应当", "有关规定", "申报并缴纳租金中所含土地收益，纳入土地出让收入管理", .direct⟩
theorem rule_ff1f1d0a0ad6_53 (e : Evidence) :
    documented check_ff1f1d0a0ad6_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff1f1d0a0ad6_53.matter = .yes ∧
      e.identified check_ff1f1d0a0ad6_53.basis = .yes ∧ e.fits check_ff1f1d0a0ad6_53.matter check_ff1f1d0a0ad6_53.basis = .yes ∧
      condition check_ff1f1d0a0ad6_53.mode e = true ∧ e.performed check_ff1f1d0a0ad6_53.basis check_ff1f1d0a0ad6_53.action = .yes :=
  documented_iff check_ff1f1d0a0ad6_53 e
example : tests check_ff1f1d0a0ad6_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十七条（节选）　街道办事处履行土地管理相关职责的，参照本条例关于乡（镇）人民政府的有关规定执行。
参照依据与可比性记录
-/
def check_ff1f1d0a0ad6_67 : Rule :=
  ⟨"街道办事处履行土地管理相关职责的，", "本条例关于乡（镇）人民政府的有关规定", "执行", .reference⟩
theorem rule_ff1f1d0a0ad6_67 (e : Evidence) :
    documented check_ff1f1d0a0ad6_67 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff1f1d0a0ad6_67.matter = .yes ∧
      e.identified check_ff1f1d0a0ad6_67.basis = .yes ∧ e.fits check_ff1f1d0a0ad6_67.matter check_ff1f1d0a0ad6_67.basis = .yes ∧
      condition check_ff1f1d0a0ad6_67.mode e = true ∧ e.performed check_ff1f1d0a0ad6_67.basis check_ff1f1d0a0ad6_67.action = .yes :=
  documented_iff check_ff1f1d0a0ad6_67 e
example : tests check_ff1f1d0a0ad6_67 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十四条（节选）　土壤污染责任人不明确或者存在争议的，按照国家有关规定认定。
转引依据与办理记录
-/
def check_92d345c53998_34 : Rule :=
  ⟨"土壤污染责任人不明确或者存在争议的，", "国家有关规定", "认定", .direct⟩
theorem rule_92d345c53998_34 (e : Evidence) :
    documented check_92d345c53998_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_92d345c53998_34.matter = .yes ∧
      e.identified check_92d345c53998_34.basis = .yes ∧ e.fits check_92d345c53998_34.matter check_92d345c53998_34.basis = .yes ∧
      condition check_92d345c53998_34.mode e = true ∧ e.performed check_92d345c53998_34.basis check_92d345c53998_34.action = .yes :=
  documented_iff check_92d345c53998_34 e
example : tests check_92d345c53998_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十八条（节选）　对列入建设用地土壤污染风险管控和修复名录的地块，土壤污染责任人应当按照国家规定以及土壤污染风险评估报告的要求，制定风险管控方案，采取风险管控措施，定期向所在地生态环境主管部门报告并实施。
转引依据与办理记录
-/
def check_92d345c53998_38 : Rule :=
  ⟨"对列入建设用地土壤污染风险管控和修复名录的地块，土壤污染责任人应当", "国家规定以及土壤污染风险评估报告的要求", "制定风险管控方案，采取风险管控措施，定期向所在地生态环境主管部门报告并实施", .direct⟩
theorem rule_92d345c53998_38 (e : Evidence) :
    documented check_92d345c53998_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_92d345c53998_38.matter = .yes ∧
      e.identified check_92d345c53998_38.basis = .yes ∧ e.fits check_92d345c53998_38.matter check_92d345c53998_38.basis = .yes ∧
      condition check_92d345c53998_38.mode e = true ∧ e.performed check_92d345c53998_38.basis check_92d345c53998_38.action = .yes :=
  documented_iff check_92d345c53998_38 e
example : tests check_92d345c53998_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十三条（节选）　自治区人民政府农业农村、林业草原主管部门应当会同生态环境主管部门，按照国家规定将农用地划分为优先保护类、安全利用类和严格管控类。
转引依据与办理记录
-/
def check_92d345c53998_43 : Rule :=
  ⟨"自治区人民政府农业农村、林业草原主管部门应当会同生态环境主管部门，", "国家规定", "将农用地划分为优先保护类、安全利用类和严格管控类", .direct⟩
theorem rule_92d345c53998_43 (e : Evidence) :
    documented check_92d345c53998_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_92d345c53998_43.matter = .yes ∧
      e.identified check_92d345c53998_43.basis = .yes ∧ e.fits check_92d345c53998_43.matter check_92d345c53998_43.basis = .yes ∧
      condition check_92d345c53998_43.mode e = true ∧ e.performed check_92d345c53998_43.basis check_92d345c53998_43.action = .yes :=
  documented_iff check_92d345c53998_43 e
example : tests check_92d345c53998_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十八条（节选）　以划拨方式取得土地使用权的，转让房地产时，应当按照国务院规定，报有批准权的人民政府审批。
转引依据与办理记录
-/
def check_e556c6cd0450_28 : Rule :=
  ⟨"以划拨方式取得土地使用权的，转让房地产时，应当", "国务院规定", "报有批准权的人民政府审批", .direct⟩
theorem rule_e556c6cd0450_28 (e : Evidence) :
    documented check_e556c6cd0450_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_e556c6cd0450_28.matter = .yes ∧
      e.identified check_e556c6cd0450_28.basis = .yes ∧ e.fits check_e556c6cd0450_28.matter check_e556c6cd0450_28.basis = .yes ∧
      condition check_e556c6cd0450_28.mode e = true ∧ e.performed check_e556c6cd0450_28.basis check_e556c6cd0450_28.action = .yes :=
  documented_iff check_e556c6cd0450_28 e
example : tests check_e556c6cd0450_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第四条（节选）　有关法律、法规规定由林业草原主管部门等管理的城市绿化工作，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_b31bf001f97b_4 : Rule :=
  ⟨"有关法律、法规规定由林业草原主管部门等管理的城市绿化工作，", "有关法律、法规", "执行", .direct⟩
theorem rule_b31bf001f97b_4 (e : Evidence) :
    documented check_b31bf001f97b_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_4.matter = .yes ∧
      e.identified check_b31bf001f97b_4.basis = .yes ∧ e.fits check_b31bf001f97b_4.matter check_b31bf001f97b_4.basis = .yes ∧
      condition check_b31bf001f97b_4.mode e = true ∧ e.performed check_b31bf001f97b_4.basis check_b31bf001f97b_4.action = .yes :=
  documented_iff check_b31bf001f97b_4 e
example : tests check_b31bf001f97b_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第八条（节选）　创建国家园林城市的，按照国家园林城市标准执行。
转引依据与办理记录
-/
def check_b31bf001f97b_8 : Rule :=
  ⟨"创建国家园林城市的，", "国家园林城市标准", "执行", .direct⟩
theorem rule_b31bf001f97b_8 (e : Evidence) :
    documented check_b31bf001f97b_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_8.matter = .yes ∧
      e.identified check_b31bf001f97b_8.basis = .yes ∧ e.fits check_b31bf001f97b_8.matter check_b31bf001f97b_8.basis = .yes ∧
      condition check_b31bf001f97b_8.mode e = true ∧ e.performed check_b31bf001f97b_8.basis check_b31bf001f97b_8.action = .yes :=
  documented_iff check_b31bf001f97b_8 e
example : tests check_b31bf001f97b_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十条（节选）　自然资源主管部门应当严格按照绿化用地规定所占比例，审批建设项目规划方案，以确保城市绿化用地面积。
转引依据与办理记录
-/
def check_b31bf001f97b_10 : Rule :=
  ⟨"自然资源主管部门应当严格", "绿化用地规定所占比例", "审批建设项目规划方案，以确保城市绿化用地面积", .direct⟩
theorem rule_b31bf001f97b_10 (e : Evidence) :
    documented check_b31bf001f97b_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_10.matter = .yes ∧
      e.identified check_b31bf001f97b_10.basis = .yes ∧ e.fits check_b31bf001f97b_10.matter check_b31bf001f97b_10.basis = .yes ∧
      condition check_b31bf001f97b_10.mode e = true ∧ e.performed check_b31bf001f97b_10.basis check_b31bf001f97b_10.action = .yes :=
  documented_iff check_b31bf001f97b_10 e
example : tests check_b31bf001f97b_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十九条（节选）　因国家建设确需占用城市规划绿地或者城市中已有绿地的，须经自然资源主管部门或者城市绿化行政主管部门批准，并按照有关规定办理规划和用地手续。
转引依据与办理记录
-/
def check_b31bf001f97b_19 : Rule :=
  ⟨"因国家建设确需占用城市规划绿地或者城市中已有绿地的，须经自然资源主管部门或者城市绿化行政主管部门批准，并", "有关规定", "办理规划和用地手续", .direct⟩
theorem rule_b31bf001f97b_19 (e : Evidence) :
    documented check_b31bf001f97b_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_19.matter = .yes ∧
      e.identified check_b31bf001f97b_19.basis = .yes ∧ e.fits check_b31bf001f97b_19.matter check_b31bf001f97b_19.basis = .yes ∧
      condition check_b31bf001f97b_19.mode e = true ∧ e.performed check_b31bf001f97b_19.basis check_b31bf001f97b_19.action = .yes :=
  documented_iff check_b31bf001f97b_19 e
example : tests check_b31bf001f97b_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十条（节选）　因建设或者其他特殊需要临时占用城市绿地的，必须经城市绿化行政主管部门同意，按照有关规定办理临时用地手续。
转引依据与办理记录
-/
def check_b31bf001f97b_20 : Rule :=
  ⟨"因建设或者其他特殊需要临时占用城市绿地的，必须经城市绿化行政主管部门同意，", "有关规定", "办理临时用地手续", .direct⟩
theorem rule_b31bf001f97b_20 (e : Evidence) :
    documented check_b31bf001f97b_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_20.matter = .yes ∧
      e.identified check_b31bf001f97b_20.basis = .yes ∧ e.fits check_b31bf001f97b_20.matter check_b31bf001f97b_20.basis = .yes ∧
      condition check_b31bf001f97b_20.mode e = true ∧ e.performed check_b31bf001f97b_20.basis check_b31bf001f97b_20.action = .yes :=
  documented_iff check_b31bf001f97b_20 e
example : tests check_b31bf001f97b_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十三条（节选）　经批准砍伐城市树木的，应当对树权所有者给予补偿，并按照国家有关规定补植树木或者采取其他补救措施。
转引依据与办理记录
-/
def check_b31bf001f97b_23 : Rule :=
  ⟨"经批准砍伐城市树木的，应当对树权所有者给予补偿，并", "国家有关规定", "补植树木或者采取其他补救措施", .direct⟩
theorem rule_b31bf001f97b_23 (e : Evidence) :
    documented check_b31bf001f97b_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_23.matter = .yes ∧
      e.identified check_b31bf001f97b_23.basis = .yes ∧ e.fits check_b31bf001f97b_23.matter check_b31bf001f97b_23.basis = .yes ∧
      condition check_b31bf001f97b_23.mode e = true ∧ e.performed check_b31bf001f97b_23.basis check_b31bf001f97b_23.action = .yes :=
  documented_iff check_b31bf001f97b_23 e
example : tests check_b31bf001f97b_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十八条（节选）　因特殊需要迁移古树名木的，依照《古树名木保护条例》有关规定执行。
转引依据与办理记录
-/
def check_b31bf001f97b_28 : Rule :=
  ⟨"因特殊需要迁移古树名木的，", "《古树名木保护条例》有关规定", "执行", .direct⟩
theorem rule_b31bf001f97b_28 (e : Evidence) :
    documented check_b31bf001f97b_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_28.matter = .yes ∧
      e.identified check_b31bf001f97b_28.basis = .yes ∧ e.fits check_b31bf001f97b_28.matter check_b31bf001f97b_28.basis = .yes ∧
      condition check_b31bf001f97b_28.mode e = true ∧ e.performed check_b31bf001f97b_28.basis check_b31bf001f97b_28.action = .yes :=
  documented_iff check_b31bf001f97b_28 e
example : tests check_b31bf001f97b_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第四十一条（节选）　未设镇建设的工矿区、农林牧场、风景旅游区等城市型居民点的绿化管理工作，可参照本条例执行。
参照依据与可比性记录
-/
def check_b31bf001f97b_41 : Rule :=
  ⟨"未设镇建设的工矿区、农林牧场、风景旅游区等城市型居民点的绿化管理工作，可", "本条例", "执行", .reference⟩
theorem rule_b31bf001f97b_41 (e : Evidence) :
    documented check_b31bf001f97b_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_b31bf001f97b_41.matter = .yes ∧
      e.identified check_b31bf001f97b_41.basis = .yes ∧ e.fits check_b31bf001f97b_41.matter check_b31bf001f97b_41.basis = .yes ∧
      condition check_b31bf001f97b_41.mode e = true ∧ e.performed check_b31bf001f97b_41.basis check_b31bf001f97b_41.action = .yes :=
  documented_iff check_b31bf001f97b_41 e
example : tests check_b31bf001f97b_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十七条（节选）　其他奶畜原奶及其乳制品的生产经营等活动参照本条例执行。
参照依据与可比性记录
-/
def check_ebafe9aca48f_57 : Rule :=
  ⟨"其他奶畜原奶及其乳制品的生产经营等活动", "本条例", "执行", .reference⟩
theorem rule_ebafe9aca48f_57 (e : Evidence) :
    documented check_ebafe9aca48f_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_ebafe9aca48f_57.matter = .yes ∧
      e.identified check_ebafe9aca48f_57.basis = .yes ∧ e.fits check_ebafe9aca48f_57.matter check_ebafe9aca48f_57.basis = .yes ∧
      condition check_ebafe9aca48f_57.mode e = true ∧ e.performed check_ebafe9aca48f_57.basis check_ebafe9aca48f_57.action = .yes :=
  documented_iff check_ebafe9aca48f_57 e
example : tests check_ebafe9aca48f_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十九条（节选）　宗教活动场所扩建、异地重建以及其他固定宗教活动处所变更为寺观教堂的，应当按照设立宗教活动场所程序办理。
转引依据与办理记录
-/
def check_cb084507879e_29 : Rule :=
  ⟨"宗教活动场所扩建、异地重建以及其他固定宗教活动处所变更为寺观教堂的，应当", "设立宗教活动场所程序", "办理", .direct⟩
theorem rule_cb084507879e_29 (e : Evidence) :
    documented check_cb084507879e_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb084507879e_29.matter = .yes ∧
      e.identified check_cb084507879e_29.basis = .yes ∧ e.fits check_cb084507879e_29.matter check_cb084507879e_29.basis = .yes ∧
      condition check_cb084507879e_29.mode e = true ∧ e.performed check_cb084507879e_29.basis check_cb084507879e_29.action = .yes :=
  documented_iff check_cb084507879e_29 e
example : tests check_cb084507879e_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十条（节选）　宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像，应当按照有关规定报国家宗教事务部门批准。
转引依据与办理记录
-/
def check_cb084507879e_30 : Rule :=
  ⟨"宗教团体、寺观教堂拟在寺观教堂内修建大型露天宗教造像，应当", "有关规定", "报国家宗教事务部门批准", .direct⟩
theorem rule_cb084507879e_30 (e : Evidence) :
    documented check_cb084507879e_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb084507879e_30.matter = .yes ∧
      e.identified check_cb084507879e_30.basis = .yes ∧ e.fits check_cb084507879e_30.matter check_cb084507879e_30.basis = .yes ∧
      condition check_cb084507879e_30.mode e = true ∧ e.performed check_cb084507879e_30.basis check_cb084507879e_30.action = .yes :=
  documented_iff check_cb084507879e_30 e
example : tests check_cb084507879e_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十四条（节选）　宗教教职人员离任宗教活动场所主要教职，该场所应当按照任职备案程序向县级人民政府宗教事务部门办理注销备案手续。
转引依据与办理记录
-/
def check_cb084507879e_34 : Rule :=
  ⟨"宗教教职人员离任宗教活动场所主要教职，该场所应当", "任职备案程序", "向县级人民政府宗教事务部门办理注销备案手续", .direct⟩
theorem rule_cb084507879e_34 (e : Evidence) :
    documented check_cb084507879e_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_cb084507879e_34.matter = .yes ∧
      e.identified check_cb084507879e_34.basis = .yes ∧ e.fits check_cb084507879e_34.matter check_cb084507879e_34.basis = .yes ∧
      condition check_cb084507879e_34.mode e = true ∧ e.performed check_cb084507879e_34.basis check_cb084507879e_34.action = .yes :=
  documented_iff check_cb084507879e_34 e
example : tests check_cb084507879e_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二条（节选）　常务委员会依据宪法、法律和本办法的规定，行使监督职权。
转引依据与办理记录
-/
def check_b4591d5a5cb1_2 : Rule :=
  ⟨"常务委员会", "宪法、法律和本办法的规定", "行使监督职权", .direct⟩
theorem rule_b4591d5a5cb1_2 (e : Evidence) :
    documented check_b4591d5a5cb1_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_b4591d5a5cb1_2.matter = .yes ∧
      e.identified check_b4591d5a5cb1_2.basis = .yes ∧ e.fits check_b4591d5a5cb1_2.matter check_b4591d5a5cb1_2.basis = .yes ∧
      condition check_b4591d5a5cb1_2.mode e = true ∧ e.performed check_b4591d5a5cb1_2.basis check_b4591d5a5cb1_2.action = .yes :=
  documented_iff check_b4591d5a5cb1_2 e
example : tests check_b4591d5a5cb1_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十一条（节选）　常务委员会开展规范性文件备案审查工作，依照立法法、监督法、全国人民代表大会常务委员会的有关决定和《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定执行。
转引依据与办理记录
-/
def check_b4591d5a5cb1_41 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查工作，", "立法法、监督法、全国人民代表大会常务委员会的有关决定和《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的规定", "执行", .direct⟩
theorem rule_b4591d5a5cb1_41 (e : Evidence) :
    documented check_b4591d5a5cb1_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_b4591d5a5cb1_41.matter = .yes ∧
      e.identified check_b4591d5a5cb1_41.basis = .yes ∧ e.fits check_b4591d5a5cb1_41.matter check_b4591d5a5cb1_41.basis = .yes ∧
      condition check_b4591d5a5cb1_41.mode e = true ∧ e.performed check_b4591d5a5cb1_41.basis check_b4591d5a5cb1_41.action = .yes :=
  documented_iff check_b4591d5a5cb1_41 e
example : tests check_b4591d5a5cb1_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十四条（节选）　公司董事会、监事会中职工代表的产生，依照《中华人民共和国公司法》的有关规定执行。
转引依据与办理记录
-/
def check_14a8966173ab_34 : Rule :=
  ⟨"公司董事会、监事会中职工代表的产生，", "《中华人民共和国公司法》的有关规定", "执行", .direct⟩
theorem rule_14a8966173ab_34 (e : Evidence) :
    documented check_14a8966173ab_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_14a8966173ab_34.matter = .yes ∧
      e.identified check_14a8966173ab_34.basis = .yes ∧ e.fits check_14a8966173ab_34.matter check_14a8966173ab_34.basis = .yes ∧
      condition check_14a8966173ab_34.mode e = true ∧ e.performed check_14a8966173ab_34.basis check_14a8966173ab_34.action = .yes :=
  documented_iff check_14a8966173ab_34 e
example : tests check_14a8966173ab_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第七条（节选）　教师职务实行聘任制，具体聘任办法按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_0b1039559448_7 : Rule :=
  ⟨"教师职务实行聘任制，具体聘任办法", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_0b1039559448_7 (e : Evidence) :
    documented check_0b1039559448_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b1039559448_7.matter = .yes ∧
      e.identified check_0b1039559448_7.basis = .yes ∧ e.fits check_0b1039559448_7.matter check_0b1039559448_7.basis = .yes ∧
      condition check_0b1039559448_7.mode e = true ∧ e.performed check_0b1039559448_7.basis check_0b1039559448_7.action = .yes :=
  documented_iff check_0b1039559448_7 e
example : tests check_0b1039559448_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四条（节选）　各级工会组织依照国家有关规定，对矿山安全工作实施群众监督。
转引依据与办理记录
-/
def check_0e915245e41b_4 : Rule :=
  ⟨"各级工会组织", "国家有关规定", "对矿山安全工作实施群众监督", .direct⟩
theorem rule_0e915245e41b_4 (e : Evidence) :
    documented check_0e915245e41b_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e915245e41b_4.matter = .yes ∧
      e.identified check_0e915245e41b_4.basis = .yes ∧ e.fits check_0e915245e41b_4.matter check_0e915245e41b_4.basis = .yes ∧
      condition check_0e915245e41b_4.mode e = true ∧ e.performed check_0e915245e41b_4.basis check_0e915245e41b_4.action = .yes :=
  documented_iff check_0e915245e41b_4 e
example : tests check_0e915245e41b_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十一条（节选）　矿山开采作业现场必须按照国家标准设置安全标志。
转引依据与办理记录
-/
def check_0e915245e41b_11 : Rule :=
  ⟨"矿山开采作业现场必须", "国家标准", "设置安全标志", .direct⟩
theorem rule_0e915245e41b_11 (e : Evidence) :
    documented check_0e915245e41b_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e915245e41b_11.matter = .yes ∧
      e.identified check_0e915245e41b_11.basis = .yes ∧ e.fits check_0e915245e41b_11.matter check_0e915245e41b_11.basis = .yes ∧
      condition check_0e915245e41b_11.mode e = true ∧ e.performed check_0e915245e41b_11.basis check_0e915245e41b_11.action = .yes :=
  documented_iff check_0e915245e41b_11 e
example : tests check_0e915245e41b_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第十条（节选）　负责组织宣誓仪式的机关，可以根据法律和本办法的规定，对宣誓的具体事项作出规定。
转引依据与办理记录
-/
def check_8d5af8915134_10 : Rule :=
  ⟨"负责组织宣誓仪式的机关，可以", "法律和本办法的规定", "对宣誓的具体事项作出规定", .direct⟩
theorem rule_8d5af8915134_10 (e : Evidence) :
    documented check_8d5af8915134_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d5af8915134_10.matter = .yes ∧
      e.identified check_8d5af8915134_10.basis = .yes ∧ e.fits check_8d5af8915134_10.matter check_8d5af8915134_10.basis = .yes ∧
      condition check_8d5af8915134_10.mode e = true ∧ e.performed check_8d5af8915134_10.basis check_8d5af8915134_10.action = .yes :=
  documented_iff check_8d5af8915134_10 e
example : tests check_8d5af8915134_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十三条（节选）　审计机关按照国家规定，对国家机关、事业单位、国有及国有资本占控股地位或者主导地位的企业和金融机构的主要负责人，以及管理使用财政资金的其他机关和社会团体主要负责人等履行经济责任的情况，进行审计监督。
转引依据与办理记录
-/
def check_4fb2fbdb2a09_23 : Rule :=
  ⟨"审计机关", "国家规定", "对国家机关、事业单位、国有及国有资本占控股地位或者主导地位的企业和金融机构的主要负责人，以及管理使用财政资金的其他机关和社会团体主要负责人等履行经济责任的情况，进行审计监督", .direct⟩
theorem rule_4fb2fbdb2a09_23 (e : Evidence) :
    documented check_4fb2fbdb2a09_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_4fb2fbdb2a09_23.matter = .yes ∧
      e.identified check_4fb2fbdb2a09_23.basis = .yes ∧ e.fits check_4fb2fbdb2a09_23.matter check_4fb2fbdb2a09_23.basis = .yes ∧
      condition check_4fb2fbdb2a09_23.mode e = true ∧ e.performed check_4fb2fbdb2a09_23.basis check_4fb2fbdb2a09_23.action = .yes :=
  documented_iff check_4fb2fbdb2a09_23 e
example : tests check_4fb2fbdb2a09_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十三条（节选）　审计机关依法责令被审计单位缴纳应当上缴的款项，被审计单位拒不执行的，审计机关应当通报有关主管机关、单位，有关主管机关、单位应当依照法律、行政法规的规定，予以扣缴或者采取其他处理措施，并将结果书面告知审计机关。
转引依据与办理记录
-/
def check_4fb2fbdb2a09_43 : Rule :=
  ⟨"审计机关依法责令被审计单位缴纳应当上缴的款项，被审计单位拒不执行的，审计机关应当通报有关主管机关、单位，有关主管机关、单位应当", "法律、行政法规的规定", "予以扣缴或者采取其他处理措施，并将结果书面告知审计机关", .direct⟩
theorem rule_4fb2fbdb2a09_43 (e : Evidence) :
    documented check_4fb2fbdb2a09_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_4fb2fbdb2a09_43.matter = .yes ∧
      e.identified check_4fb2fbdb2a09_43.basis = .yes ∧ e.fits check_4fb2fbdb2a09_43.matter check_4fb2fbdb2a09_43.basis = .yes ∧
      condition check_4fb2fbdb2a09_43.mode e = true ∧ e.performed check_4fb2fbdb2a09_43.basis check_4fb2fbdb2a09_43.action = .yes :=
  documented_iff check_4fb2fbdb2a09_43 e
example : tests check_4fb2fbdb2a09_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第三十条（节选）　家庭服务消费者应当按照家庭服务合同的约定提供工作条件和支付服务费用。
转引依据与办理记录
-/
def check_0a83b2fe9373_30 : Rule :=
  ⟨"家庭服务消费者应当", "家庭服务合同的约定", "提供工作条件和支付服务费用", .direct⟩
theorem rule_0a83b2fe9373_30 (e : Evidence) :
    documented check_0a83b2fe9373_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_0a83b2fe9373_30.matter = .yes ∧
      e.identified check_0a83b2fe9373_30.basis = .yes ∧ e.fits check_0a83b2fe9373_30.matter check_0a83b2fe9373_30.basis = .yes ∧
      condition check_0a83b2fe9373_30.mode e = true ∧ e.performed check_0a83b2fe9373_30.basis check_0a83b2fe9373_30.action = .yes :=
  documented_iff check_0a83b2fe9373_30 e
example : tests check_0a83b2fe9373_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第二十八条（节选）　因教学、科研等特殊需要在岩画画面上进行拓印等活动的，应当经岩画所在地的县级人民政府文物主管部门批准，并在岩画保护工作人员的监督下，严格按照有关规定进行。
转引依据与办理记录
-/
def check_67b64eb1b442_28 : Rule :=
  ⟨"因教学、科研等特殊需要在岩画画面上进行拓印等活动的，应当经岩画所在地的县级人民政府文物主管部门批准，并在岩画保护工作人员的监督下，严格", "有关规定", "进行", .direct⟩
theorem rule_67b64eb1b442_28 (e : Evidence) :
    documented check_67b64eb1b442_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_67b64eb1b442_28.matter = .yes ∧
      e.identified check_67b64eb1b442_28.basis = .yes ∧ e.fits check_67b64eb1b442_28.matter check_67b64eb1b442_28.basis = .yes ∧
      condition check_67b64eb1b442_28.mode e = true ∧ e.performed check_67b64eb1b442_28.basis check_67b64eb1b442_28.action = .yes :=
  documented_iff check_67b64eb1b442_28 e
example : tests check_67b64eb1b442_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十五条（节选）　前款所列项目的具体范围和规模标准，按照国家相关规定执行。
转引依据与办理记录
-/
def check_270a545e5fe5_15 : Rule :=
  ⟨"前款所列项目的具体范围和规模标准，", "国家相关规定", "执行", .direct⟩
theorem rule_270a545e5fe5_15 (e : Evidence) :
    documented check_270a545e5fe5_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_270a545e5fe5_15.matter = .yes ∧
      e.identified check_270a545e5fe5_15.basis = .yes ∧ e.fits check_270a545e5fe5_15.matter check_270a545e5fe5_15.basis = .yes ∧
      condition check_270a545e5fe5_15.mode e = true ∧ e.performed check_270a545e5fe5_15.basis check_270a545e5fe5_15.action = .yes :=
  documented_iff check_270a545e5fe5_15 e
example : tests check_270a545e5fe5_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十条（节选）　建筑材料、建筑构配件和设备的生产企业，必须按照产品标准进行生产，并对其产品质量负责。
转引依据与办理记录
-/
def check_270a545e5fe5_50 : Rule :=
  ⟨"建筑材料、建筑构配件和设备的生产企业，必须", "产品标准", "进行生产，并对其产品质量负责", .direct⟩
theorem rule_270a545e5fe5_50 (e : Evidence) :
    documented check_270a545e5fe5_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_270a545e5fe5_50.matter = .yes ∧
      e.identified check_270a545e5fe5_50.basis = .yes ∧ e.fits check_270a545e5fe5_50.matter check_270a545e5fe5_50.basis = .yes ∧
      condition check_270a545e5fe5_50.mode e = true ∧ e.performed check_270a545e5fe5_50.basis check_270a545e5fe5_50.action = .yes :=
  documented_iff check_270a545e5fe5_50 e
example : tests check_270a545e5fe5_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十八条（节选）　海关特殊监管区域、贺兰山东麓葡萄酒产业园区，参照本条例执行。
参照依据与可比性记录
-/
def check_85dc92405fb4_38 : Rule :=
  ⟨"海关特殊监管区域、贺兰山东麓葡萄酒产业园区，", "本条例", "执行", .reference⟩
theorem rule_85dc92405fb4_38 (e : Evidence) :
    documented check_85dc92405fb4_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_85dc92405fb4_38.matter = .yes ∧
      e.identified check_85dc92405fb4_38.basis = .yes ∧ e.fits check_85dc92405fb4_38.matter check_85dc92405fb4_38.basis = .yes ∧
      condition check_85dc92405fb4_38.mode e = true ∧ e.performed check_85dc92405fb4_38.basis check_85dc92405fb4_38.action = .yes :=
  documented_iff check_85dc92405fb4_38 e
example : tests check_85dc92405fb4_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第四条（节选）　引黄古灌区遗产中依法被认定为文物的，应当依照文物保护相关法律、法规的规定进行保护。
转引依据与办理记录
-/
def check_12ea20c4d814_4 : Rule :=
  ⟨"引黄古灌区遗产中依法被认定为文物的，应当", "文物保护相关法律、法规的规定", "进行保护", .direct⟩
theorem rule_12ea20c4d814_4 (e : Evidence) :
    documented check_12ea20c4d814_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_12ea20c4d814_4.matter = .yes ∧
      e.identified check_12ea20c4d814_4.basis = .yes ∧ e.fits check_12ea20c4d814_4.matter check_12ea20c4d814_4.basis = .yes ∧
      condition check_12ea20c4d814_4.mode e = true ∧ e.performed check_12ea20c4d814_4.basis check_12ea20c4d814_4.action = .yes :=
  documented_iff check_12ea20c4d814_4 e
example : tests check_12ea20c4d814_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十八条（节选）　慈善组织接受境外慈善捐赠、与境外组织或者个人合作开展慈善活动的，应当按照国家有关规定履行批准、备案程序。
转引依据与办理记录
-/
def check_7d1cdf90eea6_28 : Rule :=
  ⟨"慈善组织接受境外慈善捐赠、与境外组织或者个人合作开展慈善活动的，应当", "国家有关规定", "履行批准、备案程序", .direct⟩
theorem rule_7d1cdf90eea6_28 (e : Evidence) :
    documented check_7d1cdf90eea6_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d1cdf90eea6_28.matter = .yes ∧
      e.identified check_7d1cdf90eea6_28.basis = .yes ∧ e.fits check_7d1cdf90eea6_28.matter check_7d1cdf90eea6_28.basis = .yes ∧
      condition check_7d1cdf90eea6_28.mode e = true ∧ e.performed check_7d1cdf90eea6_28.basis check_7d1cdf90eea6_28.action = .yes :=
  documented_iff check_7d1cdf90eea6_28 e
example : tests check_7d1cdf90eea6_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十七条（节选）　县级以上人民政府依法决定由一个行政机关行使相对集中行政许可权的，慈善组织的设立登记、认定以及注销登记等事项可以由行使相对集中行政许可权的行政机关参照本条例办理。
参照依据与可比性记录
-/
def check_7d1cdf90eea6_57 : Rule :=
  ⟨"县级以上人民政府依法决定由一个行政机关行使相对集中行政许可权的，慈善组织的设立登记、认定以及注销登记等事项可以由行使相对集中行政许可权的行政机关", "本条例", "办理", .reference⟩
theorem rule_7d1cdf90eea6_57 (e : Evidence) :
    documented check_7d1cdf90eea6_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d1cdf90eea6_57.matter = .yes ∧
      e.identified check_7d1cdf90eea6_57.basis = .yes ∧ e.fits check_7d1cdf90eea6_57.matter check_7d1cdf90eea6_57.basis = .yes ∧
      condition check_7d1cdf90eea6_57.mode e = true ∧ e.performed check_7d1cdf90eea6_57.basis check_7d1cdf90eea6_57.action = .yes :=
  documented_iff check_7d1cdf90eea6_57 e
example : tests check_7d1cdf90eea6_57 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十二条（节选）　技术合同的条款依照《中华人民共和国合同法》的规定，由当事人约定。
转引依据与办理记录
-/
def check_3a00ab540ea8_12 : Rule :=
  ⟨"技术合同的条款", "《中华人民共和国合同法》的规定", "由当事人约定", .direct⟩
theorem rule_3a00ab540ea8_12 (e : Evidence) :
    documented check_3a00ab540ea8_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_3a00ab540ea8_12.matter = .yes ∧
      e.identified check_3a00ab540ea8_12.basis = .yes ∧ e.fits check_3a00ab540ea8_12.matter check_3a00ab540ea8_12.basis = .yes ∧
      condition check_3a00ab540ea8_12.mode e = true ∧ e.performed check_3a00ab540ea8_12.basis check_3a00ab540ea8_12.action = .yes :=
  documented_iff check_3a00ab540ea8_12 e
example : tests check_3a00ab540ea8_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第三十条（节选）　自治区人民政府可以依照本条例制定实施办法。
转引依据与办理记录
-/
def check_3a00ab540ea8_30 : Rule :=
  ⟨"自治区人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_3a00ab540ea8_30 (e : Evidence) :
    documented check_3a00ab540ea8_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_3a00ab540ea8_30.matter = .yes ∧
      e.identified check_3a00ab540ea8_30.basis = .yes ∧ e.fits check_3a00ab540ea8_30.matter check_3a00ab540ea8_30.basis = .yes ∧
      condition check_3a00ab540ea8_30.mode e = true ∧ e.performed check_3a00ab540ea8_30.basis check_3a00ab540ea8_30.action = .yes :=
  documented_iff check_3a00ab540ea8_30 e
example : tests check_3a00ab540ea8_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十五条（节选）　隧道、涵洞、地下通道、地下商场、地下停车场和处于地势低洼地带的建筑设施的建设单位，应当按照防汛标准，建设排水设施，配备排涝设备。
转引依据与办理记录
-/
def check_d4cfe08f06ad_15 : Rule :=
  ⟨"隧道、涵洞、地下通道、地下商场、地下停车场和处于地势低洼地带的建筑设施的建设单位，应当", "防汛标准", "建设排水设施，配备排涝设备", .direct⟩
theorem rule_d4cfe08f06ad_15 (e : Evidence) :
    documented check_d4cfe08f06ad_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4cfe08f06ad_15.matter = .yes ∧
      e.identified check_d4cfe08f06ad_15.basis = .yes ∧ e.fits check_d4cfe08f06ad_15.matter check_d4cfe08f06ad_15.basis = .yes ∧
      condition check_d4cfe08f06ad_15.mode e = true ∧ e.performed check_d4cfe08f06ad_15.basis check_d4cfe08f06ad_15.action = .yes :=
  documented_iff check_d4cfe08f06ad_15 e
example : tests check_d4cfe08f06ad_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第七条（节选）　散装水泥、预拌混凝土、预拌砂浆的新技术、新产品、新工艺的研究开发以及生产项目建设、技术改造，可以按照国家和自治区规定享受相关补贴。
转引依据与办理记录
-/
def check_d29709da019b_7 : Rule :=
  ⟨"散装水泥、预拌混凝土、预拌砂浆的新技术、新产品、新工艺的研究开发以及生产项目建设、技术改造，可以", "国家和自治区规定", "享受相关补贴", .direct⟩
theorem rule_d29709da019b_7 (e : Evidence) :
    documented check_d29709da019b_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_d29709da019b_7.matter = .yes ∧
      e.identified check_d29709da019b_7.basis = .yes ∧ e.fits check_d29709da019b_7.matter check_d29709da019b_7.basis = .yes ∧
      condition check_d29709da019b_7.mode e = true ∧ e.performed check_d29709da019b_7.basis check_d29709da019b_7.action = .yes :=
  documented_iff check_d29709da019b_7 e
example : tests check_d29709da019b_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十三条（节选）　自治区人民政府数据主管部门应当会同有关部门，按照国家规定落实并完善数据交易管理制度，建立资产评估、登记结算、交易撮合等数据市场运营体系，规范数据交易行为，培育数据市场。
转引依据与办理记录
-/
def check_a517d136b85e_33 : Rule :=
  ⟨"自治区人民政府数据主管部门应当会同有关部门，", "国家规定", "落实并完善数据交易管理制度，建立资产评估、登记结算、交易撮合等数据市场运营体系，规范数据交易行为，培育数据市场", .direct⟩
theorem rule_a517d136b85e_33 (e : Evidence) :
    documented check_a517d136b85e_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_a517d136b85e_33.matter = .yes ∧
      e.identified check_a517d136b85e_33.basis = .yes ∧ e.fits check_a517d136b85e_33.matter check_a517d136b85e_33.basis = .yes ∧
      condition check_a517d136b85e_33.mode e = true ∧ e.performed check_a517d136b85e_33.basis check_a517d136b85e_33.action = .yes :=
  documented_iff check_a517d136b85e_33 e
example : tests check_a517d136b85e_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十五条（节选）　选举部分无效的，应当按照选举程序进行部分纠正。
转引依据与办理记录
-/
def check_03e8974e4416_35 : Rule :=
  ⟨"选举部分无效的，应当", "选举程序", "进行部分纠正", .direct⟩
theorem rule_03e8974e4416_35 (e : Evidence) :
    documented check_03e8974e4416_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_03e8974e4416_35.matter = .yes ∧
      e.identified check_03e8974e4416_35.basis = .yes ∧ e.fits check_03e8974e4416_35.matter check_03e8974e4416_35.basis = .yes ∧
      condition check_03e8974e4416_35.mode e = true ∧ e.performed check_03e8974e4416_35.basis check_03e8974e4416_35.action = .yes :=
  documented_iff check_03e8974e4416_35 e
example : tests check_03e8974e4416_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第六条（节选）　对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_ebb54f093d10_6 : Rule :=
  ⟨"对在档案收集、整理、保护、利用等方面做出突出贡献的单位和个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_ebb54f093d10_6 (e : Evidence) :
    documented check_ebb54f093d10_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_ebb54f093d10_6.matter = .yes ∧
      e.identified check_ebb54f093d10_6.basis = .yes ∧ e.fits check_ebb54f093d10_6.matter check_ebb54f093d10_6.basis = .yes ∧
      condition check_ebb54f093d10_6.mode e = true ∧ e.performed check_ebb54f093d10_6.basis check_ebb54f093d10_6.action = .yes :=
  documented_iff check_ebb54f093d10_6 e
example : tests check_ebb54f093d10_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十条（节选）　档案馆的设置、变更和管理依照国家有关规定实施。
转引依据与办理记录
-/
def check_ebb54f093d10_10 : Rule :=
  ⟨"档案馆的设置、变更和管理", "国家有关规定", "实施", .direct⟩
theorem rule_ebb54f093d10_10 (e : Evidence) :
    documented check_ebb54f093d10_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_ebb54f093d10_10.matter = .yes ∧
      e.identified check_ebb54f093d10_10.basis = .yes ∧ e.fits check_ebb54f093d10_10.matter check_ebb54f093d10_10.basis = .yes ∧
      condition check_ebb54f093d10_10.mode e = true ∧ e.performed check_ebb54f093d10_10.basis check_ebb54f093d10_10.action = .yes :=
  documented_iff check_ebb54f093d10_10 e
example : tests check_ebb54f093d10_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十三条（节选）　赠送、交换、转让国家所有的档案的复制件的，按照国家有关规定办理。
转引依据与办理记录
-/
def check_ebb54f093d10_23 : Rule :=
  ⟨"赠送、交换、转让国家所有的档案的复制件的，", "国家有关规定", "办理", .direct⟩
theorem rule_ebb54f093d10_23 (e : Evidence) :
    documented check_ebb54f093d10_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_ebb54f093d10_23.matter = .yes ∧
      e.identified check_ebb54f093d10_23.basis = .yes ∧ e.fits check_ebb54f093d10_23.matter check_ebb54f093d10_23.basis = .yes ∧
      condition check_ebb54f093d10_23.mode e = true ∧ e.performed check_ebb54f093d10_23.basis check_ebb54f093d10_23.action = .yes :=
  documented_iff check_ebb54f093d10_23 e
example : tests check_ebb54f093d10_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十三条（节选）　对在民族团结进步事业中做出突出贡献的集体和个人，按照国家有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_486237c3273b_53 : Rule :=
  ⟨"对在民族团结进步事业中做出突出贡献的集体和个人，", "国家有关规定", "给予表彰、奖励", .direct⟩
theorem rule_486237c3273b_53 (e : Evidence) :
    documented check_486237c3273b_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_486237c3273b_53.matter = .yes ∧
      e.identified check_486237c3273b_53.basis = .yes ∧ e.fits check_486237c3273b_53.matter check_486237c3273b_53.basis = .yes ∧
      condition check_486237c3273b_53.mode e = true ∧ e.performed check_486237c3273b_53.basis check_486237c3273b_53.action = .yes :=
  documented_iff check_486237c3273b_53 e
example : tests check_486237c3273b_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十一条（节选）　自治区人民政府人力资源和社会保障部门应当会同有关部门完善职称评审制度，畅通民营经济组织职称评审渠道，支持符合条件的民营经济组织按照有关规定开展职称自主评审。
转引依据与办理记录
-/
def check_dd13725a4479_21 : Rule :=
  ⟨"自治区人民政府人力资源和社会保障部门应当会同有关部门完善职称评审制度，畅通民营经济组织职称评审渠道，支持符合条件的民营经济组织", "有关规定", "开展职称自主评审", .direct⟩
theorem rule_dd13725a4479_21 (e : Evidence) :
    documented check_dd13725a4479_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_dd13725a4479_21.matter = .yes ∧
      e.identified check_dd13725a4479_21.basis = .yes ∧ e.fits check_dd13725a4479_21.matter check_dd13725a4479_21.basis = .yes ∧
      condition check_dd13725a4479_21.mode e = true ∧ e.performed check_dd13725a4479_21.basis check_dd13725a4479_21.action = .yes :=
  documented_iff check_dd13725a4479_21 e
example : tests check_dd13725a4479_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十七条（节选）　淤地坝、调蓄水池的管理参照本条例执行。
参照依据与可比性记录
-/
def check_1c7120a31bcb_47 : Rule :=
  ⟨"淤地坝、调蓄水池的管理", "本条例", "执行", .reference⟩
theorem rule_1c7120a31bcb_47 (e : Evidence) :
    documented check_1c7120a31bcb_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_1c7120a31bcb_47.matter = .yes ∧
      e.identified check_1c7120a31bcb_47.basis = .yes ∧ e.fits check_1c7120a31bcb_47.matter check_1c7120a31bcb_47.basis = .yes ∧
      condition check_1c7120a31bcb_47.mode e = true ∧ e.performed check_1c7120a31bcb_47.basis check_1c7120a31bcb_47.action = .yes :=
  documented_iff check_1c7120a31bcb_47 e
example : tests check_1c7120a31bcb_47 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十四条（节选）　向污水集中处理设施排放工业废水的，应当按照国家有关规定对工业废水进行预处理，达到污水集中处理设施处理工艺要求和接纳标准后方可排放。
转引依据与办理记录
-/
def check_5481e0afd7a1_14 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "国家有关规定", "对工业废水进行预处理，达到污水集中处理设施处理工艺要求和接纳标准后方可排放", .direct⟩
theorem rule_5481e0afd7a1_14 (e : Evidence) :
    documented check_5481e0afd7a1_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_5481e0afd7a1_14.matter = .yes ∧
      e.identified check_5481e0afd7a1_14.basis = .yes ∧ e.fits check_5481e0afd7a1_14.matter check_5481e0afd7a1_14.basis = .yes ∧
      condition check_5481e0afd7a1_14.mode e = true ∧ e.performed check_5481e0afd7a1_14.basis check_5481e0afd7a1_14.action = .yes :=
  documented_iff check_5481e0afd7a1_14 e
example : tests check_5481e0afd7a1_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十五条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当依照法律法规和国务院生态环境主管部门的规定设置、使用排污口。
转引依据与办理记录
-/
def check_5481e0afd7a1_45 : Rule :=
  ⟨"向水体排放污染物的企业事业单位和其他生产经营者，应当", "法律法规和国务院生态环境主管部门的规定", "设置、使用排污口", .direct⟩
theorem rule_5481e0afd7a1_45 (e : Evidence) :
    documented check_5481e0afd7a1_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_5481e0afd7a1_45.matter = .yes ∧
      e.identified check_5481e0afd7a1_45.basis = .yes ∧ e.fits check_5481e0afd7a1_45.matter check_5481e0afd7a1_45.basis = .yes ∧
      condition check_5481e0afd7a1_45.mode e = true ∧ e.performed check_5481e0afd7a1_45.basis check_5481e0afd7a1_45.action = .yes :=
  documented_iff check_5481e0afd7a1_45 e
example : tests check_5481e0afd7a1_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第九条（节选）　对节约、保护和管理水资源有突出贡献的单位和个人，按照国家规定给予表彰和奖励。
转引依据与办理记录
-/
def check_6c459d7cdb52_9 : Rule :=
  ⟨"对节约、保护和管理水资源有突出贡献的单位和个人，", "国家规定", "给予表彰和奖励", .direct⟩
theorem rule_6c459d7cdb52_9 (e : Evidence) :
    documented check_6c459d7cdb52_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_6c459d7cdb52_9.matter = .yes ∧
      e.identified check_6c459d7cdb52_9.basis = .yes ∧ e.fits check_6c459d7cdb52_9.matter check_6c459d7cdb52_9.basis = .yes ∧
      condition check_6c459d7cdb52_9.mode e = true ∧ e.performed check_6c459d7cdb52_9.basis check_6c459d7cdb52_9.action = .yes :=
  documented_iff check_6c459d7cdb52_9 e
example : tests check_6c459d7cdb52_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第六条（节选）　对减少污染物排放有显著成绩的单位和个人，按照国家规定给予表彰和奖励。
转引依据与办理记录
-/
def check_bed5e5192b3f_6 : Rule :=
  ⟨"对减少污染物排放有显著成绩的单位和个人，", "国家规定", "给予表彰和奖励", .direct⟩
theorem rule_bed5e5192b3f_6 (e : Evidence) :
    documented check_bed5e5192b3f_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_bed5e5192b3f_6.matter = .yes ∧
      e.identified check_bed5e5192b3f_6.basis = .yes ∧ e.fits check_bed5e5192b3f_6.matter check_bed5e5192b3f_6.basis = .yes ∧
      condition check_bed5e5192b3f_6.mode e = true ∧ e.performed check_bed5e5192b3f_6.basis check_bed5e5192b3f_6.action = .yes :=
  documented_iff check_bed5e5192b3f_6 e
example : tests check_bed5e5192b3f_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五条（节选）　对物业管理区域内的各类配套建筑与设施设备，建设单位应当严格按照国家和自治区有关住宅小区规划、设计规范和工程标准进行建设。
转引依据与办理记录
-/
def check_165598f092ac_5 : Rule :=
  ⟨"对物业管理区域内的各类配套建筑与设施设备，建设单位应当严格", "国家和自治区有关住宅小区规划、设计规范和工程标准", "进行建设", .direct⟩
theorem rule_165598f092ac_5 (e : Evidence) :
    documented check_165598f092ac_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_165598f092ac_5.matter = .yes ∧
      e.identified check_165598f092ac_5.basis = .yes ∧ e.fits check_165598f092ac_5.matter check_165598f092ac_5.basis = .yes ∧
      condition check_165598f092ac_5.mode e = true ∧ e.performed check_165598f092ac_5.basis check_165598f092ac_5.action = .yes :=
  documented_iff check_165598f092ac_5 e
example : tests check_165598f092ac_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十二条（节选）　业主应当按照国家和自治区有关规定交纳专项维修资金，用于建筑物保修期满后住宅和物业共用部位、共用设施设备的维修、更新和改造。
转引依据与办理记录
-/
def check_165598f092ac_32 : Rule :=
  ⟨"业主应当", "国家和自治区有关规定", "交纳专项维修资金，用于建筑物保修期满后住宅和物业共用部位、共用设施设备的维修、更新和改造", .direct⟩
theorem rule_165598f092ac_32 (e : Evidence) :
    documented check_165598f092ac_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_165598f092ac_32.matter = .yes ∧
      e.identified check_165598f092ac_32.basis = .yes ∧ e.fits check_165598f092ac_32.matter check_165598f092ac_32.basis = .yes ∧
      condition check_165598f092ac_32.mode e = true ∧ e.performed check_165598f092ac_32.basis check_165598f092ac_32.action = .yes :=
  documented_iff check_165598f092ac_32 e
example : tests check_165598f092ac_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第八条（节选）　对在生态环境保护工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_9caedf8acae3_8 : Rule :=
  ⟨"对在生态环境保护工作中做出突出贡献的单位和个人，", "国家有关规定", "给予表彰和奖励", .direct⟩
theorem rule_9caedf8acae3_8 (e : Evidence) :
    documented check_9caedf8acae3_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_9caedf8acae3_8.matter = .yes ∧
      e.identified check_9caedf8acae3_8.basis = .yes ∧ e.fits check_9caedf8acae3_8.matter check_9caedf8acae3_8.basis = .yes ∧
      condition check_9caedf8acae3_8.mode e = true ∧ e.performed check_9caedf8acae3_8.basis check_9caedf8acae3_8.action = .yes :=
  documented_iff check_9caedf8acae3_8 e
example : tests check_9caedf8acae3_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第九条（节选）　自治区实行生态环境保护督察制度，按照国家和自治区有关规定对生态环境保护落实情况进行督察。
转引依据与办理记录
-/
def check_9caedf8acae3_9 : Rule :=
  ⟨"自治区实行生态环境保护督察制度，", "国家和自治区有关规定", "对生态环境保护落实情况进行督察", .direct⟩
theorem rule_9caedf8acae3_9 (e : Evidence) :
    documented check_9caedf8acae3_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_9caedf8acae3_9.matter = .yes ∧
      e.identified check_9caedf8acae3_9.basis = .yes ∧ e.fits check_9caedf8acae3_9.matter check_9caedf8acae3_9.basis = .yes ∧
      condition check_9caedf8acae3_9.mode e = true ∧ e.performed check_9caedf8acae3_9.basis check_9caedf8acae3_9.action = .yes :=
  documented_iff check_9caedf8acae3_9 e
example : tests check_9caedf8acae3_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十条（节选）　具体按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_9caedf8acae3_10 : Rule :=
  ⟨"具体", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_9caedf8acae3_10 (e : Evidence) :
    documented check_9caedf8acae3_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_9caedf8acae3_10.matter = .yes ∧
      e.identified check_9caedf8acae3_10.basis = .yes ∧ e.fits check_9caedf8acae3_10.matter check_9caedf8acae3_10.basis = .yes ∧
      condition check_9caedf8acae3_10.mode e = true ∧ e.performed check_9caedf8acae3_10.basis check_9caedf8acae3_10.action = .yes :=
  documented_iff check_9caedf8acae3_10 e
example : tests check_9caedf8acae3_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十三条（节选）　国家规定应当投保环境污染责任保险的，按照国家规定执行。
转引依据与办理记录
-/
def check_9caedf8acae3_23 : Rule :=
  ⟨"国家规定应当投保环境污染责任保险的，", "国家规定", "执行", .direct⟩
theorem rule_9caedf8acae3_23 (e : Evidence) :
    documented check_9caedf8acae3_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_9caedf8acae3_23.matter = .yes ∧
      e.identified check_9caedf8acae3_23.basis = .yes ∧ e.fits check_9caedf8acae3_23.matter check_9caedf8acae3_23.basis = .yes ∧
      condition check_9caedf8acae3_23.mode e = true ∧ e.performed check_9caedf8acae3_23.basis check_9caedf8acae3_23.action = .yes :=
  documented_iff check_9caedf8acae3_23 e
example : tests check_9caedf8acae3_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十条（节选）　设区的市级以上人民政府生态环境主管部门会同有关部门，根据国家生态环境保护规划的要求，编制本行政区域的生态环境保护规划，报本级人民政府批准并公布实施。
转引依据与办理记录
-/
def check_9caedf8acae3_30 : Rule :=
  ⟨"设区的市级以上人民政府生态环境主管部门会同有关部门，", "国家生态环境保护规划的要求", "编制本行政区域的生态环境保护规划，报本级人民政府批准并公布实施", .direct⟩
theorem rule_9caedf8acae3_30 (e : Evidence) :
    documented check_9caedf8acae3_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_9caedf8acae3_30.matter = .yes ∧
      e.identified check_9caedf8acae3_30.basis = .yes ∧ e.fits check_9caedf8acae3_30.matter check_9caedf8acae3_30.basis = .yes ∧
      condition check_9caedf8acae3_30.mode e = true ∧ e.performed check_9caedf8acae3_30.basis check_9caedf8acae3_30.action = .yes :=
  documented_iff check_9caedf8acae3_30 e
example : tests check_9caedf8acae3_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十五条（节选）　公告前，已有植物、建筑物、构筑物以及其他设施需要修剪、砍伐、拆除或者填埋的，电力建设单位应当按照有关规定给予合理补偿，并办理相关手续。
转引依据与办理记录
-/
def check_cde6c0e0527e_15 : Rule :=
  ⟨"公告前，已有植物、建筑物、构筑物以及其他设施需要修剪、砍伐、拆除或者填埋的，电力建设单位应当", "有关规定", "给予合理补偿，并办理相关手续", .direct⟩
theorem rule_cde6c0e0527e_15 (e : Evidence) :
    documented check_cde6c0e0527e_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_cde6c0e0527e_15.matter = .yes ∧
      e.identified check_cde6c0e0527e_15.basis = .yes ∧ e.fits check_cde6c0e0527e_15.matter check_cde6c0e0527e_15.basis = .yes ∧
      condition check_cde6c0e0527e_15.mode e = true ∧ e.performed check_cde6c0e0527e_15.basis check_cde6c0e0527e_15.action = .yes :=
  documented_iff check_cde6c0e0527e_15 e
example : tests check_cde6c0e0527e_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第三十一条（节选）　电动摩托车、电动轻便摩托车的销售、停放、充电参照本规定执行。
参照依据与可比性记录
-/
def check_780393bb079a_31 : Rule :=
  ⟨"电动摩托车、电动轻便摩托车的销售、停放、充电", "本规定", "执行", .reference⟩
theorem rule_780393bb079a_31 (e : Evidence) :
    documented check_780393bb079a_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_780393bb079a_31.matter = .yes ∧
      e.identified check_780393bb079a_31.basis = .yes ∧ e.fits check_780393bb079a_31.matter check_780393bb079a_31.basis = .yes ∧
      condition check_780393bb079a_31.mode e = true ∧ e.performed check_780393bb079a_31.basis check_780393bb079a_31.action = .yes :=
  documented_iff check_780393bb079a_31 e
example : tests check_780393bb079a_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第九条（节选）　眼库应当按照国家有关眼角膜质量评估、获取、保存、数据报送、启动分配等操作规范完成眼角膜的接收工作。
转引依据与办理记录
-/
def check_e5bb3bfddc0f_9 : Rule :=
  ⟨"眼库应当", "国家有关眼角膜质量评估、获取、保存、数据报送、启动分配等操作规范", "完成眼角膜的接收工作", .direct⟩
theorem rule_e5bb3bfddc0f_9 (e : Evidence) :
    documented check_e5bb3bfddc0f_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_e5bb3bfddc0f_9.matter = .yes ∧
      e.identified check_e5bb3bfddc0f_9.basis = .yes ∧ e.fits check_e5bb3bfddc0f_9.matter check_e5bb3bfddc0f_9.basis = .yes ∧
      condition check_e5bb3bfddc0f_9.mode e = true ∧ e.performed check_e5bb3bfddc0f_9.basis check_e5bb3bfddc0f_9.action = .yes :=
  documented_iff check_e5bb3bfddc0f_9 e
example : tests check_e5bb3bfddc0f_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第九条（节选）　县级以上人民政府按照国家和自治区有关规定，对在知识产权保护工作中做出突出贡献的单位和个人，给予表彰和奖励。
转引依据与办理记录
-/
def check_34823ee79c50_9 : Rule :=
  ⟨"县级以上人民政府", "国家和自治区有关规定", "对在知识产权保护工作中做出突出贡献的单位和个人，给予表彰和奖励", .direct⟩
theorem rule_34823ee79c50_9 (e : Evidence) :
    documented check_34823ee79c50_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_34823ee79c50_9.matter = .yes ∧
      e.identified check_34823ee79c50_9.basis = .yes ∧ e.fits check_34823ee79c50_9.matter check_34823ee79c50_9.basis = .yes ∧
      condition check_34823ee79c50_9.mode e = true ∧ e.performed check_34823ee79c50_9.basis check_34823ee79c50_9.action = .yes :=
  documented_iff check_34823ee79c50_9 e
example : tests check_34823ee79c50_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第九条（节选）　矿产资源的勘查登记管理，按照国务院《矿产资源勘查区块登记管理办法》执行。
转引依据与办理记录
-/
def check_c3bf56cf6a9a_9 : Rule :=
  ⟨"矿产资源的勘查登记管理，", "国务院《矿产资源勘查区块登记管理办法》", "执行", .direct⟩
theorem rule_c3bf56cf6a9a_9 (e : Evidence) :
    documented check_c3bf56cf6a9a_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3bf56cf6a9a_9.matter = .yes ∧
      e.identified check_c3bf56cf6a9a_9.basis = .yes ∧ e.fits check_c3bf56cf6a9a_9.matter check_c3bf56cf6a9a_9.basis = .yes ∧
      condition check_c3bf56cf6a9a_9.mode e = true ∧ e.performed check_c3bf56cf6a9a_9.basis check_c3bf56cf6a9a_9.action = .yes :=
  documented_iff check_c3bf56cf6a9a_9 e
example : tests check_c3bf56cf6a9a_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十四条（节选）　探矿权人应当按照国家有关规定及时汇交原始地质资料、实物地质资料和成果地质资料。
转引依据与办理记录
-/
def check_c3bf56cf6a9a_14 : Rule :=
  ⟨"探矿权人应当", "国家有关规定", "及时汇交原始地质资料、实物地质资料和成果地质资料", .direct⟩
theorem rule_c3bf56cf6a9a_14 (e : Evidence) :
    documented check_c3bf56cf6a9a_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3bf56cf6a9a_14.matter = .yes ∧
      e.identified check_c3bf56cf6a9a_14.basis = .yes ∧ e.fits check_c3bf56cf6a9a_14.matter check_c3bf56cf6a9a_14.basis = .yes ∧
      condition check_c3bf56cf6a9a_14.mode e = true ∧ e.performed check_c3bf56cf6a9a_14.basis check_c3bf56cf6a9a_14.action = .yes :=
  documented_iff check_c3bf56cf6a9a_14 e
example : tests check_c3bf56cf6a9a_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十五条（节选）　矿产资源的开采登记管理，按照国务院《矿产资源开采登记管理办法》执行。
转引依据与办理记录
-/
def check_c3bf56cf6a9a_15 : Rule :=
  ⟨"矿产资源的开采登记管理，", "国务院《矿产资源开采登记管理办法》", "执行", .direct⟩
theorem rule_c3bf56cf6a9a_15 (e : Evidence) :
    documented check_c3bf56cf6a9a_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3bf56cf6a9a_15.matter = .yes ∧
      e.identified check_c3bf56cf6a9a_15.basis = .yes ∧ e.fits check_c3bf56cf6a9a_15.matter check_c3bf56cf6a9a_15.basis = .yes ∧
      condition check_c3bf56cf6a9a_15.mode e = true ∧ e.performed check_c3bf56cf6a9a_15.basis check_c3bf56cf6a9a_15.action = .yes :=
  documented_iff check_c3bf56cf6a9a_15 e
example : tests check_c3bf56cf6a9a_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十二条（节选）　探矿权人、采矿权人应当按照有关规定向勘查作业区、矿区所在地自然资源主管部门和原登记管理机关提交矿产资源勘查和开采情况年度报告，办理勘查许可证、采矿许可证变更、注销登记手续。
转引依据与办理记录
-/
def check_c3bf56cf6a9a_22 : Rule :=
  ⟨"探矿权人、采矿权人应当", "有关规定", "向勘查作业区、矿区所在地自然资源主管部门和原登记管理机关提交矿产资源勘查和开采情况年度报告，办理勘查许可证、采矿许可证变更、注销登记手续", .direct⟩
theorem rule_c3bf56cf6a9a_22 (e : Evidence) :
    documented check_c3bf56cf6a9a_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3bf56cf6a9a_22.matter = .yes ∧
      e.identified check_c3bf56cf6a9a_22.basis = .yes ∧ e.fits check_c3bf56cf6a9a_22.matter check_c3bf56cf6a9a_22.basis = .yes ∧
      condition check_c3bf56cf6a9a_22.mode e = true ∧ e.performed check_c3bf56cf6a9a_22.basis check_c3bf56cf6a9a_22.action = .yes :=
  documented_iff check_c3bf56cf6a9a_22 e
example : tests check_c3bf56cf6a9a_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第四条（节选）　县级以上人民政府审计机关根据审计管辖范围对社会保障资金进行审计监督。
转引依据与办理记录
-/
def check_4cfc2a16b61d_4 : Rule :=
  ⟨"县级以上人民政府审计机关", "审计管辖范围", "对社会保障资金进行审计监督", .direct⟩
theorem rule_4cfc2a16b61d_4 (e : Evidence) :
    documented check_4cfc2a16b61d_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_4cfc2a16b61d_4.matter = .yes ∧
      e.identified check_4cfc2a16b61d_4.basis = .yes ∧ e.fits check_4cfc2a16b61d_4.matter check_4cfc2a16b61d_4.basis = .yes ∧
      condition check_4cfc2a16b61d_4.mode e = true ∧ e.performed check_4cfc2a16b61d_4.basis check_4cfc2a16b61d_4.action = .yes :=
  documented_iff check_4cfc2a16b61d_4 e
example : tests check_4cfc2a16b61d_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十二条（节选）　因国家利益、公共利益或者其他法定事由需要改变政府承诺和合同约定的，应当依照法定权限和程序对相关市场主体的财产损失予以补偿。
转引依据与办理记录
-/
def check_54615066a49c_12 : Rule :=
  ⟨"因国家利益、公共利益或者其他法定事由需要改变政府承诺和合同约定的，应当", "法定权限和程序", "对相关市场主体的财产损失予以补偿", .direct⟩
theorem rule_54615066a49c_12 (e : Evidence) :
    documented check_54615066a49c_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_54615066a49c_12.matter = .yes ∧
      e.identified check_54615066a49c_12.basis = .yes ∧ e.fits check_54615066a49c_12.matter check_54615066a49c_12.basis = .yes ∧
      condition check_54615066a49c_12.mode e = true ∧ e.performed check_54615066a49c_12.basis check_54615066a49c_12.action = .yes :=
  documented_iff check_54615066a49c_12 e
example : tests check_54615066a49c_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十九条（节选）　出版社会科学普及读物，依照国家有关规定享受税收优惠。
转引依据与办理记录
-/
def check_5f8f937f020a_19 : Rule :=
  ⟨"出版社会科学普及读物，", "国家有关规定", "享受税收优惠", .direct⟩
theorem rule_5f8f937f020a_19 (e : Evidence) :
    documented check_5f8f937f020a_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_5f8f937f020a_19.matter = .yes ∧
      e.identified check_5f8f937f020a_19.basis = .yes ∧ e.fits check_5f8f937f020a_19.matter check_5f8f937f020a_19.basis = .yes ∧
      condition check_5f8f937f020a_19.mode e = true ∧ e.performed check_5f8f937f020a_19.basis check_5f8f937f020a_19.action = .yes :=
  documented_iff check_5f8f937f020a_19 e
example : tests check_5f8f937f020a_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第七条（节选）　对在科普工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_01dabb1abfae_7 : Rule :=
  ⟨"对在科普工作中做出突出贡献的组织和个人，", "国家有关规定", "给予表彰、奖励", .direct⟩
theorem rule_01dabb1abfae_7 (e : Evidence) :
    documented check_01dabb1abfae_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_01dabb1abfae_7.matter = .yes ∧
      e.identified check_01dabb1abfae_7.basis = .yes ∧ e.fits check_01dabb1abfae_7.matter check_01dabb1abfae_7.basis = .yes ∧
      condition check_01dabb1abfae_7.mode e = true ∧ e.performed check_01dabb1abfae_7.basis check_01dabb1abfae_7.action = .yes :=
  documented_iff check_01dabb1abfae_7 e
example : tests check_01dabb1abfae_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十五条（节选）　自治区对促成技术交易的科学技术中介服务机构，按照交易额的一定比例给予奖补。
转引依据与办理记录
-/
def check_898d4aa30c8c_25 : Rule :=
  ⟨"自治区对促成技术交易的科学技术中介服务机构，", "交易额的一定比例", "给予奖补", .direct⟩
theorem rule_898d4aa30c8c_25 (e : Evidence) :
    documented check_898d4aa30c8c_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_898d4aa30c8c_25.matter = .yes ∧
      e.identified check_898d4aa30c8c_25.basis = .yes ∧ e.fits check_898d4aa30c8c_25.matter check_898d4aa30c8c_25.basis = .yes ∧
      condition check_898d4aa30c8c_25.mode e = true ∧ e.performed check_898d4aa30c8c_25.basis check_898d4aa30c8c_25.action = .yes :=
  documented_iff check_898d4aa30c8c_25 e
example : tests check_898d4aa30c8c_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十五条（节选）　利用财政性资金或者国有资本购置大型科学仪器、设施的单位，应当按照有关规定履行共享使用义务，建立大型仪器、设施开放、运行、维护、使用的管理制度，并接受有关部门的考核评估和社会监督。
转引依据与办理记录
-/
def check_898d4aa30c8c_55 : Rule :=
  ⟨"利用财政性资金或者国有资本购置大型科学仪器、设施的单位，应当", "有关规定", "履行共享使用义务，建立大型仪器、设施开放、运行、维护、使用的管理制度，并接受有关部门的考核评估和社会监督", .direct⟩
theorem rule_898d4aa30c8c_55 (e : Evidence) :
    documented check_898d4aa30c8c_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_898d4aa30c8c_55.matter = .yes ∧
      e.identified check_898d4aa30c8c_55.basis = .yes ∧ e.fits check_898d4aa30c8c_55.matter check_898d4aa30c8c_55.basis = .yes ∧
      condition check_898d4aa30c8c_55.mode e = true ∧ e.performed check_898d4aa30c8c_55.basis check_898d4aa30c8c_55.action = .yes :=
  documented_iff check_898d4aa30c8c_55 e
example : tests check_898d4aa30c8c_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十五条（节选）　地方政府粮食储备的计划、储存、轮换、动用、监督管理等活动，应当按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_35c773aaf66f_15 : Rule :=
  ⟨"地方政府粮食储备的计划、储存、轮换、动用、监督管理等活动，应当", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_35c773aaf66f_15 (e : Evidence) :
    documented check_35c773aaf66f_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_35c773aaf66f_15.matter = .yes ∧
      e.identified check_35c773aaf66f_15.basis = .yes ∧ e.fits check_35c773aaf66f_15.matter check_35c773aaf66f_15.basis = .yes ∧
      condition check_35c773aaf66f_15.mode e = true ∧ e.performed check_35c773aaf66f_15.basis check_35c773aaf66f_15.action = .yes :=
  documented_iff check_35c773aaf66f_15 e
example : tests check_35c773aaf66f_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
