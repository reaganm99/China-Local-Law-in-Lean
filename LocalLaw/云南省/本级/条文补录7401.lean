import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十二条（节选）　自贸试验区创新开展跨境劳务合作试点，按照规定办理就业许可，
明列依据与办理记录核对
-/
def check_91637a509686_42 : Rule :=
  ⟨"自贸试验区创新开展跨境劳务合作试点，", .record, .rule, "按照规定", "办理就业许可"⟩
theorem rule_91637a509686_42 (e : Evidence) :
    review check_91637a509686_42 e = .matched ↔ confirmed check_91637a509686_42 e :=
  matched_iff check_91637a509686_42 e
example : tests check_91637a509686_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第九条（节选）　对居住在丽江古城内的原住居民户由丽江古城保护管理机构按照有关规定给予补助。
明列依据与办理记录核对
-/
def check_94c6a4fb732b_9 : Rule :=
  ⟨"对居住在丽江古城内的原住居民户由丽江古城保护管理机构", .record, .rule, "按照有关规定", "给予补助"⟩
theorem rule_94c6a4fb732b_9 (e : Evidence) :
    review check_94c6a4fb732b_9 e = .matched ↔ confirmed check_94c6a4fb732b_9 e :=
  matched_iff check_94c6a4fb732b_9 e
example : tests check_94c6a4fb732b_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十九条（节选）　省人民政府的人力资源社会保障、教育部门和高等院校、中等专业学校根据民族自治地方经济、社会、科技发展需要，动员和分配毕业生到民族自治地方工作。
实际情况和需要核对
-/
def check_7a5747c9611a_29 : Rule :=
  ⟨"省人民政府的人力资源社会保障、教育部门和高等院校、中等专业学校", .record, .need, "根据民族自治地方经济、社会、科技发展需要", "动员和分配毕业生到民族自治地方工作"⟩
theorem rule_7a5747c9611a_29 (e : Evidence) :
    review check_7a5747c9611a_29 e = .matched ↔ confirmed check_7a5747c9611a_29 e :=
  matched_iff check_7a5747c9611a_29 e
example : tests check_7a5747c9611a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第十九条（节选）　省劳动保障部门根据经济发展情况和对劳动者的技能要求，制定发布不同行业、岗位的指导性工资价位。
明列依据与办理记录核对
-/
def check_1a799242c1e6_19 : Rule :=
  ⟨"省劳动保障部门", .record, .requirement, "根据经济发展情况和对劳动者的技能要求", "制定发布不同行业、岗位的指导性工资价位"⟩
theorem rule_1a799242c1e6_19 (e : Evidence) :
    review check_1a799242c1e6_19 e = .matched ↔ confirmed check_1a799242c1e6_19 e :=
  matched_iff check_1a799242c1e6_19 e
example : tests check_1a799242c1e6_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十四条（节选）　人大街道工委可以结合实际情况，推动建立街道居民议事等工作机制，
明列依据与可选行为核对
-/
def check_e59ace26e153_14 : Rule :=
  ⟨"人大街道工委", .option, .circumstance, "结合实际情况", "推动建立街道居民议事等工作机制"⟩
theorem rule_e59ace26e153_14 (e : Evidence) :
    review check_e59ace26e153_14 e = .matched ↔ confirmed check_e59ace26e153_14 e :=
  matched_iff check_e59ace26e153_14 e
example : tests check_e59ace26e153_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十八条（节选）　人大街道工委工作经费和街道辖区内的县级人大代表活动经费，按照相关规定纳入县级财政预算予以保障。
明列依据与办理记录核对
-/
def check_e59ace26e153_18 : Rule :=
  ⟨"人大街道工委工作经费和街道辖区内的县级人大代表活动经费，", .record, .rule, "按照相关规定", "纳入县级财政预算予以保障"⟩
theorem rule_e59ace26e153_18 (e : Evidence) :
    review check_e59ace26e153_18 e = .matched ↔ confirmed check_e59ace26e153_18 e :=
  matched_iff check_e59ace26e153_18 e
example : tests check_e59ace26e153_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三条（节选）　省人民政府按照国家要求，统筹推进全省口岸建设和发展，
明列依据与办理记录核对
-/
def check_0d599cdc0152_3 : Rule :=
  ⟨"省人民政府", .record, .requirement, "按照国家要求", "统筹推进全省口岸建设和发展"⟩
theorem rule_0d599cdc0152_3 (e : Evidence) :
    review check_0d599cdc0152_3 e = .matched ↔ confirmed check_0d599cdc0152_3 e :=
  matched_iff check_0d599cdc0152_3 e
example : tests check_0d599cdc0152_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十七条（节选）　口岸的关闭和临时关闭按照相关法律和国家有关规定执行。
明列依据与办理记录核对
-/
def check_0d599cdc0152_17 : Rule :=
  ⟨"口岸的关闭和临时关闭", .record, .rule, "按照相关法律和国家有关规定", "执行"⟩
theorem rule_0d599cdc0152_17 (e : Evidence) :
    review check_0d599cdc0152_17 e = .matched ↔ confirmed check_0d599cdc0152_17 e :=
  matched_iff check_0d599cdc0152_17 e
example : tests check_0d599cdc0152_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十四条（节选）　省人民政府农业农村、林业草原主管部门会同生态环境、自然资源主管部门，按照土壤污染程度和相关标准，将农用地划分为优先保护类、安全利用类和严格管控类，
明列依据与办理记录核对
-/
def check_ab2f3d2a2ddd_34 : Rule :=
  ⟨"省人民政府农业农村、林业草原主管部门会同生态环境、自然资源主管部门，", .record, .standard, "按照土壤污染程度和相关标准", "将农用地划分为优先保护类、安全利用类和严格管控类"⟩
theorem rule_ab2f3d2a2ddd_34 (e : Evidence) :
    review check_ab2f3d2a2ddd_34 e = .matched ↔ confirmed check_ab2f3d2a2ddd_34 e :=
  matched_iff check_ab2f3d2a2ddd_34 e
example : tests check_ab2f3d2a2ddd_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十条（节选）　开采已探明的地热水资源，按照有关规定向水行政主管部门申请办理取水许可证。
明列依据与办理记录核对
-/
def check_edc736bcaab6_10 : Rule :=
  ⟨"开采已探明的地热水资源，", .record, .rule, "按照有关规定", "向水行政主管部门申请办理取水许可证"⟩
theorem rule_edc736bcaab6_10 (e : Evidence) :
    review check_edc736bcaab6_10 e = .matched ↔ confirmed check_edc736bcaab6_10 e :=
  matched_iff check_edc736bcaab6_10 e
example : tests check_edc736bcaab6_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第十三条（节选）　耕地开垦费的征收，依照《云南省土地管理条例》第十四条第二款的规定执行。
明列依据与办理记录核对
-/
def check_9db4b5cfef9b_13 : Rule :=
  ⟨"耕地开垦费的征收，", .record, .rule, "依照《云南省土地管理条例》第十四条第二款的规定", "执行"⟩
theorem rule_9db4b5cfef9b_13 (e : Evidence) :
    review check_9db4b5cfef9b_13 e = .matched ↔ confirmed check_9db4b5cfef9b_13 e :=
  matched_iff check_9db4b5cfef9b_13 e
example : tests check_9db4b5cfef9b_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第九条（节选）　按照国家有关规定依法实行排污许可管理的企业事业单位和其他生产经营者，
明列依据与办理记录核对
-/
def check_7174976d2d29_9 : Rule :=
  ⟨"", .record, .rule, "按照国家有关规定", "依法实行排污许可管理的企业事业单位和其他生产经营者"⟩
theorem rule_7174976d2d29_9 (e : Evidence) :
    review check_7174976d2d29_9 e = .matched ↔ confirmed check_7174976d2d29_9 e :=
  matched_iff check_7174976d2d29_9 e
example : tests check_7174976d2d29_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五条（节选）　人民代表大会专门委员会和常务委员会工作机构、办事机构，按照职责分工，承担实施监督的具体工作。
明列依据与办理记录核对
-/
def check_3bc990566fe4_5 : Rule :=
  ⟨"人民代表大会专门委员会和常务委员会工作机构、办事机构，", .record, .division, "按照职责分工", "承担实施监督的具体工作"⟩
theorem rule_3bc990566fe4_5 (e : Evidence) :
    review check_3bc990566fe4_5 e = .matched ↔ confirmed check_3bc990566fe4_5 e :=
  matched_iff check_3bc990566fe4_5 e
example : tests check_3bc990566fe4_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十一条（节选）　各级人民政府按照有关规定对开展妇女文化体育活动给予支持。
明列依据与办理记录核对
-/
def check_8db231baf677_21 : Rule :=
  ⟨"各级人民政府", .record, .rule, "按照有关规定", "对开展妇女文化体育活动给予支持"⟩
theorem rule_8db231baf677_21 (e : Evidence) :
    review check_8db231baf677_21 e = .matched ↔ confirmed check_8db231baf677_21 e :=
  matched_iff check_8db231baf677_21 e
example : tests check_8db231baf677_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十九条（节选）　各级人民政府按照有关规定对老年、残疾、孤寡、贫困妇女的公益事业给予支持。
明列依据与办理记录核对
-/
def check_8db231baf677_29 : Rule :=
  ⟨"各级人民政府", .record, .rule, "按照有关规定", "对老年、残疾、孤寡、贫困妇女的公益事业给予支持"⟩
theorem rule_8db231baf677_29 (e : Evidence) :
    review check_8db231baf677_29 e = .matched ↔ confirmed check_8db231baf677_29 e :=
  matched_iff check_8db231baf677_29 e
example : tests check_8db231baf677_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第六条（节选）　同一行业或者性质相近的几个行业，可以根据需要建立产业工会。
明列依据与可选行为核对
-/
def check_422f3b11db0d_6 : Rule :=
  ⟨"同一行业或者性质相近的几个行业，", .option, .need, "根据需要", "建立产业工会"⟩
theorem rule_422f3b11db0d_6 (e : Evidence) :
    review check_422f3b11db0d_6 e = .matched ↔ confirmed check_422f3b11db0d_6 e :=
  matched_iff check_422f3b11db0d_6 e
example : tests check_422f3b11db0d_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第五条（节选）　县级以上侨务部门是本行政区域内侨务工作的主管部门，其他各有关部门按照各自职责，配合侨务部门做好归侨、侨眷的合法权益的保护工作。
明列依据与办理记录核对
-/
def check_e50a3e8d0d6a_5 : Rule :=
  ⟨"县级以上侨务部门是本行政区域内侨务工作的主管部门，其他各有关部门", .record, .division, "按照各自职责", "配合侨务部门做好归侨、侨眷的合法权益的保护工作"⟩
theorem rule_e50a3e8d0d6a_5 (e : Evidence) :
    review check_e50a3e8d0d6a_5 e = .matched ↔ confirmed check_e50a3e8d0d6a_5 e :=
  matched_iff check_e50a3e8d0d6a_5 e
example : tests check_e50a3e8d0d6a_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十五条（节选）　归侨、侨眷接受境外亲友赠与的直接用于工农业生产、加工、维修的生产工具，按国家和省有关规定办理。
明列依据与办理记录核对
-/
def check_e50a3e8d0d6a_15 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠与的直接用于工农业生产、加工、维修的生产工具，", .record, .rule, "按国家和省有关规定", "办理"⟩
theorem rule_e50a3e8d0d6a_15 (e : Evidence) :
    review check_e50a3e8d0d6a_15 e = .matched ↔ confirmed check_e50a3e8d0d6a_15 e :=
  matched_iff check_e50a3e8d0d6a_15 e
example : tests check_e50a3e8d0d6a_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十三条（节选）　在省认定的贫困乡工作的教师，按有关规定享受浮动工资，
明列依据与办理记录核对
-/
def check_de55a09ceed6_13 : Rule :=
  ⟨"在省认定的贫困乡工作的教师，", .record, .rule, "按有关规定", "享受浮动工资"⟩
theorem rule_de55a09ceed6_13 (e : Evidence) :
    review check_de55a09ceed6_13 e = .matched ↔ confirmed check_de55a09ceed6_13 e :=
  matched_iff check_de55a09ceed6_13 e
example : tests check_de55a09ceed6_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十二条（节选）　已投入运行的水利、水电工程，应当根据库区流域防治水土流失的需要，每年从收取的水费、电费中提取一定的资金作为本库区及其上游的水土流失防治费用。
实际情况和需要核对
-/
def check_0ce113956418_22 : Rule :=
  ⟨"已投入运行的水利、水电工程，", .duty, .need, "根据库区流域防治水土流失的需要", "每年从收取的水费、电费中提取一定的资金作为本库区及其上游的水土流失防治费用"⟩
theorem rule_0ce113956418_22 (e : Evidence) :
    review check_0ce113956418_22 e = .matched ↔ confirmed check_0ce113956418_22 e :=
  matched_iff check_0ce113956418_22 e
example : tests check_0ce113956418_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十六条（节选）　对报考高等学校的本省少数民族高中毕业生，按照规定实行加分或者定向录取的优惠政策；
明列依据与办理记录核对
-/
def check_e0f5dbee46f3_16 : Rule :=
  ⟨"对报考高等学校的本省少数民族高中毕业生，", .record, .rule, "按照规定", "实行加分或者定向录取的优惠政策"⟩
theorem rule_e0f5dbee46f3_16 (e : Evidence) :
    review check_e0f5dbee46f3_16 e = .matched ↔ confirmed check_e0f5dbee46f3_16 e :=
  matched_iff check_e0f5dbee46f3_16 e
example : tests check_e0f5dbee46f3_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十四条（节选）　建筑产品质量经验评达到优良等级的，根据有关规定给予奖励。
明列依据与办理记录核对
-/
def check_5ef6de54a6c4_34 : Rule :=
  ⟨"建筑产品质量经验评达到优良等级的，", .record, .rule, "根据有关规定", "给予奖励"⟩
theorem rule_5ef6de54a6c4_34 (e : Evidence) :
    review check_5ef6de54a6c4_34 e = .matched ↔ confirmed check_5ef6de54a6c4_34 e :=
  matched_iff check_5ef6de54a6c4_34 e
example : tests check_5ef6de54a6c4_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第四十二条（节选）　因抗旱发生的水事纠纷，按照《中华人民共和国水法》和《云南省实施〈中华人民共和国水法〉办法》等有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_a6530fa5b52f_42 : Rule :=
  ⟨"因抗旱发生的水事纠纷，", .record, .rule, "按照《中华人民共和国水法》和《云南省实施〈中华人民共和国水法〉办法》等有关法律、法规的规定", "处理"⟩
theorem rule_a6530fa5b52f_42 (e : Evidence) :
    review check_a6530fa5b52f_42 e = .matched ↔ confirmed check_a6530fa5b52f_42 e :=
  matched_iff check_a6530fa5b52f_42 e
example : tests check_a6530fa5b52f_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十一条（节选）　黑颈鹤等国家重点保护野生动物对周围农作物造成损害的，根据有关规定给予补偿并加大补助力度。
明列依据与办理记录核对
-/
def check_073a43434952_21 : Rule :=
  ⟨"黑颈鹤等国家重点保护野生动物对周围农作物造成损害的，", .record, .rule, "根据有关规定", "给予补偿并加大补助力度"⟩
theorem rule_073a43434952_21 (e : Evidence) :
    review check_073a43434952_21 e = .matched ↔ confirmed check_073a43434952_21 e :=
  matched_iff check_073a43434952_21 e
example : tests check_073a43434952_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第八条（节选）　确定窃电金额的电价标准，按照国家或者省核定的当时当地的电价标准执行。
明列依据与办理记录核对
-/
def check_14a00067ac08_8 : Rule :=
  ⟨"确定窃电金额的电价标准，", .record, .standard, "按照国家或者省核定的当时当地的电价标准", "执行"⟩
theorem rule_14a00067ac08_8 (e : Evidence) :
    review check_14a00067ac08_8 e = .matched ↔ confirmed check_14a00067ac08_8 e :=
  matched_iff check_14a00067ac08_8 e
example : tests check_14a00067ac08_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十一条（节选）　森林火灾等级分为一般森林火灾、较大森林火灾、重大森林火灾和特别重大森林火灾，具体划分标准按照国务院《森林防火条例》第四十条的规定执行。
明列依据与办理记录核对
-/
def check_329dec0875f5_41 : Rule :=
  ⟨"森林火灾等级分为一般森林火灾、较大森林火灾、重大森林火灾和特别重大森林火灾，具体划分标准", .record, .rule, "按照国务院《森林防火条例》第四十条的规定", "执行"⟩
theorem rule_329dec0875f5_41 (e : Evidence) :
    review check_329dec0875f5_41 e = .matched ↔ confirmed check_329dec0875f5_41 e :=
  matched_iff check_329dec0875f5_41 e
example : tests check_329dec0875f5_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十五条（节选）　母婴保健技术服务费用的项目和具体标准按国家有关规定执行。
明列依据与办理记录核对
-/
def check_edad8907ec2f_25 : Rule :=
  ⟨"母婴保健技术服务费用的项目和具体标准", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_edad8907ec2f_25 (e : Evidence) :
    review check_edad8907ec2f_25 e = .matched ↔ confirmed check_edad8907ec2f_25 e :=
  matched_iff check_edad8907ec2f_25 e
example : tests check_edad8907ec2f_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十一条（节选）　民办学校终止的，按照《中华人民共和国民办教育促进法》等法律、法规的规定办理。
明列依据与办理记录核对
-/
def check_3235798723b2_11 : Rule :=
  ⟨"民办学校终止的，", .record, .rule, "按照《中华人民共和国民办教育促进法》等法律、法规的规定", "办理"⟩
theorem rule_3235798723b2_11 (e : Evidence) :
    review check_3235798723b2_11 e = .matched ↔ confirmed check_3235798723b2_11 e :=
  matched_iff check_3235798723b2_11 e
example : tests check_3235798723b2_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十二条（节选）　经批准成立的民办学校与境外教育机构合作办学的，按照《中华人民共和国中外合作办学条例》的规定执行。
明列依据与办理记录核对
-/
def check_3235798723b2_12 : Rule :=
  ⟨"经批准成立的民办学校与境外教育机构合作办学的，", .record, .rule, "按照《中华人民共和国中外合作办学条例》的规定", "执行"⟩
theorem rule_3235798723b2_12 (e : Evidence) :
    review check_3235798723b2_12 e = .matched ↔ confirmed check_3235798723b2_12 e :=
  matched_iff check_3235798723b2_12 e
example : tests check_3235798723b2_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第七条（节选）　发展地方气象事业所需基本建设投资和有关事业经费、专项经费，按照国务院和省人民政府的规定，列入同级财政预算。
明列依据与办理记录核对
-/
def check_c062fce615cc_7 : Rule :=
  ⟨"发展地方气象事业所需基本建设投资和有关事业经费、专项经费，", .record, .rule, "按照国务院和省人民政府的规定", "列入同级财政预算"⟩
theorem rule_c062fce615cc_7 (e : Evidence) :
    review check_c062fce615cc_7 e = .matched ↔ confirmed check_c062fce615cc_7 e :=
  matched_iff check_c062fce615cc_7 e
example : tests check_c062fce615cc_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第六条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_88ed7bdd31cf_6 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_88ed7bdd31cf_6 (e : Evidence) :
    review check_88ed7bdd31cf_6 e = .matched ↔ confirmed check_88ed7bdd31cf_6 e :=
  matched_iff check_88ed7bdd31cf_6 e
example : tests check_88ed7bdd31cf_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第九条（节选）　滇池保护实行河（湖）长制，河（湖）长的设置、职责和工作机制按照有关规定执行。
明列依据与办理记录核对
-/
def check_d6c95ee6fdca_9 : Rule :=
  ⟨"滇池保护实行河（湖）长制，河（湖）长的设置、职责和工作机制", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_d6c95ee6fdca_9 (e : Evidence) :
    review check_d6c95ee6fdca_9 e = .matched ↔ confirmed check_d6c95ee6fdca_9 e :=
  matched_iff check_d6c95ee6fdca_9 e
example : tests check_d6c95ee6fdca_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十一条（节选）　支流、沟渠管理范围内的违法行为由生态环境、水行政、农业农村等主管部门按照职责分工依法查处。
明列依据与办理记录核对
-/
def check_d6c95ee6fdca_81 : Rule :=
  ⟨"支流、沟渠管理范围内的违法行为由生态环境、水行政、农业农村等主管部门", .record, .division, "按照职责分工", "依法查处"⟩
theorem rule_d6c95ee6fdca_81 (e : Evidence) :
    review check_d6c95ee6fdca_81 e = .matched ↔ confirmed check_d6c95ee6fdca_81 e :=
  matched_iff check_d6c95ee6fdca_81 e
example : tests check_d6c95ee6fdca_81 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第五条（节选）　其他有关部门，按照各自职责做好城市管理的相关工作。
明列依据与办理记录核对
-/
def check_b9e686adc1df_5 : Rule :=
  ⟨"其他有关部门，", .record, .division, "按照各自职责", "做好城市管理的相关工作"⟩
theorem rule_b9e686adc1df_5 (e : Evidence) :
    review check_b9e686adc1df_5 e = .matched ↔ confirmed check_b9e686adc1df_5 e :=
  matched_iff check_b9e686adc1df_5 e
example : tests check_b9e686adc1df_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十五条（节选）　公共信用信息应当依照法律、法规和国家有关规定，通过公开公示、政务共享、授权查询等方式披露。
明列依据与办理记录核对
-/
def check_646339c1cae0_15 : Rule :=
  ⟨"公共信用信息", .duty, .rule, "依照法律、法规和国家有关规定", "通过公开公示、政务共享、授权查询等方式披露"⟩
theorem rule_646339c1cae0_15 (e : Evidence) :
    review check_646339c1cae0_15 e = .matched ↔ confirmed check_646339c1cae0_15 e :=
  matched_iff check_646339c1cae0_15 e
example : tests check_646339c1cae0_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十条（节选）　省、州（市）人民政府统计机构，可以根据需要向下级人民政府统计机构委派统计检查特派员。
明列依据与可选行为核对
-/
def check_db7f0d5d78cf_10 : Rule :=
  ⟨"省、州（市）人民政府统计机构，", .option, .need, "根据需要", "向下级人民政府统计机构委派统计检查特派员"⟩
theorem rule_db7f0d5d78cf_10 (e : Evidence) :
    review check_db7f0d5d78cf_10 e = .matched ↔ confirmed check_db7f0d5d78cf_10 e :=
  matched_iff check_db7f0d5d78cf_10 e
example : tests check_db7f0d5d78cf_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第三十九条（节选）　养老机构的用水、用电、用气按照居民缴费标准执行；
明列依据与办理记录核对
-/
def check_7f478852bd49_39 : Rule :=
  ⟨"养老机构的用水、用电、用气", .record, .standard, "按照居民缴费标准", "执行"⟩
theorem rule_7f478852bd49_39 (e : Evidence) :
    review check_7f478852bd49_39 e = .matched ↔ confirmed check_7f478852bd49_39 e :=
  matched_iff check_7f478852bd49_39 e
example : tests check_7f478852bd49_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第四十五条（节选）　新建城区和新建居住（小）区应当按照每百户20平方米以上的标准配套建设养老服务设施；
明列依据与办理记录核对
-/
def check_7f478852bd49_45 : Rule :=
  ⟨"新建城区和新建居住（小）区", .duty, .standard, "按照每百户20平方米以上的标准", "配套建设养老服务设施"⟩
theorem rule_7f478852bd49_45 (e : Evidence) :
    review check_7f478852bd49_45 e = .matched ↔ confirmed check_7f478852bd49_45 e :=
  matched_iff check_7f478852bd49_45 e
example : tests check_7f478852bd49_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第五条（节选）　其他有关行政主管部门按照职责分工，履行有关节约用水工作职责。
明列依据与办理记录核对
-/
def check_61bb90e5f8bb_5 : Rule :=
  ⟨"其他有关行政主管部门", .record, .division, "按照职责分工", "履行有关节约用水工作职责"⟩
theorem rule_61bb90e5f8bb_5 (e : Evidence) :
    review check_61bb90e5f8bb_5 e = .matched ↔ confirmed check_61bb90e5f8bb_5 e :=
  matched_iff check_61bb90e5f8bb_5 e
example : tests check_61bb90e5f8bb_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十九条（节选）　奖励的具体申报、审核工作由省花卉产业管理机构按照有关规定办理。
明列依据与办理记录核对
-/
def check_a9c82b6ba4c4_29 : Rule :=
  ⟨"奖励的具体申报、审核工作由省花卉产业管理机构", .record, .rule, "按照有关规定", "办理"⟩
theorem rule_a9c82b6ba4c4_29 (e : Evidence) :
    review check_a9c82b6ba4c4_29 e = .matched ↔ confirmed check_a9c82b6ba4c4_29 e :=
  matched_iff check_a9c82b6ba4c4_29 e
example : tests check_a9c82b6ba4c4_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第十七条（节选）　清偿后的剩余财产按照章程规定处理。
明列依据与办理记录核对
-/
def check_a92ef30ec1ab_17 : Rule :=
  ⟨"清偿后的剩余财产", .record, .rule, "按照章程规定", "处理"⟩
theorem rule_a92ef30ec1ab_17 (e : Evidence) :
    review check_a92ef30ec1ab_17 e = .matched ↔ confirmed check_a92ef30ec1ab_17 e :=
  matched_iff check_a92ef30ec1ab_17 e
example : tests check_a92ef30ec1ab_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十二条（节选）　行业协会应当按照国家相关规定，建立健全独立的财务管理和监督制度，
明列依据与办理记录核对
-/
def check_a92ef30ec1ab_32 : Rule :=
  ⟨"行业协会", .duty, .rule, "按照国家相关规定", "建立健全独立的财务管理和监督制度"⟩
theorem rule_a92ef30ec1ab_32 (e : Evidence) :
    review check_a92ef30ec1ab_32 e = .matched ↔ confirmed check_a92ef30ec1ab_32 e :=
  matched_iff check_a92ef30ec1ab_32 e
example : tests check_a92ef30ec1ab_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第十二条（节选）　行政事业性收费收入和支出按规定纳入财政预算管理，
明列依据与办理记录核对
-/
def check_fc47210bdaa4_12 : Rule :=
  ⟨"行政事业性收费收入和支出", .record, .rule, "按规定", "纳入财政预算管理"⟩
theorem rule_fc47210bdaa4_12 (e : Evidence) :
    review check_fc47210bdaa4_12 e = .matched ↔ confirmed check_fc47210bdaa4_12 e :=
  matched_iff check_fc47210bdaa4_12 e
example : tests check_fc47210bdaa4_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十四条（节选）　省人民政府及其有关部门按照职责分工，组织开展赤水河流域建设项目、重要基础设施和产业布局相关规划等对赤水河流域生态系统影响的第三方评估、分析、论证等工作。
明列依据与办理记录核对
-/
def check_b8ffb56a6d1d_14 : Rule :=
  ⟨"省人民政府及其有关部门", .record, .division, "按照职责分工", "组织开展赤水河流域建设项目、重要基础设施和产业布局相关规划等对赤水河流域生态系统影响的第三方评估、分析、论证等工作"⟩
theorem rule_b8ffb56a6d1d_14 (e : Evidence) :
    review check_b8ffb56a6d1d_14 e = .matched ↔ confirmed check_b8ffb56a6d1d_14 e :=
  matched_iff check_b8ffb56a6d1d_14 e
example : tests check_b8ffb56a6d1d_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三十八条（节选）　对历史形成的跨国界村寨的边民，当地县级人民政府可以根据实际情况依法制定特殊的管理措施。
明列依据与可选行为核对
-/
def check_7c834a18e29e_38 : Rule :=
  ⟨"对历史形成的跨国界村寨的边民，当地县级人民政府", .option, .circumstance, "根据实际情况", "依法制定特殊的管理措施"⟩
theorem rule_7c834a18e29e_38 (e : Evidence) :
    review check_7c834a18e29e_38 e = .matched ↔ confirmed check_7c834a18e29e_38 e :=
  matched_iff check_7c834a18e29e_38 e
example : tests check_7c834a18e29e_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十五条（节选）　具体使用办法按省人民政府的有关规定执行。
明列依据与办理记录核对
-/
def check_2ad8874db37a_25 : Rule :=
  ⟨"具体使用办法", .record, .rule, "按省人民政府的有关规定", "执行"⟩
theorem rule_2ad8874db37a_25 (e : Evidence) :
    review check_2ad8874db37a_25 e = .matched ↔ confirmed check_2ad8874db37a_25 e :=
  matched_iff check_2ad8874db37a_25 e
example : tests check_2ad8874db37a_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第九条（节选）　风景名胜区划分为国家级风景名胜区和省级风景名胜区，其申报和设立按照国务院《风景名胜区条例》和本省的有关规定办理。
明列依据与办理记录核对
-/
def check_4527826d65d0_9 : Rule :=
  ⟨"风景名胜区划分为国家级风景名胜区和省级风景名胜区，其申报和设立", .record, .rule, "按照国务院《风景名胜区条例》和本省的有关规定", "办理"⟩
theorem rule_4527826d65d0_9 (e : Evidence) :
    review check_4527826d65d0_9 e = .matched ↔ confirmed check_4527826d65d0_9 e :=
  matched_iff check_4527826d65d0_9 e
example : tests check_4527826d65d0_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
