import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二条（节选）　根据自贸试验区建设与发展的需要，报经国务院批准的自贸试验区扩展区域，
实际情况和需要核对
-/
def check_717d784f77f3_2 : Rule :=
  ⟨"", .record, .need, "根据自贸试验区建设与发展的需要", "报经国务院批准的自贸试验区扩展区域"⟩
theorem rule_717d784f77f3_2 (e : Evidence) :
    review check_717d784f77f3_2 e = .matched ↔ confirmed check_717d784f77f3_2 e :=
  matched_iff check_717d784f77f3_2 e
example : tests check_717d784f77f3_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十二条（节选）　常务委员会任命的国家机关工作人员，依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定进行宪法宣誓。
明列依据与办理记录核对
-/
def check_8b1f4985a375_22 : Rule :=
  ⟨"常务委员会任命的国家机关工作人员，", .record, .rule, "依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定", "进行宪法宣誓"⟩
theorem rule_8b1f4985a375_22 (e : Evidence) :
    review check_8b1f4985a375_22 e = .matched ↔ confirmed check_8b1f4985a375_22 e :=
  matched_iff check_8b1f4985a375_22 e
example : tests check_8b1f4985a375_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十八条（节选）　宣誓仪式依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定执行。
明列依据与办理记录核对
-/
def check_fce6857bffaa_48 : Rule :=
  ⟨"宣誓仪式", .record, .rule, "依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定", "执行"⟩
theorem rule_fce6857bffaa_48 (e : Evidence) :
    review check_fce6857bffaa_48 e = .matched ↔ confirmed check_fce6857bffaa_48 e :=
  matched_iff check_fce6857bffaa_48 e
example : tests check_fce6857bffaa_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十九条（节选）　宣誓仪式依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定执行。
明列依据与办理记录核对
-/
def check_43e1d2b81e64_49 : Rule :=
  ⟨"宣誓仪式", .record, .rule, "依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定", "执行"⟩
theorem rule_43e1d2b81e64_49 (e : Evidence) :
    review check_43e1d2b81e64_49 e = .matched ↔ confirmed check_43e1d2b81e64_49 e :=
  matched_iff check_43e1d2b81e64_49 e
example : tests check_43e1d2b81e64_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十一条（节选）　省、市、县人民政府执行人民法院作出的涉及数额重大且有较大社会影响的行政赔偿或者补偿决定，按照有关程序向本级人民代表大会常务委员会报告。
明列依据与办理记录核对
-/
def check_40647c718fb4_41 : Rule :=
  ⟨"省、市、县人民政府执行人民法院作出的涉及数额重大且有较大社会影响的行政赔偿或者补偿决定，", .record, .process, "按照有关程序", "向本级人民代表大会常务委员会报告"⟩
theorem rule_40647c718fb4_41 (e : Evidence) :
    review check_40647c718fb4_41 e = .matched ↔ confirmed check_40647c718fb4_41 e :=
  matched_iff check_40647c718fb4_41 e
example : tests check_40647c718fb4_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第二十六条（节选）　对涉嫌垄断行为的调查，依照《中华人民共和国反垄断法》的规定执行。
明列依据与办理记录核对
-/
def check_88c94f584724_26 : Rule :=
  ⟨"对涉嫌垄断行为的调查，", .record, .rule, "依照《中华人民共和国反垄断法》的规定", "执行"⟩
theorem rule_88c94f584724_26 (e : Evidence) :
    review check_88c94f584724_26 e = .matched ↔ confirmed check_88c94f584724_26 e :=
  matched_iff check_88c94f584724_26 e
example : tests check_88c94f584724_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十二条（节选）　全民健身设施管理单位和健身站（点）应当根据需要配备相应技术等级的社会体育指导员，
实际情况和需要核对
-/
def check_8524f5f043c9_32 : Rule :=
  ⟨"全民健身设施管理单位和健身站（点）", .duty, .need, "根据需要", "配备相应技术等级的社会体育指导员"⟩
theorem rule_8524f5f043c9_32 (e : Evidence) :
    review check_8524f5f043c9_32 e = .matched ↔ confirmed check_8524f5f043c9_32 e :=
  matched_iff check_8524f5f043c9_32 e
example : tests check_8524f5f043c9_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十六条（节选）　县道、乡道、村道建设和管理养护资金的筹集和拨付，按照省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_fd7c93069473_36 : Rule :=
  ⟨"县道、乡道、村道建设和管理养护资金的筹集和拨付，", .record, .rule, "按照省人民政府有关规定", "执行"⟩
theorem rule_fd7c93069473_36 (e : Evidence) :
    review check_fd7c93069473_36 e = .matched ↔ confirmed check_fd7c93069473_36 e :=
  matched_iff check_fd7c93069473_36 e
example : tests check_fd7c93069473_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十五条（节选）　养老服务机构按照相关规定享受税收优惠、行政事业性收费减免等支持政策，
明列依据与办理记录核对
-/
def check_a83ad8cdf931_65 : Rule :=
  ⟨"养老服务机构", .record, .rule, "按照相关规定", "享受税收优惠、行政事业性收费减免等支持政策"⟩
theorem rule_a83ad8cdf931_65 (e : Evidence) :
    review check_a83ad8cdf931_65 e = .matched ↔ confirmed check_a83ad8cdf931_65 e :=
  matched_iff check_a83ad8cdf931_65 e
example : tests check_a83ad8cdf931_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第四条（节选）　土地、水利、林业、乡镇企业、水产、农机、畜牧等管理部门按照职责分工，做好对有关集体资产管理的指导和监督工作。
明列依据与办理记录核对
-/
def check_5695f3c00412_4 : Rule :=
  ⟨"土地、水利、林业、乡镇企业、水产、农机、畜牧等管理部门", .record, .division, "按照职责分工", "做好对有关集体资产管理的指导和监督工作"⟩
theorem rule_5695f3c00412_4 (e : Evidence) :
    review check_5695f3c00412_4 e = .matched ↔ confirmed check_5695f3c00412_4 e :=
  matched_iff check_5695f3c00412_4 e
example : tests check_5695f3c00412_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十四条（节选）　投票选举时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_d2e74a1f21c2_34 : Rule :=
  ⟨"投票选举时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_d2e74a1f21c2_34 (e : Evidence) :
    review check_d2e74a1f21c2_34 e = .matched ↔ confirmed check_d2e74a1f21c2_34 e :=
  matched_iff check_d2e74a1f21c2_34 e
example : tests check_d2e74a1f21c2_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第十二条（节选）　街道人大工委根据街道工作实际，支持人大代表参加基层协商，
实际情况和需要核对
-/
def check_d6cbd0c27456_12 : Rule :=
  ⟨"街道人大工委", .record, .circumstance, "根据街道工作实际", "支持人大代表参加基层协商"⟩
theorem rule_d6cbd0c27456_12 (e : Evidence) :
    review check_d6cbd0c27456_12 e = .matched ↔ confirmed check_d6cbd0c27456_12 e :=
  matched_iff check_d6cbd0c27456_12 e
example : tests check_d6cbd0c27456_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十五条（节选）　误工补贴按照最高人民法院有关规定执行，
明列依据与办理记录核对
-/
def check_bd4bf52e716e_35 : Rule :=
  ⟨"误工补贴", .record, .rule, "按照最高人民法院有关规定", "执行"⟩
theorem rule_bd4bf52e716e_35 (e : Evidence) :
    review check_bd4bf52e716e_35 e = .matched ↔ confirmed check_bd4bf52e716e_35 e :=
  matched_iff check_bd4bf52e716e_35 e
example : tests check_bd4bf52e716e_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第七条（节选）　自然资源、住房城乡建设、生态环境、农业农村等有关部门按照职责分工，做好地下水资源保护的有关工作。
明列依据与办理记录核对
-/
def check_696461d51eb4_7 : Rule :=
  ⟨"自然资源、住房城乡建设、生态环境、农业农村等有关部门", .record, .division, "按照职责分工", "做好地下水资源保护的有关工作"⟩
theorem rule_696461d51eb4_7 (e : Evidence) :
    review check_696461d51eb4_7 e = .matched ↔ confirmed check_696461d51eb4_7 e :=
  matched_iff check_696461d51eb4_7 e
example : tests check_696461d51eb4_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十五条（节选）　少数民族语地名的命名、更名，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_30a7c90e68c7_15 : Rule :=
  ⟨"少数民族语地名的命名、更名，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_30a7c90e68c7_15 (e : Evidence) :
    review check_30a7c90e68c7_15 e = .matched ↔ confirmed check_30a7c90e68c7_15 e :=
  matched_iff check_30a7c90e68c7_15 e
example : tests check_30a7c90e68c7_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第三十一条（节选）　门牌管理按省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_30a7c90e68c7_31 : Rule :=
  ⟨"门牌管理", .record, .rule, "按省人民政府的有关规定", "执行"⟩
theorem rule_30a7c90e68c7_31 (e : Evidence) :
    review check_30a7c90e68c7_31 e = .matched ↔ confirmed check_30a7c90e68c7_31 e :=
  matched_iff check_30a7c90e68c7_31 e
example : tests check_30a7c90e68c7_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十一条（节选）　经注册的运动员可以根据国家和省体育行政部门的规定，代表本地区参加有关的体育竞赛。
明列依据与可选行为核对
-/
def check_2b8f86fdb8d7_11 : Rule :=
  ⟨"经注册的运动员", .option, .rule, "根据国家和省体育行政部门的规定", "代表本地区参加有关的体育竞赛"⟩
theorem rule_2b8f86fdb8d7_11 (e : Evidence) :
    review check_2b8f86fdb8d7_11 e = .matched ↔ confirmed check_2b8f86fdb8d7_11 e :=
  matched_iff check_2b8f86fdb8d7_11 e
example : tests check_2b8f86fdb8d7_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十八条（节选）　经营国际性、全国性或者跨省体育竞赛和体育表演，举办者应当按国家有关规定办理。
明列依据与办理记录核对
-/
def check_2b8f86fdb8d7_18 : Rule :=
  ⟨"经营国际性、全国性或者跨省体育竞赛和体育表演，举办者", .duty, .rule, "按国家有关规定", "办理"⟩
theorem rule_2b8f86fdb8d7_18 (e : Evidence) :
    review check_2b8f86fdb8d7_18 e = .matched ↔ confirmed check_2b8f86fdb8d7_18 e :=
  matched_iff check_2b8f86fdb8d7_18 e
example : tests check_2b8f86fdb8d7_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十二条（节选）　农业技术推广机构的基本建设项目按照投资范围和限额标准列入计划部门的基本建设计划。
明列依据与办理记录核对
-/
def check_32defba479e6_22 : Rule :=
  ⟨"农业技术推广机构的基本建设项目", .record, .standard, "按照投资范围和限额标准", "列入计划部门的基本建设计划"⟩
theorem rule_32defba479e6_22 (e : Evidence) :
    review check_32defba479e6_22 e = .matched ↔ confirmed check_32defba479e6_22 e :=
  matched_iff check_32defba479e6_22 e
example : tests check_32defba479e6_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十六条（节选）　农民专业合作社应当依照农产品质量安全法律法规的规定，建立健全农产品生产记录、检测、包装或者附加标识等质量安全管理制度，
明列依据与办理记录核对
-/
def check_7ce4974ab7a9_16 : Rule :=
  ⟨"农民专业合作社", .duty, .rule, "依照农产品质量安全法律法规的规定", "建立健全农产品生产记录、检测、包装或者附加标识等质量安全管理制度"⟩
theorem rule_7ce4974ab7a9_16 (e : Evidence) :
    review check_7ce4974ab7a9_16 e = .matched ↔ confirmed check_7ce4974ab7a9_16 e :=
  matched_iff check_7ce4974ab7a9_16 e
example : tests check_7ce4974ab7a9_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第四条（节选）　按照国家规定建立国土空间规划体系。
明列依据与办理记录核对
-/
def check_95eea9813571_4 : Rule :=
  ⟨"", .record, .rule, "按照国家规定", "建立国土空间规划体系"⟩
theorem rule_95eea9813571_4 (e : Evidence) :
    review check_95eea9813571_4 e = .matched ↔ confirmed check_95eea9813571_4 e :=
  matched_iff check_95eea9813571_4 e
example : tests check_95eea9813571_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十四条（节选）　水费的计收和管理，按照国务院和省人民政府的规定执行。
明列依据与办理记录核对
-/
def check_4f3523a4c652_24 : Rule :=
  ⟨"水费的计收和管理，", .record, .rule, "按照国务院和省人民政府的规定", "执行"⟩
theorem rule_4f3523a4c652_24 (e : Evidence) :
    review check_4f3523a4c652_24 e = .matched ↔ confirmed check_4f3523a4c652_24 e :=
  matched_iff check_4f3523a4c652_24 e
example : tests check_4f3523a4c652_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第六条（节选）　国家机关、社会团体、部队和企业事业组织（以下统称单位）以及居民委员会和村民委员会，应当根据献血计划，动员和组织本单位或者本居住区的适龄健康公民参加献血，
明列依据与办理记录核对
-/
def check_cb6714bc0a13_6 : Rule :=
  ⟨"国家机关、社会团体、部队和企业事业组织（以下统称单位）以及居民委员会和村民委员会，", .duty, .plan, "根据献血计划", "动员和组织本单位或者本居住区的适龄健康公民参加献血"⟩
theorem rule_cb6714bc0a13_6 (e : Evidence) :
    review check_cb6714bc0a13_6 e = .matched ↔ confirmed check_cb6714bc0a13_6 e :=
  matched_iff check_cb6714bc0a13_6 e
example : tests check_cb6714bc0a13_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三条（节选）　根据科学技术进步和社会主义市场经济的需要，改革科学技术体制，
实际情况和需要核对
-/
def check_6624395082bc_3 : Rule :=
  ⟨"", .record, .need, "根据科学技术进步和社会主义市场经济的需要", "改革科学技术体制"⟩
theorem rule_6624395082bc_3 (e : Evidence) :
    review check_6624395082bc_3 e = .matched ↔ confirmed check_6624395082bc_3 e :=
  matched_iff check_6624395082bc_3 e
example : tests check_6624395082bc_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十一条（节选）　根据科学技术优势和经济发展需要，确定高新技术重点发展领域，
实际情况和需要核对
-/
def check_6624395082bc_21 : Rule :=
  ⟨"", .record, .need, "根据科学技术优势和经济发展需要", "确定高新技术重点发展领域"⟩
theorem rule_6624395082bc_21 (e : Evidence) :
    review check_6624395082bc_21 e = .matched ↔ confirmed check_6624395082bc_21 e :=
  matched_iff check_6624395082bc_21 e
example : tests check_6624395082bc_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十三条（节选）　在县以下（不含县城）从事技术工作的科学技术工作者，按有关规定享受浮动工资、津贴等待遇，
明列依据与办理记录核对
-/
def check_6624395082bc_43 : Rule :=
  ⟨"在县以下（不含县城）从事技术工作的科学技术工作者，", .record, .rule, "按有关规定", "享受浮动工资、津贴等待遇"⟩
theorem rule_6624395082bc_43 (e : Evidence) :
    review check_6624395082bc_43 e = .matched ↔ confirmed check_6624395082bc_43 e :=
  matched_iff check_6624395082bc_43 e
example : tests check_6624395082bc_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十八条（节选）　冒用、滥用、篡改红十字标志和名称的，按照《红十字会法》第二十七条的规定处理。
明列依据与办理记录核对
-/
def check_1a986b50da23_18 : Rule :=
  ⟨"冒用、滥用、篡改红十字标志和名称的，", .record, .rule, "按照《红十字会法》第二十七条的规定", "处理"⟩
theorem rule_1a986b50da23_18 (e : Evidence) :
    review check_1a986b50da23_18 e = .matched ↔ confirmed check_1a986b50da23_18 e :=
  matched_iff check_1a986b50da23_18 e
example : tests check_1a986b50da23_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十四条（节选）　没收的实物，交野生动物主管部门或者其授权单位按照有关规定处理。
明列依据与办理记录核对
-/
def check_031e4642103b_34 : Rule :=
  ⟨"没收的实物，交野生动物主管部门或者其授权单位", .record, .rule, "按照有关规定", "处理"⟩
theorem rule_031e4642103b_34 (e : Evidence) :
    review check_031e4642103b_34 e = .matched ↔ confirmed check_031e4642103b_34 e :=
  matched_iff check_031e4642103b_34 e
example : tests check_031e4642103b_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十五条（节选）　非法进出口野生动物或者其产品的，按照《野生动物保护法》第三十六条规定执行。
明列依据与办理记录核对
-/
def check_031e4642103b_35 : Rule :=
  ⟨"非法进出口野生动物或者其产品的，", .record, .rule, "按照《野生动物保护法》第三十六条规定", "执行"⟩
theorem rule_031e4642103b_35 (e : Evidence) :
    review check_031e4642103b_35 e = .matched ↔ confirmed check_031e4642103b_35 e :=
  matched_iff check_031e4642103b_35 e
example : tests check_031e4642103b_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第七条（节选）　就业专项资金的具体比例，按照省人民政府的规定执行。
明列依据与办理记录核对
-/
def check_baf4a6cf44c1_7 : Rule :=
  ⟨"就业专项资金的具体比例，", .record, .rule, "按照省人民政府的规定", "执行"⟩
theorem rule_baf4a6cf44c1_7 (e : Evidence) :
    review check_baf4a6cf44c1_7 e = .matched ↔ confirmed check_baf4a6cf44c1_7 e :=
  matched_iff check_baf4a6cf44c1_7 e
example : tests check_baf4a6cf44c1_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三十九条（节选）　本条例规定以外的市政公用设施的保护办法，按国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_af4bfef039e4_39 : Rule :=
  ⟨"本条例规定以外的市政公用设施的保护办法，", .record, .rule, "按国家和省有关规定", "执行"⟩
theorem rule_af4bfef039e4_39 (e : Evidence) :
    review check_af4bfef039e4_39 e = .matched ↔ confirmed check_af4bfef039e4_39 e :=
  matched_iff check_af4bfef039e4_39 e
example : tests check_af4bfef039e4_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十九条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_64cbf5323ab4_19 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_64cbf5323ab4_19 (e : Evidence) :
    review check_64cbf5323ab4_19 e = .matched ↔ confirmed check_64cbf5323ab4_19 e :=
  matched_iff check_64cbf5323ab4_19 e
example : tests check_64cbf5323ab4_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十五条（节选）　市科学技术行政部门依照法律、法规和有关规定，对当事人所提交的合同文本和有关材料进行审查和认定登记。
明列依据与办理记录核对
-/
def check_7edd109c8392_15 : Rule :=
  ⟨"市科学技术行政部门", .record, .rule, "依照法律、法规和有关规定", "对当事人所提交的合同文本和有关材料进行审查和认定登记"⟩
theorem rule_7edd109c8392_15 (e : Evidence) :
    review check_7edd109c8392_15 e = .matched ↔ confirmed check_7edd109c8392_15 e :=
  matched_iff check_7edd109c8392_15 e
example : tests check_7edd109c8392_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十四条（节选）　省、市、县人民政府根据散居少数民族的语言文化特点和民族教育需要，合理调整少数民族教育结构和学校布局，
实际情况和需要核对
-/
def check_9c78eff26d9c_14 : Rule :=
  ⟨"省、市、县人民政府", .record, .need, "根据散居少数民族的语言文化特点和民族教育需要", "合理调整少数民族教育结构和学校布局"⟩
theorem rule_9c78eff26d9c_14 (e : Evidence) :
    review check_9c78eff26d9c_14 e = .matched ↔ confirmed check_9c78eff26d9c_14 e :=
  matched_iff check_9c78eff26d9c_14 e
example : tests check_9c78eff26d9c_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十三条（节选）　省、市、县人民政府应当根据旅游业发展需要，组织引导区域内的旅游企业，
实际情况和需要核对
-/
def check_590508e1bd80_13 : Rule :=
  ⟨"省、市、县人民政府", .duty, .need, "根据旅游业发展需要", "组织引导区域内的旅游企业"⟩
theorem rule_590508e1bd80_13 (e : Evidence) :
    review check_590508e1bd80_13 e = .matched ↔ confirmed check_590508e1bd80_13 e :=
  matched_iff check_590508e1bd80_13 e
example : tests check_590508e1bd80_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十二条（节选）　档案馆可以根据需要，配备兼通国家通用语言文字和少数民族语言文字的档案工作人员，
明列依据与可选行为核对
-/
def check_d721387f8041_12 : Rule :=
  ⟨"档案馆", .option, .need, "根据需要", "配备兼通国家通用语言文字和少数民族语言文字的档案工作人员"⟩
theorem rule_d721387f8041_12 (e : Evidence) :
    review check_d721387f8041_12 e = .matched ↔ confirmed check_d721387f8041_12 e :=
  matched_iff check_d721387f8041_12 e
example : tests check_d721387f8041_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十八条（节选）　依法取得生活饮用水和涉水产品检验资质的机构，依照有关标准作出的生活饮用水和涉水产品检验结果，
明列依据与办理记录核对
-/
def check_cbdfd8f27e8b_28 : Rule :=
  ⟨"依法取得生活饮用水和涉水产品检验资质的机构，", .record, .standard, "依照有关标准", "作出的生活饮用水和涉水产品检验结果"⟩
theorem rule_cbdfd8f27e8b_28 (e : Evidence) :
    review check_cbdfd8f27e8b_28 e = .matched ↔ confirmed check_cbdfd8f27e8b_28 e :=
  matched_iff check_cbdfd8f27e8b_28 e
example : tests check_cbdfd8f27e8b_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第四十条（节选）　核安全相关电力设施的保护，按照核安全相关规定执行。
明列依据与办理记录核对
-/
def check_28c7987d7db7_40 : Rule :=
  ⟨"核安全相关电力设施的保护，", .record, .rule, "按照核安全相关规定", "执行"⟩
theorem rule_28c7987d7db7_40 (e : Evidence) :
    review check_28c7987d7db7_40 e = .matched ↔ confirmed check_28c7987d7db7_40 e :=
  matched_iff check_28c7987d7db7_40 e
example : tests check_28c7987d7db7_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十一条（节选）　科协可以按照科协章程规定，发展符合条件的学会、协会、研究会和基层组织作为团体会员。
明列依据与可选行为核对
-/
def check_a273af02f0cb_11 : Rule :=
  ⟨"科协", .option, .rule, "按照科协章程规定", "发展符合条件的学会、协会、研究会和基层组织作为团体会员"⟩
theorem rule_a273af02f0cb_11 (e : Evidence) :
    review check_a273af02f0cb_11 e = .matched ↔ confirmed check_a273af02f0cb_11 e :=
  matched_iff check_a273af02f0cb_11 e
example : tests check_a273af02f0cb_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十五条（节选）　企业开发新技术、新产品、新工艺或者从事核心技术、关键技术和公共技术研究的，按照有关规定享受研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免等优惠待遇。
明列依据与办理记录核对
-/
def check_7cb127f765c1_15 : Rule :=
  ⟨"企业开发新技术、新产品、新工艺或者从事核心技术、关键技术和公共技术研究的，", .record, .rule, "按照有关规定", "享受研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免等优惠待遇"⟩
theorem rule_7cb127f765c1_15 (e : Evidence) :
    review check_7cb127f765c1_15 e = .matched ↔ confirmed check_7cb127f765c1_15 e :=
  matched_iff check_7cb127f765c1_15 e
example : tests check_7cb127f765c1_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十六条（节选）　对开展科普活动成绩显著的，按照有关规定给予补助。
明列依据与办理记录核对
-/
def check_7cb127f765c1_46 : Rule :=
  ⟨"对开展科普活动成绩显著的，", .record, .rule, "按照有关规定", "给予补助"⟩
theorem rule_7cb127f765c1_46 (e : Evidence) :
    review check_7cb127f765c1_46 e = .matched ↔ confirmed check_7cb127f765c1_46 e :=
  matched_iff check_7cb127f765c1_46 e
example : tests check_7cb127f765c1_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十七条（节选）　对开展学徒制培训的企业按照规定给予补贴。
明列依据与办理记录核对
-/
def check_b0b24fbeb586_47 : Rule :=
  ⟨"对开展学徒制培训的企业", .record, .rule, "按照规定", "给予补贴"⟩
theorem rule_b0b24fbeb586_47 (e : Evidence) :
    review check_b0b24fbeb586_47 e = .matched ↔ confirmed check_b0b24fbeb586_47 e :=
  matched_iff check_b0b24fbeb586_47 e
example : tests check_b0b24fbeb586_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十七条（节选）　因铁路建设需要新建、改建、还建的道路、桥梁、涵洞、人行天桥、渡槽等上跨构筑物及其附属安全设施，铁路建设单位或者铁路运输企业应当按照相关行业技术标准规范建设，
明列依据与办理记录核对
-/
def check_6c13638bc8ac_27 : Rule :=
  ⟨"因铁路建设需要新建、改建、还建的道路、桥梁、涵洞、人行天桥、渡槽等上跨构筑物及其附属安全设施，铁路建设单位或者铁路运输企业", .duty, .standard, "按照相关行业技术标准", "规范建设"⟩
theorem rule_6c13638bc8ac_27 (e : Evidence) :
    review check_6c13638bc8ac_27 e = .matched ↔ confirmed check_6c13638bc8ac_27 e :=
  matched_iff check_6c13638bc8ac_27 e
example : tests check_6c13638bc8ac_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三条（节选）　林业、农业、畜牧、水利、国土资源、环境保护等行政主管部门和气象主管机构，按照有关法律法规和本级人民政府确定的职责分工，各负其责，
明列依据与办理记录核对
-/
def check_d260a09f575a_3 : Rule :=
  ⟨"林业、农业、畜牧、水利、国土资源、环境保护等行政主管部门和气象主管机构，", .record, .division, "按照有关法律法规和本级人民政府确定的职责分工", "各负其责"⟩
theorem rule_d260a09f575a_3 (e : Evidence) :
    review check_d260a09f575a_3 e = .matched ↔ confirmed check_d260a09f575a_3 e :=
  matched_iff check_d260a09f575a_3 e
example : tests check_d260a09f575a_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第十条（节选）　省及沙化土地所在地区的县以上林业行政主管部门依据批准的防沙治沙规划，编制具体实施方案，
明列依据与办理记录核对
-/
def check_d260a09f575a_10 : Rule :=
  ⟨"省及沙化土地所在地区的县以上林业行政主管部门", .record, .plan, "依据批准的防沙治沙规划", "编制具体实施方案"⟩
theorem rule_d260a09f575a_10 (e : Evidence) :
    review check_d260a09f575a_10 e = .matched ↔ confirmed check_d260a09f575a_10 e :=
  matched_iff check_d260a09f575a_10 e
example : tests check_d260a09f575a_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四条（节选）　食品生产经营者应当按照法律、法规以及食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_7eb974fe22eb_4 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "按照法律、法规以及食品安全标准", "从事生产经营活动"⟩
theorem rule_7eb974fe22eb_4 (e : Evidence) :
    review check_7eb974fe22eb_4 e = .matched ↔ confirmed check_7eb974fe22eb_4 e :=
  matched_iff check_7eb974fe22eb_4 e
example : tests check_7eb974fe22eb_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
