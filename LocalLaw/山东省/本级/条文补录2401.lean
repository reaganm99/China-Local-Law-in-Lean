import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十二条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_f76d631a3164_12 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_f76d631a3164_12 (e : Evidence) :
    review check_f76d631a3164_12 e = .missing ↔ gap check_f76d631a3164_12 e :=
  gap_iff check_f76d631a3164_12 e
example : tests check_f76d631a3164_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十二条（节选）　招聘简章应当载明用人单位基本情况、岗位名称、招用人数、工作内容、工作地点、录用条件、用工类型、劳动报酬、社会保险和福利、劳动保护和职业危害等。
登记备案要求
-/
def check_f5bceec54f28_32 : Rule := ⟨"招聘简章", none, "", none, .register, "载明", "用人单位基本情况、岗位名称、招用人数、工作内容、工作地点、录用条件、用工类型、劳动报酬、社会保险和福利、劳动保护和职业危害等"⟩
theorem rule_f5bceec54f28_32 (e : Evidence) :
    review check_f5bceec54f28_32 e = .missing ↔ gap check_f5bceec54f28_32 e :=
  gap_iff check_f5bceec54f28_32 e
example : tests check_f5bceec54f28_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第四条（节选）　立法听证会应当公开举行，
公示公开要求
-/
def check_a853768c455c_4 : Rule := ⟨"立法听证会", none, "", none, .publish, "公开", "举行"⟩
theorem rule_a853768c455c_4 (e : Evidence) :
    review check_a853768c455c_4 e = .missing ↔ gap check_a853768c455c_4 e :=
  gap_iff check_a853768c455c_4 e
example : tests check_a853768c455c_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十八条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_54d1c01650ec_18 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_54d1c01650ec_18 (e : Evidence) :
    review check_54d1c01650ec_18 e = .missing ↔ gap check_54d1c01650ec_18 e :=
  gap_iff check_54d1c01650ec_18 e
example : tests check_54d1c01650ec_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十六条（节选）　对当事人无异议的事实、证据应当记录在卷；
登记备案要求
-/
def check_ad20becafe1b_26 : Rule := ⟨"对当事人无异议的事实、证据", none, "", none, .register, "记录", "在卷"⟩
theorem rule_ad20becafe1b_26 (e : Evidence) :
    review check_ad20becafe1b_26 e = .missing ↔ gap check_ad20becafe1b_26 e :=
  gap_iff check_ad20becafe1b_26 e
example : tests check_ad20becafe1b_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第三十九条（节选）　县级以上监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的，应当抄送接受规范性文件备案的人民代表大会常务委员会。
报告报送要求
-/
def check_3e603cd6703c_39 : Rule := ⟨"县级以上监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的，", none, "", none, .report, "抄送", "接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_3e603cd6703c_39 (e : Evidence) :
    review check_3e603cd6703c_39 e = .missing ↔ gap check_3e603cd6703c_39 e :=
  gap_iff check_3e603cd6703c_39 e
example : tests check_3e603cd6703c_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六十七条（节选）　约谈以及整改情况应当向社会公开。
公示公开要求
-/
def check_3bab600ae07f_67 : Rule := ⟨"约谈以及整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3bab600ae07f_67 (e : Evidence) :
    review check_3bab600ae07f_67 e = .missing ↔ gap check_3bab600ae07f_67 e :=
  gap_iff check_3bab600ae07f_67 e
example : tests check_3bab600ae07f_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六十八条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_3bab600ae07f_68 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3bab600ae07f_68 (e : Evidence) :
    review check_3bab600ae07f_68 e = .missing ↔ gap check_3bab600ae07f_68 e :=
  gap_iff check_3bab600ae07f_68 e
example : tests check_3bab600ae07f_68 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十七条（节选）　建设项目选址意见书应当载明建设项目依据、选址位置、用地规模和建设规模，
登记备案要求
-/
def check_7633544400d9_37 : Rule := ⟨"建设项目选址意见书", none, "", none, .register, "载明", "建设项目依据、选址位置、用地规模和建设规模"⟩
theorem rule_7633544400d9_37 (e : Evidence) :
    review check_7633544400d9_37 e = .missing ↔ gap check_7633544400d9_37 e :=
  gap_iff check_7633544400d9_37 e
example : tests check_7633544400d9_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十一条（节选）　建设用地规划许可证应当载明建设用地的位置、范围、面积、用地性质、建设规模等，
登记备案要求
-/
def check_7633544400d9_41 : Rule := ⟨"建设用地规划许可证", none, "", none, .register, "载明", "建设用地的位置、范围、面积、用地性质、建设规模等"⟩
theorem rule_7633544400d9_41 (e : Evidence) :
    review check_7633544400d9_41 e = .missing ↔ gap check_7633544400d9_41 e :=
  gap_iff check_7633544400d9_41 e
example : tests check_7633544400d9_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十九条（节选）　建设工程规划许可证应当载明建设项目位置、建设规模和使用功能等内容，
登记备案要求
-/
def check_7633544400d9_49 : Rule := ⟨"建设工程规划许可证", none, "", none, .register, "载明", "建设项目位置、建设规模和使用功能等内容"⟩
theorem rule_7633544400d9_49 (e : Evidence) :
    review check_7633544400d9_49 e = .missing ↔ gap check_7633544400d9_49 e :=
  gap_iff check_7633544400d9_49 e
example : tests check_7633544400d9_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十一条（节选）　挂牌督办情况应当向社会公开。
公示公开要求
-/
def check_3a96df763123_21 : Rule := ⟨"挂牌督办情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_3a96df763123_21 (e : Evidence) :
    review check_3a96df763123_21 e = .missing ↔ gap check_3a96df763123_21 e :=
  gap_iff check_3a96df763123_21 e
example : tests check_3a96df763123_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十二条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_7c497a7af6eb_32 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_7c497a7af6eb_32 (e : Evidence) :
    review check_7c497a7af6eb_32 e = .missing ↔ gap check_7c497a7af6eb_32 e :=
  gap_iff check_7c497a7af6eb_32 e
example : tests check_7c497a7af6eb_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十五条（节选）　经主席团通过的代表议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_23bea56af515_15 : Rule := ⟨"经主席团通过的代表议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_23bea56af515_15 (e : Evidence) :
    review check_23bea56af515_15 e = .missing ↔ gap check_23bea56af515_15 e :=
  gap_iff check_23bea56af515_15 e
example : tests check_23bea56af515_15 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十二条（节选）　涉及面广、处理难度大的建议、批评和意见，经交办机关同意，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_23bea56af515_52 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，经交办机关同意，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_23bea56af515_52 (e : Evidence) :
    review check_23bea56af515_52 e = .missing ↔ gap check_23bea56af515_52 e :=
  gap_iff check_23bea56af515_52 e
example : tests check_23bea56af515_52 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十二条（节选）　土地整理方案应当报省人民政府土地行政主管部门备案。
登记备案要求
-/
def check_feb9c044a4c4_22 : Rule := ⟨"土地整理方案", none, "报省人民政府土地行政主管部门", none, .register, "备案", ""⟩
theorem rule_feb9c044a4c4_22 (e : Evidence) :
    review check_feb9c044a4c4_22 e = .missing ↔ gap check_feb9c044a4c4_22 e :=
  gap_iff check_feb9c044a4c4_22 e
example : tests check_feb9c044a4c4_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十三条（节选）　矿山企业每年必须向管理矿山企业的主管部门和劳动行政主管部门报告安全技术措施经费的提取、积累、使用情况。
报告报送要求
-/
def check_79f283f17670_23 : Rule := ⟨"矿山企业每年", none, "向管理矿山企业的主管部门和劳动行政主管部门", none, .report, "报告", "安全技术措施经费的提取、积累、使用情况"⟩
theorem rule_79f283f17670_23 (e : Evidence) :
    review check_79f283f17670_23 e = .missing ↔ gap check_79f283f17670_23 e :=
  gap_iff check_79f283f17670_23 e
example : tests check_79f283f17670_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第五条（节选）　经人民政府批准的防洪规划，应当报上一级人民政府水行政主管部门备案。
登记备案要求
-/
def check_765f52c60101_5 : Rule := ⟨"经人民政府批准的防洪规划，", none, "报上一级人民政府水行政主管部门", none, .register, "备案", ""⟩
theorem rule_765f52c60101_5 (e : Evidence) :
    review check_765f52c60101_5 e = .missing ↔ gap check_765f52c60101_5 e :=
  gap_iff check_765f52c60101_5 e
example : tests check_765f52c60101_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十四条（节选）　档案行政管理部门应当对单位从事档案工作的机构、库房设备、档案藏量以及其他应予登记备案的事项进行登记备案。
登记备案要求
-/
def check_053f8eff7652_14 : Rule := ⟨"档案行政管理部门", none, "对单位从事档案工作的机构、库房设备、档案藏量以及其他应予登记备案的事项进行登记", none, .register, "备案", ""⟩
theorem rule_053f8eff7652_14 (e : Evidence) :
    review check_053f8eff7652_14 e = .missing ↔ gap check_053f8eff7652_14 e :=
  gap_iff check_053f8eff7652_14 e
example : tests check_053f8eff7652_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五十七条（节选）　残疾人联合会应当公开热线电话等问题反映和受理渠道，
公示公开要求
-/
def check_3fb46c567450_57 : Rule := ⟨"残疾人联合会", none, "", none, .publish, "公开", "热线电话等问题反映和受理渠道"⟩
theorem rule_3fb46c567450_57 (e : Evidence) :
    review check_3fb46c567450_57 e = .missing ↔ gap check_3fb46c567450_57 e :=
  gap_iff check_3fb46c567450_57 e
example : tests check_3fb46c567450_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十二条（节选）　限期达标方案应当报上一级人民政府备案。
登记备案要求
-/
def check_8979e7549857_12 : Rule := ⟨"限期达标方案", none, "报上一级人民政府", none, .register, "备案", ""⟩
theorem rule_8979e7549857_12 (e : Evidence) :
    review check_8979e7549857_12 e = .missing ↔ gap check_8979e7549857_12 e :=
  gap_iff check_8979e7549857_12 e
example : tests check_8979e7549857_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第七条（节选）　设区的市、县（市）海洋功能区划应当报国家海洋行政主管部门备案。
登记备案要求
-/
def check_26f07fd0c6c7_7 : Rule := ⟨"设区的市、县（市）海洋功能区划", none, "报国家海洋行政主管部门", none, .register, "备案", ""⟩
theorem rule_26f07fd0c6c7_7 (e : Evidence) :
    review check_26f07fd0c6c7_7 e = .missing ↔ gap check_26f07fd0c6c7_7 e :=
  gap_iff check_26f07fd0c6c7_7 e
example : tests check_26f07fd0c6c7_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十六条（节选）　湿地名录应当载明湿地的名称、地理位置、面积、范围、保护级别、类型以及保护内容、标准、责任单位等事项。
登记备案要求
-/
def check_e416b85a7b66_16 : Rule := ⟨"湿地名录", none, "", none, .register, "载明", "湿地的名称、地理位置、面积、范围、保护级别、类型以及保护内容、标准、责任单位等事项"⟩
theorem rule_e416b85a7b66_16 (e : Evidence) :
    review check_e416b85a7b66_16 e = .missing ↔ gap check_e416b85a7b66_16 e :=
  gap_iff check_e416b85a7b66_16 e
example : tests check_e416b85a7b66_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十七条（节选）　业主长期空置物业时，应当告知物业服务人，
通知告知要求
-/
def check_4a45af942e52_67 : Rule := ⟨"业主长期空置物业时，", none, "", none, .notify, "告知", "物业服务人"⟩
theorem rule_4a45af942e52_67 (e : Evidence) :
    review check_4a45af942e52_67 e = .missing ↔ gap check_4a45af942e52_67 e :=
  gap_iff check_4a45af942e52_67 e
example : tests check_4a45af942e52_67 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十五条（节选）　审计结果应当向省人大常委会报告。
报告报送要求
-/
def check_effea198ecce_25 : Rule := ⟨"审计结果", none, "向省人大常委会", none, .report, "报告", ""⟩
theorem rule_effea198ecce_25 (e : Evidence) :
    review check_effea198ecce_25 e = .missing ↔ gap check_effea198ecce_25 e :=
  gap_iff check_effea198ecce_25 e
example : tests check_effea198ecce_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十八条（节选）　黄河汛情和预警信息，应当按照国家规定统一、及时发布。
公示公开要求
-/
def check_cf0311615987_38 : Rule := ⟨"黄河汛情和预警信息，", none, "按照国家规定统一、", some "及时", .publish, "发布", ""⟩
theorem rule_cf0311615987_38 (e : Evidence) :
    review check_cf0311615987_38 e = .missing ↔ gap check_cf0311615987_38 e :=
  gap_iff check_cf0311615987_38 e
example : tests check_cf0311615987_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
