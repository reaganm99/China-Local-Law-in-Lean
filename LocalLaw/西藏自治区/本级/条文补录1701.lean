import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第十八条（节选）　各级人民政府应当加强农牧区环境监管和治理，
加强工作
-/
def check_6de1e1ec983d_18 : Rule := ⟨"各级人民政府", .strengthen, "农牧区环境监管和治理"⟩
theorem rule_6de1e1ec983d_18 (e : Evidence) :
    review check_6de1e1ec983d_18 e = .missing ↔ gap check_6de1e1ec983d_18 e :=
  gap_iff check_6de1e1ec983d_18 e
example : tests check_6de1e1ec983d_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十二条（节选）　各级人民政府应当加强农牧业面源污染综合防治，
加强工作
-/
def check_6de1e1ec983d_22 : Rule := ⟨"各级人民政府", .strengthen, "农牧业面源污染综合防治"⟩
theorem rule_6de1e1ec983d_22 (e : Evidence) :
    review check_6de1e1ec983d_22 e = .missing ↔ gap check_6de1e1ec983d_22 e :=
  gap_iff check_6de1e1ec983d_22 e
example : tests check_6de1e1ec983d_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第十三条（节选）　人力资源社会保障行政部门应当加强人力资源服务产业园管理，
加强工作
-/
def check_be873c80843f_13 : Rule := ⟨"人力资源社会保障行政部门", .strengthen, "人力资源服务产业园管理"⟩
theorem rule_be873c80843f_13 (e : Evidence) :
    review check_be873c80843f_13 e = .missing ↔ gap check_be873c80843f_13 e :=
  gap_iff check_be873c80843f_13 e
example : tests check_be873c80843f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第十六条（节选）　县级以上人民政府应当加强人力资源服务业人才队伍建设，
加强工作
-/
def check_be873c80843f_16 : Rule := ⟨"县级以上人民政府", .strengthen, "人力资源服务业人才队伍建设"⟩
theorem rule_be873c80843f_16 (e : Evidence) :
    review check_be873c80843f_16 e = .missing ↔ gap check_be873c80843f_16 e :=
  gap_iff check_be873c80843f_16 e
example : tests check_be873c80843f_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十八条（节选）　自治区人大常委会应当加强对代表建议、批评和意见办理工作的综合协调，
加强工作
-/
def check_845ea936d5af_18 : Rule := ⟨"自治区人大常委会", .strengthen, "对代表建议、批评和意见办理工作的综合协调"⟩
theorem rule_845ea936d5af_18 (e : Evidence) :
    review check_845ea936d5af_18 e = .missing ↔ gap check_845ea936d5af_18 e :=
  gap_iff check_845ea936d5af_18 e
example : tests check_845ea936d5af_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第八条（节选）　各级人民政府、有关部门应当组织开展冰川保护宣传教育活动，
组织开展活动
-/
def check_3f3efb4dc3c9_8 : Rule := ⟨"各级人民政府、有关部门", .organizeConduct, "冰川保护宣传教育活动"⟩
theorem rule_3f3efb4dc3c9_8 (e : Evidence) :
    review check_3f3efb4dc3c9_8 e = .missing ↔ gap check_3f3efb4dc3c9_8 e :=
  gap_iff check_3f3efb4dc3c9_8 e
example : tests check_3f3efb4dc3c9_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十二条（节选）　应急管理部门应当加强对本行政区域内安全生产中介机构提供中介服务的监督管理。
加强工作
-/
def check_c565314c7ae0_42 : Rule := ⟨"应急管理部门", .strengthen, "对本行政区域内安全生产中介机构提供中介服务的监督管理"⟩
theorem rule_c565314c7ae0_42 (e : Evidence) :
    review check_c565314c7ae0_42 e = .missing ↔ gap check_c565314c7ae0_42 e :=
  gap_iff check_c565314c7ae0_42 e
example : tests check_c565314c7ae0_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第四条（节选）　各级人民政府应当加强教师的思想政治教育，
加强工作
-/
def check_6ebbc5830e5a_4 : Rule := ⟨"各级人民政府", .strengthen, "教师的思想政治教育"⟩
theorem rule_6ebbc5830e5a_4 (e : Evidence) :
    review check_6ebbc5830e5a_4 e = .missing ↔ gap check_6ebbc5830e5a_4 e :=
  gap_iff check_6ebbc5830e5a_4 e
example : tests check_6ebbc5830e5a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十四条（节选）　县级以上人民政府水行政主管部门应当加强对水工程建设、取排水、节约用水、水量分配方案和调度计划执行等情况的监督检查，
加强工作
-/
def check_2a384ddce6c1_44 : Rule := ⟨"县级以上人民政府水行政主管部门", .strengthen, "对水工程建设、取排水、节约用水、水量分配方案和调度计划执行等情况的监督检查"⟩
theorem rule_2a384ddce6c1_44 (e : Evidence) :
    review check_2a384ddce6c1_44 e = .missing ↔ gap check_2a384ddce6c1_44 e :=
  gap_iff check_2a384ddce6c1_44 e
example : tests check_2a384ddce6c1_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十四条（节选）　县级以上人民政府应当组织发展改革、住房城乡建设、交通运输、水行政、应急管理、气象、地震等有关部门，
组织活动
-/
def check_ded72bf6e466_34 : Rule := ⟨"县级以上人民政府", .organize, "发展改革、住房城乡建设、交通运输、水行政、应急管理、气象、地震等有关部门"⟩
theorem rule_ded72bf6e466_34 (e : Evidence) :
    review check_ded72bf6e466_34 e = .missing ↔ gap check_ded72bf6e466_34 e :=
  gap_iff check_ded72bf6e466_34 e
example : tests check_ded72bf6e466_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十八条（节选）　县级以上人民政府应当组织发展改革、自然资源、生态环境、应急管理、林业草原、气象等有关部门，
组织活动
-/
def check_ded72bf6e466_38 : Rule := ⟨"县级以上人民政府", .organize, "发展改革、自然资源、生态环境、应急管理、林业草原、气象等有关部门"⟩
theorem rule_ded72bf6e466_38 (e : Evidence) :
    review check_ded72bf6e466_38 e = .missing ↔ gap check_ded72bf6e466_38 e :=
  gap_iff check_ded72bf6e466_38 e
example : tests check_ded72bf6e466_38 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十二条（节选）　宗教活动场所管理组织必须加强对宗教事务管理法律法规和政策的宣传，
加强工作
-/
def check_80f33d97f99c_42 : Rule := ⟨"宗教活动场所管理组织", .strengthen, "对宗教事务管理法律法规和政策的宣传"⟩
theorem rule_80f33d97f99c_42 (e : Evidence) :
    review check_80f33d97f99c_42 e = .missing ↔ gap check_80f33d97f99c_42 e :=
  gap_iff check_80f33d97f99c_42 e
example : tests check_80f33d97f99c_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十一条（节选）　民政部门应当加强基层政权和群众性自治组织建设；
加强工作
-/
def check_80f33d97f99c_51 : Rule := ⟨"民政部门", .strengthen, "基层政权和群众性自治组织建设"⟩
theorem rule_80f33d97f99c_51 (e : Evidence) :
    review check_80f33d97f99c_51 e = .missing ↔ gap check_80f33d97f99c_51 e :=
  gap_iff check_80f33d97f99c_51 e
example : tests check_80f33d97f99c_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第五十三条（节选）　各行业主管部门必须加强对企业严格遵守安全生产法律法规的监督，
加强工作
-/
def check_80f33d97f99c_53 : Rule := ⟨"各行业主管部门", .strengthen, "对企业严格遵守安全生产法律法规的监督"⟩
theorem rule_80f33d97f99c_53 (e : Evidence) :
    review check_80f33d97f99c_53 e = .missing ↔ gap check_80f33d97f99c_53 e :=
  gap_iff check_80f33d97f99c_53 e
example : tests check_80f33d97f99c_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十七条（节选）　相关部门应当加强对志愿人员的组织、指导和培训。
加强工作
-/
def check_80f33d97f99c_67 : Rule := ⟨"相关部门", .strengthen, "对志愿人员的组织、指导和培训"⟩
theorem rule_80f33d97f99c_67 (e : Evidence) :
    review check_80f33d97f99c_67 e = .missing ↔ gap check_80f33d97f99c_67 e :=
  gap_iff check_80f33d97f99c_67 e
example : tests check_80f33d97f99c_67 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十条（节选）　教育督导机构应当加强对督学实施教育督导活动的管理，
加强工作
-/
def check_23ef6a56e9fa_10 : Rule := ⟨"教育督导机构", .strengthen, "对督学实施教育督导活动的管理"⟩
theorem rule_23ef6a56e9fa_10 (e : Evidence) :
    review check_23ef6a56e9fa_10 e = .missing ↔ gap check_23ef6a56e9fa_10 e :=
  gap_iff check_23ef6a56e9fa_10 e
example : tests check_23ef6a56e9fa_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十四条（节选）　高等院校、科研院所、学术团体等教育科研机构应当加强民族团结进步理论、制度、实践和文化的研究，
加强工作
-/
def check_a8e2555458c8_24 : Rule := ⟨"高等院校、科研院所、学术团体等教育科研机构", .strengthen, "民族团结进步理论、制度、实践和文化的研究"⟩
theorem rule_a8e2555458c8_24 (e : Evidence) :
    review check_a8e2555458c8_24 e = .missing ↔ gap check_a8e2555458c8_24 e :=
  gap_iff check_a8e2555458c8_24 e
example : tests check_a8e2555458c8_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十三条（节选）　无线电管理机构和民航管理机构应当加强对民用机场电磁环境保护区域及其航路的无线电监测。
加强工作
-/
def check_655d09f74285_53 : Rule := ⟨"无线电管理机构和民航管理机构", .strengthen, "对民用机场电磁环境保护区域及其航路的无线电监测"⟩
theorem rule_655d09f74285_53 (e : Evidence) :
    review check_655d09f74285_53 e = .missing ↔ gap check_655d09f74285_53 e :=
  gap_iff check_655d09f74285_53 e
example : tests check_655d09f74285_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十四条（节选）　无线电管理机构和民航管理机构应当加强对无线电发射设备以及其他产生无线电电波辐射设施设备的监测检查。
加强工作
-/
def check_655d09f74285_54 : Rule := ⟨"无线电管理机构和民航管理机构", .strengthen, "对无线电发射设备以及其他产生无线电电波辐射设施设备的监测检查"⟩
theorem rule_655d09f74285_54 (e : Evidence) :
    review check_655d09f74285_54 e = .missing ↔ gap check_655d09f74285_54 e :=
  gap_iff check_655d09f74285_54 e
example : tests check_655d09f74285_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十条（节选）　发展和改革、市场监督管理、经济和信息化、生态环境、应急管理、商务、税务、金融监督管理等部门应当开展涉企法治宣传教育活动，
开展活动
-/
def check_ea614c42eb4b_30 : Rule := ⟨"发展和改革、市场监督管理、经济和信息化、生态环境、应急管理、商务、税务、金融监督管理等部门", .conduct, "涉企法治宣传教育活动"⟩
theorem rule_ea614c42eb4b_30 (e : Evidence) :
    review check_ea614c42eb4b_30 e = .missing ↔ gap check_ea614c42eb4b_30 e :=
  gap_iff check_ea614c42eb4b_30 e
example : tests check_ea614c42eb4b_30 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第六条（节选）　各级人民政府以及林业草原、自然资源、生态环境、住房城乡建设、水行政、农业农村、教育等有关部门应当加强湿地保护法律法规和湿地保护知识宣传普及工作，
加强工作
-/
def check_78fb7a790ec8_6 : Rule := ⟨"各级人民政府以及林业草原、自然资源、生态环境、住房城乡建设、水行政、农业农村、教育等有关部门", .strengthen, "湿地保护法律法规和湿地保护知识宣传普及工作"⟩
theorem rule_78fb7a790ec8_6 (e : Evidence) :
    review check_78fb7a790ec8_6 e = .missing ↔ gap check_78fb7a790ec8_6 e :=
  gap_iff check_78fb7a790ec8_6 e
example : tests check_78fb7a790ec8_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十三条（节选）　各级人民政府、水行政主管部门应当加强对河流、湖泊范围内湿地的管理和保护，
加强工作
-/
def check_78fb7a790ec8_23 : Rule := ⟨"各级人民政府、水行政主管部门", .strengthen, "对河流、湖泊范围内湿地的管理和保护"⟩
theorem rule_78fb7a790ec8_23 (e : Evidence) :
    review check_78fb7a790ec8_23 e = .missing ↔ gap check_78fb7a790ec8_23 e :=
  gap_iff check_78fb7a790ec8_23 e
example : tests check_78fb7a790ec8_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十五条（节选）　自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构、自治区人民政府及其有关部门、人民团体、社会组织应当组织实施立法规划、立法计划。
组织实施事项
-/
def check_53969ad9ee78_15 : Rule := ⟨"自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构、自治区人民政府及其有关部门、人民团体、社会组织", .organizeImplement, "立法规划、立法计划"⟩
theorem rule_53969ad9ee78_15 (e : Evidence) :
    review check_53969ad9ee78_15 e = .missing ↔ gap check_53969ad9ee78_15 e :=
  gap_iff check_53969ad9ee78_15 e
example : tests check_53969ad9ee78_15 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十九条（节选）　通讯群组、论坛社区版块的建立者、管理者应当加强对其成员发布信息的管理，
加强工作
-/
def check_40f5add89353_19 : Rule := ⟨"通讯群组、论坛社区版块的建立者、管理者", .strengthen, "对其成员发布信息的管理"⟩
theorem rule_40f5add89353_19 (e : Evidence) :
    review check_40f5add89353_19 e = .missing ↔ gap check_40f5add89353_19 e :=
  gap_iff check_40f5add89353_19 e
example : tests check_40f5add89353_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第四十五条（节选）　药品上市许可持有人、药品生产企业、药品经营企业和医疗机构应当加强对变质、被污染、超过有效期、其他不符合药品标准的假药、劣药的管理，
加强工作
-/
def check_bcd8c72adc58_45 : Rule := ⟨"药品上市许可持有人、药品生产企业、药品经营企业和医疗机构", .strengthen, "对变质、被污染、超过有效期、其他不符合药品标准的假药、劣药的管理"⟩
theorem rule_bcd8c72adc58_45 (e : Evidence) :
    review check_bcd8c72adc58_45 e = .missing ↔ gap check_bcd8c72adc58_45 e :=
  gap_iff check_bcd8c72adc58_45 e
example : tests check_bcd8c72adc58_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十条（节选）　道路运输经营者应当加强对道路运输经营车辆的维护、技术管理，
加强工作
-/
def check_0ee86020247a_10 : Rule := ⟨"道路运输经营者", .strengthen, "对道路运输经营车辆的维护、技术管理"⟩
theorem rule_0ee86020247a_10 (e : Evidence) :
    review check_0ee86020247a_10 e = .missing ↔ gap check_0ee86020247a_10 e :=
  gap_iff check_0ee86020247a_10 e
example : tests check_0ee86020247a_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十二条（节选）　汽车租赁经营者应当加强租赁车辆管理，
加强工作
-/
def check_0ee86020247a_52 : Rule := ⟨"汽车租赁经营者", .strengthen, "租赁车辆管理"⟩
theorem rule_0ee86020247a_52 (e : Evidence) :
    review check_0ee86020247a_52 e = .missing ↔ gap check_0ee86020247a_52 e :=
  gap_iff check_0ee86020247a_52 e
example : tests check_0ee86020247a_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
