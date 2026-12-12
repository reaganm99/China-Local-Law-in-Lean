import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十二条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_9526c430861e_22 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_9526c430861e_22 (e : Evidence) :
    review check_9526c430861e_22 e = .complete ↔ fulfilled check_9526c430861e_22 e :=
  complete_iff check_9526c430861e_22 e
example : tests check_9526c430861e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十五条（节选）　养犬人发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_9526c430861e_25 : Rule := ⟨.time, "养犬人发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_9526c430861e_25 (e : Evidence) :
    review check_9526c430861e_25 e = .complete ↔ fulfilled check_9526c430861e_25 e :=
  complete_iff check_9526c430861e_25 e
example : tests check_9526c430861e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十八条（节选）　法规公告公布后，应当及时将法规标准文本以及草案的说明、审议结果的报告等，
及时办理
-/
def check_4fb05441b184_58 : Rule := ⟨.time, "法规公告公布后，", "及时", "将法规标准文本以及草案的说明、审议结果的报告等"⟩
theorem rule_4fb05441b184_58 (e : Evidence) :
    review check_4fb05441b184_58 e = .complete ↔ fulfilled check_4fb05441b184_58 e :=
  complete_iff check_4fb05441b184_58 e
example : tests check_4fb05441b184_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十六条（节选）　在管廊安全控制区域内施工作业导致险情发生时，施工单位应当立即采取有效措施防止险情扩大，
立即办理
-/
def check_34e5a026d9a4_26 : Rule := ⟨.time, "在管廊安全控制区域内施工作业导致险情发生时，施工单位", "立即", "采取有效措施防止险情扩大"⟩
theorem rule_34e5a026d9a4_26 (e : Evidence) :
    review check_34e5a026d9a4_26 e = .complete ↔ fulfilled check_34e5a026d9a4_26 e :=
  complete_iff check_34e5a026d9a4_26 e
example : tests check_34e5a026d9a4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第七条（节选）　城乡规划主管部门或者其他有关部门对举报或者控告，应当及时受理并依法处理。
及时办理
-/
def check_4c38efe96492_7 : Rule := ⟨.time, "城乡规划主管部门或者其他有关部门对举报或者控告，", "及时", "受理并依法处理"⟩
theorem rule_4c38efe96492_7 (e : Evidence) :
    review check_4c38efe96492_7 e = .complete ↔ fulfilled check_4c38efe96492_7 e :=
  complete_iff check_4c38efe96492_7 e
example : tests check_4c38efe96492_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十九条（节选）　历史文化街区、历史建筑和优秀近现代建筑保护范围内的建设工程、文物保护范围及其建设控制地带内的建设工程应当依照有关法律、法规规定办理许可。
依指定依据办理
-/
def check_4c38efe96492_29 : Rule := ⟨.basis, "历史文化街区、历史建筑和优秀近现代建筑保护范围内的建设工程、文物保护范围及其建设控制地带内的建设工程", "依照有关法律、法规规定", "办理许可"⟩
theorem rule_4c38efe96492_29 (e : Evidence) :
    review check_4c38efe96492_29 e = .complete ↔ fulfilled check_4c38efe96492_29 e :=
  complete_iff check_4c38efe96492_29 e
example : tests check_4c38efe96492_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十七条（节选）　建设单位、建设项目管理单位、工程建设监理单位，应当按照规划许可证的规定进行建设和监理；
依指定依据办理
-/
def check_4c38efe96492_37 : Rule := ⟨.basis, "建设单位、建设项目管理单位、工程建设监理单位，", "按照规划许可证的规定", "进行建设和监理"⟩
theorem rule_4c38efe96492_37 (e : Evidence) :
    review check_4c38efe96492_37 e = .complete ↔ fulfilled check_4c38efe96492_37 e :=
  complete_iff check_4c38efe96492_37 e
example : tests check_4c38efe96492_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第九条（节选）　不符合国家城市容貌标准的建筑物和设施，产权单位和个人应当及时修整、改造或者拆除。
及时办理
-/
def check_c566d4a0ec6d_9 : Rule := ⟨.time, "不符合国家城市容貌标准的建筑物和设施，产权单位和个人", "及时", "修整、改造或者拆除"⟩
theorem rule_c566d4a0ec6d_9 (e : Evidence) :
    review check_c566d4a0ec6d_9 e = .complete ↔ fulfilled check_c566d4a0ec6d_9 e :=
  complete_iff check_c566d4a0ec6d_9 e
example : tests check_c566d4a0ec6d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第八条（节选）　市城市热力行政主管部门应当会同有关部门编制城市热力专项规划，
会同办理
-/
def check_b5316fb27c78_8 : Rule := ⟨.joint, "市城市热力行政主管部门", "会同有关部门", "编制城市热力专项规划"⟩
theorem rule_b5316fb27c78_8 (e : Evidence) :
    review check_b5316fb27c78_8 e = .complete ↔ fulfilled check_b5316fb27c78_8 e :=
  complete_iff check_b5316fb27c78_8 e
example : tests check_b5316fb27c78_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十条（节选）　城市热力设施发生故障或因其他原因停止供热八小时以上的，供热企业应当立即组织抢修，
立即办理
-/
def check_b5316fb27c78_30 : Rule := ⟨.time, "城市热力设施发生故障或因其他原因停止供热八小时以上的，供热企业", "立即", "组织抢修"⟩
theorem rule_b5316fb27c78_30 (e : Evidence) :
    review check_b5316fb27c78_30 e = .complete ↔ fulfilled check_b5316fb27c78_30 e :=
  complete_iff check_b5316fb27c78_30 e
example : tests check_b5316fb27c78_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第六条（节选）　单位和有劳动能力的公民应当依照国家和自治区的有关规定履行植树及其他绿化义务。
依指定依据办理
-/
def check_ac4ce39fa7fc_6 : Rule := ⟨.basis, "单位和有劳动能力的公民", "依照国家和自治区的有关规定", "履行植树及其他绿化义务"⟩
theorem rule_ac4ce39fa7fc_6 (e : Evidence) :
    review check_ac4ce39fa7fc_6 e = .complete ↔ fulfilled check_ac4ce39fa7fc_6 e :=
  complete_iff check_ac4ce39fa7fc_6 e
example : tests check_ac4ce39fa7fc_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第五条（节选）　市建设行政主管部门应当会同有关部门编制本市建筑节能专项规划，
会同办理
-/
def check_fcff33f0bec0_5 : Rule := ⟨.joint, "市建设行政主管部门", "会同有关部门", "编制本市建筑节能专项规划"⟩
theorem rule_fcff33f0bec0_5 (e : Evidence) :
    review check_fcff33f0bec0_5 e = .complete ↔ fulfilled check_fcff33f0bec0_5 e :=
  complete_iff check_fcff33f0bec0_5 e
example : tests check_fcff33f0bec0_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十八条（节选）　市建设行政主管部门应当会同有关部门依照本市民用建筑节能专项规划，
会同办理
-/
def check_fcff33f0bec0_18 : Rule := ⟨.joint, "市建设行政主管部门", "会同有关部门", "依照本市民用建筑节能专项规划"⟩
theorem rule_fcff33f0bec0_18 (e : Evidence) :
    review check_fcff33f0bec0_18 e = .complete ↔ fulfilled check_fcff33f0bec0_18 e :=
  complete_iff check_fcff33f0bec0_18 e
example : tests check_fcff33f0bec0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第十八条（节选）　户外广告设施和户外广告内容中的图案、文字出现灯光显示不全或者破损、污迹、褪色、变形等情况时，户外广告设施设置者应当及时予以维修、更新。
及时办理
-/
def check_b8a3b682fcd5_18 : Rule := ⟨.time, "户外广告设施和户外广告内容中的图案、文字出现灯光显示不全或者破损、污迹、褪色、变形等情况时，户外广告设施设置者", "及时", "予以维修、更新"⟩
theorem rule_b8a3b682fcd5_18 (e : Evidence) :
    review check_b8a3b682fcd5_18 e = .complete ↔ fulfilled check_b8a3b682fcd5_18 e :=
  complete_iff check_b8a3b682fcd5_18 e
example : tests check_b8a3b682fcd5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十一条（节选）　对不属于本行政管理部门职权范围内的事项，工作人员应当当场告知申请人具体承办部门。
当场办理
-/
def check_55bb1cc815a9_21 : Rule := ⟨.time, "对不属于本行政管理部门职权范围内的事项，工作人员", "当场", "告知申请人具体承办部门"⟩
theorem rule_55bb1cc815a9_21 (e : Evidence) :
    review check_55bb1cc815a9_21 e = .complete ↔ fulfilled check_55bb1cc815a9_21 e :=
  complete_iff check_55bb1cc815a9_21 e
example : tests check_55bb1cc815a9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十四条（节选）　机动车所有人或者使用人应当定期对机动车进行维修保养，
周期办理
-/
def check_bb0aee8de5a2_14 : Rule := ⟨.period, "机动车所有人或者使用人", "定期", "对机动车进行维修保养"⟩
theorem rule_bb0aee8de5a2_14 (e : Evidence) :
    review check_bb0aee8de5a2_14 e = .complete ↔ fulfilled check_bb0aee8de5a2_14 e :=
  complete_iff check_bb0aee8de5a2_14 e
example : tests check_bb0aee8de5a2_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十一条（节选）　工作经费的收支情况，应当定期在物业管理区域内公告，
周期办理
-/
def check_5a700e25ed78_21 : Rule := ⟨.period, "工作经费的收支情况，", "定期", "在物业管理区域内公告"⟩
theorem rule_5a700e25ed78_21 (e : Evidence) :
    review check_5a700e25ed78_21 e = .complete ↔ fulfilled check_5a700e25ed78_21 e :=
  complete_iff check_5a700e25ed78_21 e
example : tests check_5a700e25ed78_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十六条（节选）　物业存在安全隐患，危及公共利益及他人合法权益时，业主应当及时维修养护，
及时办理
-/
def check_5a700e25ed78_46 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及他人合法权益时，业主", "及时", "维修养护"⟩
theorem rule_5a700e25ed78_46 (e : Evidence) :
    review check_5a700e25ed78_46 e = .complete ↔ fulfilled check_5a700e25ed78_46 e :=
  complete_iff check_5a700e25ed78_46 e
example : tests check_5a700e25ed78_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十二条（节选）　用水户应当定期对用水设施、设备进行检修和保养，
周期办理
-/
def check_6ecc7719b904_22 : Rule := ⟨.period, "用水户", "定期", "对用水设施、设备进行检修和保养"⟩
theorem rule_6ecc7719b904_22 (e : Evidence) :
    review check_6ecc7719b904_22 e = .complete ↔ fulfilled check_6ecc7719b904_22 e :=
  complete_iff check_6ecc7719b904_22 e
example : tests check_6ecc7719b904_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十条（节选）　市住房和城乡建设主管部门、交通运输主管部门应当会同有关部门制定轨道交通建设、运营突发事件应急预案，
会同办理
-/
def check_5c8ff840c3c6_30 : Rule := ⟨.joint, "市住房和城乡建设主管部门、交通运输主管部门", "会同有关部门", "制定轨道交通建设、运营突发事件应急预案"⟩
theorem rule_5c8ff840c3c6_30 (e : Evidence) :
    review check_5c8ff840c3c6_30 e = .complete ↔ fulfilled check_5c8ff840c3c6_30 e :=
  complete_iff check_5c8ff840c3c6_30 e
example : tests check_5c8ff840c3c6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二十四条（节选）　遭受雷电灾害的单位和个人，应当及时向气象主管机构和有关部门报告，
及时办理
-/
def check_4dbf274a3075_24 : Rule := ⟨.time, "遭受雷电灾害的单位和个人，", "及时", "向气象主管机构和有关部门报告"⟩
theorem rule_4dbf274a3075_24 (e : Evidence) :
    review check_4dbf274a3075_24 e = .complete ↔ fulfilled check_4dbf274a3075_24 e :=
  complete_iff check_4dbf274a3075_24 e
example : tests check_4dbf274a3075_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二十五条（节选）　雷电灾害发生后，雷电灾害发生地的乡（镇）人民政府、街道办事处应当立即组织开展自救，
立即办理
-/
def check_4dbf274a3075_25 : Rule := ⟨.time, "雷电灾害发生后，雷电灾害发生地的乡（镇）人民政府、街道办事处", "立即", "组织开展自救"⟩
theorem rule_4dbf274a3075_25 (e : Evidence) :
    review check_4dbf274a3075_25 e = .complete ↔ fulfilled check_4dbf274a3075_25 e :=
  complete_iff check_4dbf274a3075_25 e
example : tests check_4dbf274a3075_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
