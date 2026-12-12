import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第十二条（节选）　旗县级以上人民政府应当加强基础教育人才队伍建设，
加强工作
-/
def check_1ae0a7d47f2d_12 : Rule := ⟨"旗县级以上人民政府", .strengthen, "基础教育人才队伍建设"⟩
theorem rule_1ae0a7d47f2d_12 (e : Evidence) :
    review check_1ae0a7d47f2d_12 e = .missing ↔ gap check_1ae0a7d47f2d_12 e :=
  gap_iff check_1ae0a7d47f2d_12 e
example : tests check_1ae0a7d47f2d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十六条（节选）　常务委员会代表工作委员会应当加强代表履职学习培训和交流；
加强工作
-/
def check_6e1a6b7767d7_36 : Rule := ⟨"常务委员会代表工作委员会", .strengthen, "代表履职学习培训和交流"⟩
theorem rule_6e1a6b7767d7_36 (e : Evidence) :
    review check_6e1a6b7767d7_36 e = .missing ↔ gap check_6e1a6b7767d7_36 e :=
  gap_iff check_6e1a6b7767d7_36 e
example : tests check_6e1a6b7767d7_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第三十一条（节选）　旗县级以上人民政府及其发展改革、商务等部门应当加强边境地区营商环境建设，
加强工作
-/
def check_03e33d7493e5_31 : Rule := ⟨"旗县级以上人民政府及其发展改革、商务等部门", .strengthen, "边境地区营商环境建设"⟩
theorem rule_03e33d7493e5_31 (e : Evidence) :
    review check_03e33d7493e5_31 e = .missing ↔ gap check_03e33d7493e5_31 e :=
  gap_iff check_03e33d7493e5_31 e
example : tests check_03e33d7493e5_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十五条（节选）　人力资源社会保障行政部门、相关行业工程建设主管部门和其他有关部门应当加强对人工费用管理和按时足额拨付情况的监督。
加强工作
-/
def check_fc13c1e6f29c_15 : Rule := ⟨"人力资源社会保障行政部门、相关行业工程建设主管部门和其他有关部门", .strengthen, "对人工费用管理和按时足额拨付情况的监督"⟩
theorem rule_fc13c1e6f29c_15 (e : Evidence) :
    review check_fc13c1e6f29c_15 e = .missing ↔ gap check_fc13c1e6f29c_15 e :=
  gap_iff check_fc13c1e6f29c_15 e
example : tests check_fc13c1e6f29c_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十四条（节选）　旗县级以上人民政府人力资源社会保障行政部门、相关行业主管部门和其他有关部门应当加强对工程建设、住宿餐饮、加工制造、批发零售、居民服务等行业领域农民工工资支付工作情况的监督检查，
加强工作
-/
def check_fc13c1e6f29c_34 : Rule := ⟨"旗县级以上人民政府人力资源社会保障行政部门、相关行业主管部门和其他有关部门", .strengthen, "对工程建设、住宿餐饮、加工制造、批发零售、居民服务等行业领域农民工工资支付工作情况的监督检查"⟩
theorem rule_fc13c1e6f29c_34 (e : Evidence) :
    review check_fc13c1e6f29c_34 e = .missing ↔ gap check_fc13c1e6f29c_34 e :=
  gap_iff check_fc13c1e6f29c_34 e
example : tests check_fc13c1e6f29c_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第六条（节选）　盟行政公署、设区的市人民政府应当加强本行政区域社会信用信息平台建设，
加强工作
-/
def check_d3c87271b1e8_6 : Rule := ⟨"盟行政公署、设区的市人民政府", .strengthen, "本行政区域社会信用信息平台建设"⟩
theorem rule_d3c87271b1e8_6 (e : Evidence) :
    review check_d3c87271b1e8_6 e = .missing ↔ gap check_d3c87271b1e8_6 e :=
  gap_iff check_d3c87271b1e8_6 e
example : tests check_d3c87271b1e8_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十八条（节选）　施工单位应当加强施工过程质量控制，
加强工作
-/
def check_a1c634755d37_28 : Rule := ⟨"施工单位", .strengthen, "施工过程质量控制"⟩
theorem rule_a1c634755d37_28 (e : Evidence) :
    review check_a1c634755d37_28 e = .missing ↔ gap check_a1c634755d37_28 e :=
  gap_iff check_a1c634755d37_28 e
example : tests check_a1c634755d37_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第二十二条（节选）　备案审查工作机构、相关机构应当加强沟通协作，
加强工作
-/
def check_db7642a8880c_22 : Rule := ⟨"备案审查工作机构、相关机构", .strengthen, "沟通协作"⟩
theorem rule_db7642a8880c_22 (e : Evidence) :
    review check_db7642a8880c_22 e = .missing ↔ gap check_db7642a8880c_22 e :=
  gap_iff check_db7642a8880c_22 e
example : tests check_db7642a8880c_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十条（节选）　备案审查工作机构、相关机构应当加强调查研究，
加强工作
-/
def check_db7642a8880c_30 : Rule := ⟨"备案审查工作机构、相关机构", .strengthen, "调查研究"⟩
theorem rule_db7642a8880c_30 (e : Evidence) :
    review check_db7642a8880c_30 e = .missing ↔ gap check_db7642a8880c_30 e :=
  gap_iff check_db7642a8880c_30 e
example : tests check_db7642a8880c_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十五条（节选）　生态环境等部门应当加强对噪声敏感建筑物周边等重点区域噪声排放情况的调查、监测。
加强工作
-/
def check_66d365ca3cf3_35 : Rule := ⟨"生态环境等部门", .strengthen, "对噪声敏感建筑物周边等重点区域噪声排放情况的调查、监测"⟩
theorem rule_66d365ca3cf3_35 (e : Evidence) :
    review check_66d365ca3cf3_35 e = .missing ↔ gap check_66d365ca3cf3_35 e :=
  gap_iff check_66d365ca3cf3_35 e
example : tests check_66d365ca3cf3_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十二条（节选）　自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门应当加强涉重金属行业企业的环境管理，
加强工作
-/
def check_36263f3e8730_42 : Rule := ⟨"自治区人民政府、盟行政公署、设区的市人民政府生态环境主管部门", .strengthen, "涉重金属行业企业的环境管理"⟩
theorem rule_36263f3e8730_42 (e : Evidence) :
    review check_36263f3e8730_42 e = .missing ↔ gap check_36263f3e8730_42 e :=
  gap_iff check_36263f3e8730_42 e
example : tests check_36263f3e8730_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十八条（节选）　旗县级以上人民政府应当加强国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设；
加强工作
-/
def check_12c85ed2d521_38 : Rule := ⟨"旗县级以上人民政府", .strengthen, "国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设"⟩
theorem rule_12c85ed2d521_38 (e : Evidence) :
    review check_12c85ed2d521_38 e = .missing ↔ gap check_12c85ed2d521_38 e :=
  gap_iff check_12c85ed2d521_38 e
example : tests check_12c85ed2d521_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十六条（节选）　矿山企业应当加强对废物贮存设施和废弃矿场的管理，
加强工作
-/
def check_9e57b1f6a8cd_16 : Rule := ⟨"矿山企业", .strengthen, "对废物贮存设施和废弃矿场的管理"⟩
theorem rule_9e57b1f6a8cd_16 (e : Evidence) :
    review check_9e57b1f6a8cd_16 e = .missing ↔ gap check_9e57b1f6a8cd_16 e :=
  gap_iff check_9e57b1f6a8cd_16 e
example : tests check_9e57b1f6a8cd_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十七条（节选）　尾矿库运营、管理单位应当加强尾矿库的安全管理，
加强工作
-/
def check_9e57b1f6a8cd_17 : Rule := ⟨"尾矿库运营、管理单位", .strengthen, "尾矿库的安全管理"⟩
theorem rule_9e57b1f6a8cd_17 (e : Evidence) :
    review check_9e57b1f6a8cd_17 e = .missing ↔ gap check_9e57b1f6a8cd_17 e :=
  gap_iff check_9e57b1f6a8cd_17 e
example : tests check_9e57b1f6a8cd_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十五条（节选）　生态环境主管部门应当加强畜禽养殖污染防治的统一监督管理，
加强工作
-/
def check_9e57b1f6a8cd_25 : Rule := ⟨"生态环境主管部门", .strengthen, "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_9e57b1f6a8cd_25 (e : Evidence) :
    review check_9e57b1f6a8cd_25 e = .missing ↔ gap check_9e57b1f6a8cd_25 e :=
  gap_iff check_9e57b1f6a8cd_25 e
example : tests check_9e57b1f6a8cd_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十九条（节选）　旗县级以上人民政府农牧、商务、市场监督管理等行政主管部门应当加强对果蔬生产基地、农贸市场、标准化菜市场和超市的管理，
加强工作
-/
def check_e14b1fca1121_19 : Rule := ⟨"旗县级以上人民政府农牧、商务、市场监督管理等行政主管部门", .strengthen, "对果蔬生产基地、农贸市场、标准化菜市场和超市的管理"⟩
theorem rule_e14b1fca1121_19 (e : Evidence) :
    review check_e14b1fca1121_19 e = .missing ↔ gap check_e14b1fca1121_19 e :=
  gap_iff check_e14b1fca1121_19 e
example : tests check_e14b1fca1121_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十条（节选）　保护区所在地旗县级以上人民政府及其有关部门、保护区管理机构应当组织开展多种形式的保护区保护宣传教育活动。
组织开展活动
-/
def check_f312c8f03281_10 : Rule := ⟨"保护区所在地旗县级以上人民政府及其有关部门、保护区管理机构", .organizeConduct, "多种形式的保护区保护宣传教育活动"⟩
theorem rule_f312c8f03281_10 (e : Evidence) :
    review check_f312c8f03281_10 e = .missing ↔ gap check_f312c8f03281_10 e :=
  gap_iff check_f312c8f03281_10 e
example : tests check_f312c8f03281_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第四十四条（节选）　旗县级以上人民政府市场监督管理、农牧等部门应当加强乳品生产加工、储存运输、经营销售等环节的质量安全监管和抽检监测，
加强工作
-/
def check_2c16d4a8301a_44 : Rule := ⟨"旗县级以上人民政府市场监督管理、农牧等部门", .strengthen, "乳品生产加工、储存运输、经营销售等环节的质量安全监管和抽检监测"⟩
theorem rule_2c16d4a8301a_44 (e : Evidence) :
    review check_2c16d4a8301a_44 e = .missing ↔ gap check_2c16d4a8301a_44 e :=
  gap_iff check_2c16d4a8301a_44 e
example : tests check_2c16d4a8301a_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十六条（节选）　旗县级以上人民政府应当加强对退役运动员的职业技能培训和社会保障，
加强工作
-/
def check_35eaa63dfc74_36 : Rule := ⟨"旗县级以上人民政府", .strengthen, "对退役运动员的职业技能培训和社会保障"⟩
theorem rule_35eaa63dfc74_36 (e : Evidence) :
    review check_35eaa63dfc74_36 e = .missing ↔ gap check_35eaa63dfc74_36 e :=
  gap_iff check_35eaa63dfc74_36 e
example : tests check_35eaa63dfc74_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十五条（节选）　旗县级以上人民政府农牧、林业和草原等主管部门和苏木乡镇人民政府应当加强对土地经营权流转的管理和服务，
加强工作
-/
def check_b4e427d19eb2_25 : Rule := ⟨"旗县级以上人民政府农牧、林业和草原等主管部门和苏木乡镇人民政府", .strengthen, "对土地经营权流转的管理和服务"⟩
theorem rule_b4e427d19eb2_25 (e : Evidence) :
    review check_b4e427d19eb2_25 e = .missing ↔ gap check_b4e427d19eb2_25 e :=
  gap_iff check_b4e427d19eb2_25 e
example : tests check_b4e427d19eb2_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二十九条（节选）　财政、审计等部门应当加强对残疾人就业保障金使用情况的监督。
加强工作
-/
def check_19b0aed66228_29 : Rule := ⟨"财政、审计等部门", .strengthen, "对残疾人就业保障金使用情况的监督"⟩
theorem rule_19b0aed66228_29 (e : Evidence) :
    review check_19b0aed66228_29 e = .missing ↔ gap check_19b0aed66228_29 e :=
  gap_iff check_19b0aed66228_29 e
example : tests check_19b0aed66228_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十条（节选）　旗县级以上人民政府及文化和旅游、体育、广播电视等部门应当实施对外传播力提升工程，
实施事项
-/
def check_2f8fc2b24433_70 : Rule := ⟨"旗县级以上人民政府及文化和旅游、体育、广播电视等部门", .implement, "对外传播力提升工程"⟩
theorem rule_2f8fc2b24433_70 (e : Evidence) :
    review check_2f8fc2b24433_70 e = .missing ↔ gap check_2f8fc2b24433_70 e :=
  gap_iff check_2f8fc2b24433_70 e
example : tests check_2f8fc2b24433_70 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十三条（节选）　国家机关、人民团体、企业事业单位、社会组织应当加强建设国家重要能源和战略资源基地相关法律、法规的宣传教育，
加强工作
-/
def check_ef5c8663406c_73 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织", .strengthen, "建设国家重要能源和战略资源基地相关法律、法规的宣传教育"⟩
theorem rule_ef5c8663406c_73 (e : Evidence) :
    review check_ef5c8663406c_73 e = .missing ↔ gap check_ef5c8663406c_73 e :=
  gap_iff check_ef5c8663406c_73 e
example : tests check_ef5c8663406c_73 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第三条（节选）　学校及其他教育机构应当加强党的基层组织建设，
加强工作
-/
def check_b3f9693070ff_3 : Rule := ⟨"学校及其他教育机构", .strengthen, "党的基层组织建设"⟩
theorem rule_b3f9693070ff_3 (e : Evidence) :
    review check_b3f9693070ff_3 e = .missing ↔ gap check_b3f9693070ff_3 e :=
  gap_iff check_b3f9693070ff_3 e
example : tests check_b3f9693070ff_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十一条（节选）　旗县级以上人民政府文物行政部门应当加强文物保护信息化建设，
加强工作
-/
def check_7a8372014cb8_11 : Rule := ⟨"旗县级以上人民政府文物行政部门", .strengthen, "文物保护信息化建设"⟩
theorem rule_7a8372014cb8_11 (e : Evidence) :
    review check_7a8372014cb8_11 e = .missing ↔ gap check_7a8372014cb8_11 e :=
  gap_iff check_7a8372014cb8_11 e
example : tests check_7a8372014cb8_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十二条（节选）　各级人民政府和有关部门应当加强文物保护宣传教育，
加强工作
-/
def check_7a8372014cb8_12 : Rule := ⟨"各级人民政府和有关部门", .strengthen, "文物保护宣传教育"⟩
theorem rule_7a8372014cb8_12 (e : Evidence) :
    review check_7a8372014cb8_12 e = .missing ↔ gap check_7a8372014cb8_12 e :=
  gap_iff check_7a8372014cb8_12 e
example : tests check_7a8372014cb8_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第十一条（节选）　旗县级以上人民政府应当组织对旅游发展规划和专项规划的执行情况进行评估，
组织活动
-/
def check_0a3696357db0_11 : Rule := ⟨"旗县级以上人民政府", .organize, "对旅游发展规划和专项规划的执行情况进行评估"⟩
theorem rule_0a3696357db0_11 (e : Evidence) :
    review check_0a3696357db0_11 e = .missing ↔ gap check_0a3696357db0_11 e :=
  gap_iff check_0a3696357db0_11 e
example : tests check_0a3696357db0_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第二十五条（节选）　各级机关应当加强能源节约管理，
加强工作
-/
def check_aee5d3896f66_25 : Rule := ⟨"各级机关", .strengthen, "能源节约管理"⟩
theorem rule_aee5d3896f66_25 (e : Evidence) :
    review check_aee5d3896f66_25 e = .missing ↔ gap check_aee5d3896f66_25 e :=
  gap_iff check_aee5d3896f66_25 e
example : tests check_aee5d3896f66_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第六条（节选）　各级人民政府以及档案、党史、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门应当加强档案宣传教育工作，
加强工作
-/
def check_83290b3f8b79_6 : Rule := ⟨"各级人民政府以及档案、党史、教育、科学技术、文化和旅游、新闻出版、广播电视等有关部门", .strengthen, "档案宣传教育工作"⟩
theorem rule_83290b3f8b79_6 (e : Evidence) :
    review check_83290b3f8b79_6 e = .missing ↔ gap check_83290b3f8b79_6 e :=
  gap_iff check_83290b3f8b79_6 e
example : tests check_83290b3f8b79_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第六条（节选）　各级人民政府及有关部门应当加强湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_a1bf5b9fc344_6 : Rule := ⟨"各级人民政府及有关部门", .strengthen, "湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_a1bf5b9fc344_6 (e : Evidence) :
    review check_a1bf5b9fc344_6 e = .missing ↔ gap check_a1bf5b9fc344_6 e :=
  gap_iff check_a1bf5b9fc344_6 e
example : tests check_a1bf5b9fc344_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第八条（节选）　各级人民政府、旗县级以上人民政府燃气管理部门、燃气经营者应当加强燃气安全知识宣传，
加强工作
-/
def check_ef5ac17367ca_8 : Rule := ⟨"各级人民政府、旗县级以上人民政府燃气管理部门、燃气经营者", .strengthen, "燃气安全知识宣传"⟩
theorem rule_ef5ac17367ca_8 (e : Evidence) :
    review check_ef5ac17367ca_8 e = .missing ↔ gap check_ef5ac17367ca_8 e :=
  gap_iff check_ef5ac17367ca_8 e
example : tests check_ef5ac17367ca_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第九条（节选）　司法行政部门应当加强人民调解组织网络化建设，
加强工作
-/
def check_e2f459ca545e_9 : Rule := ⟨"司法行政部门", .strengthen, "人民调解组织网络化建设"⟩
theorem rule_e2f459ca545e_9 (e : Evidence) :
    review check_e2f459ca545e_9 e = .missing ↔ gap check_e2f459ca545e_9 e :=
  gap_iff check_e2f459ca545e_9 e
example : tests check_e2f459ca545e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十一条（节选）　基层人民法院应当加强对人民调解委员会调解民间纠纷的业务指导。
加强工作
-/
def check_e2f459ca545e_11 : Rule := ⟨"基层人民法院", .strengthen, "对人民调解委员会调解民间纠纷的业务指导"⟩
theorem rule_e2f459ca545e_11 (e : Evidence) :
    review check_e2f459ca545e_11 e = .missing ↔ gap check_e2f459ca545e_11 e :=
  gap_iff check_e2f459ca545e_11 e
example : tests check_e2f459ca545e_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第八条（节选）　旗县级以上人民政府及其有关部门应当加强矿产资源领域人才队伍建设，
加强工作
-/
def check_4b2c6d067d90_8 : Rule := ⟨"旗县级以上人民政府及其有关部门", .strengthen, "矿产资源领域人才队伍建设"⟩
theorem rule_4b2c6d067d90_8 (e : Evidence) :
    review check_4b2c6d067d90_8 e = .missing ↔ gap check_4b2c6d067d90_8 e :=
  gap_iff check_4b2c6d067d90_8 e
example : tests check_4b2c6d067d90_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十条（节选）　自治区人民政府科学技术、统计等有关部门和机构应当加强创新调查、科技统计等信息共享，
加强工作
-/
def check_455e1f8db19a_70 : Rule := ⟨"自治区人民政府科学技术、统计等有关部门和机构", .strengthen, "创新调查、科技统计等信息共享"⟩
theorem rule_455e1f8db19a_70 (e : Evidence) :
    review check_455e1f8db19a_70 e = .missing ↔ gap check_455e1f8db19a_70 e :=
  gap_iff check_455e1f8db19a_70 e
example : tests check_455e1f8db19a_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三十六条（节选）　旗县级以上人民政府司法行政、民政、公安机关、卫生健康等部门应当加强对社区矫正对象、吸毒人员、易肇事肇祸的精神障碍患者、流浪乞讨人员的教育、管理、矫治和服务工作，
加强工作
-/
def check_18b607b76238_36 : Rule := ⟨"旗县级以上人民政府司法行政、民政、公安机关、卫生健康等部门", .strengthen, "对社区矫正对象、吸毒人员、易肇事肇祸的精神障碍患者、流浪乞讨人员的教育、管理、矫治和服务工作"⟩
theorem rule_18b607b76238_36 (e : Evidence) :
    review check_18b607b76238_36 e = .missing ↔ gap check_18b607b76238_36 e :=
  gap_iff check_18b607b76238_36 e
example : tests check_18b607b76238_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十一条（节选）　旗县级以上人民政府应当加强国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设；
加强工作
-/
def check_18b607b76238_71 : Rule := ⟨"旗县级以上人民政府", .strengthen, "国防动员指挥、防空阵地、人员掩蔽、疏散地域和物资储备工程设施建设"⟩
theorem rule_18b607b76238_71 (e : Evidence) :
    review check_18b607b76238_71 e = .missing ↔ gap check_18b607b76238_71 e :=
  gap_iff check_18b607b76238_71 e
example : tests check_18b607b76238_71 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十一条（节选）　旗县级以上人民政府司法行政、公安、卫生健康等部门应当组织开展对羁押人员、监狱服刑人员、社区矫正对象、戒毒人员等的心理疏导和干预。
组织开展活动
-/
def check_b498fa8ea938_11 : Rule := ⟨"旗县级以上人民政府司法行政、公安、卫生健康等部门", .organizeConduct, "对羁押人员、监狱服刑人员、社区矫正对象、戒毒人员等的心理疏导和干预"⟩
theorem rule_b498fa8ea938_11 (e : Evidence) :
    review check_b498fa8ea938_11 e = .missing ↔ gap check_b498fa8ea938_11 e :=
  gap_iff check_b498fa8ea938_11 e
example : tests check_b498fa8ea938_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十三条（节选）　学校应当组织教师学习和了解相关的精神卫生知识，
组织活动
-/
def check_b498fa8ea938_13 : Rule := ⟨"学校", .organize, "教师学习和了解相关的精神卫生知识"⟩
theorem rule_b498fa8ea938_13 (e : Evidence) :
    review check_b498fa8ea938_13 e = .missing ↔ gap check_b498fa8ea938_13 e :=
  gap_iff check_b498fa8ea938_13 e
example : tests check_b498fa8ea938_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十三条（节选）　旗县级以上人民政府农牧、市场监督管理、卫生健康等部门应当加强肉类产品质量安全追溯体系建设，
加强工作
-/
def check_8c196b277867_33 : Rule := ⟨"旗县级以上人民政府农牧、市场监督管理、卫生健康等部门", .strengthen, "肉类产品质量安全追溯体系建设"⟩
theorem rule_8c196b277867_33 (e : Evidence) :
    review check_8c196b277867_33 e = .missing ↔ gap check_8c196b277867_33 e :=
  gap_iff check_8c196b277867_33 e
example : tests check_8c196b277867_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第四十一条（节选）　旗县级以上人民政府应当加强肉类产品品牌建设，
加强工作
-/
def check_8c196b277867_41 : Rule := ⟨"旗县级以上人民政府", .strengthen, "肉类产品品牌建设"⟩
theorem rule_8c196b277867_41 (e : Evidence) :
    review check_8c196b277867_41 e = .missing ↔ gap check_8c196b277867_41 e :=
  gap_iff check_8c196b277867_41 e
example : tests check_8c196b277867_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十四条（节选）　行政机关、监察机关、审判机关和检察机关应当加强协同配合，
加强工作
-/
def check_0a9b6a3c3d84_44 : Rule := ⟨"行政机关、监察机关、审判机关和检察机关", .strengthen, "协同配合"⟩
theorem rule_0a9b6a3c3d84_44 (e : Evidence) :
    review check_0a9b6a3c3d84_44 e = .missing ↔ gap check_0a9b6a3c3d84_44 e :=
  gap_iff check_0a9b6a3c3d84_44 e
example : tests check_0a9b6a3c3d84_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第九条（节选）　自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府应当加强护边员队伍建设和管理，
加强工作
-/
def check_bb974b80623e_9 : Rule := ⟨"自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府", .strengthen, "护边员队伍建设和管理"⟩
theorem rule_bb974b80623e_9 (e : Evidence) :
    review check_bb974b80623e_9 e = .missing ↔ gap check_bb974b80623e_9 e :=
  gap_iff check_bb974b80623e_9 e
example : tests check_bb974b80623e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第六条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_af706742a885_6 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_af706742a885_6 (e : Evidence) :
    review check_af706742a885_6 e = .missing ↔ gap check_af706742a885_6 e :=
  gap_iff check_af706742a885_6 e
example : tests check_af706742a885_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第十四条（节选）　沙化土地所在地区的旗县级以上人民政府应当加强防沙治沙规划的组织实施工作，
加强工作
-/
def check_25760ed43daa_14 : Rule := ⟨"沙化土地所在地区的旗县级以上人民政府", .strengthen, "防沙治沙规划的组织实施工作"⟩
theorem rule_25760ed43daa_14 (e : Evidence) :
    review check_25760ed43daa_14 e = .missing ↔ gap check_25760ed43daa_14 e :=
  gap_iff check_25760ed43daa_14 e
example : tests check_25760ed43daa_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十二条（节选）　沙化土地所在地区的旗县级以上人民政府水行政主管部门应当加强流域和区域水资源的统一调配和管理，
加强工作
-/
def check_25760ed43daa_22 : Rule := ⟨"沙化土地所在地区的旗县级以上人民政府水行政主管部门", .strengthen, "流域和区域水资源的统一调配和管理"⟩
theorem rule_25760ed43daa_22 (e : Evidence) :
    review check_25760ed43daa_22 e = .missing ↔ gap check_25760ed43daa_22 e :=
  gap_iff check_25760ed43daa_22 e
example : tests check_25760ed43daa_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十三条（节选）　旗县级以上人民政府林业草原行政主管部门应当加强林草种质资源保护和利用，
加强工作
-/
def check_25760ed43daa_53 : Rule := ⟨"旗县级以上人民政府林业草原行政主管部门", .strengthen, "林草种质资源保护和利用"⟩
theorem rule_25760ed43daa_53 (e : Evidence) :
    review check_25760ed43daa_53 e = .missing ↔ gap check_25760ed43daa_53 e :=
  gap_iff check_25760ed43daa_53 e
example : tests check_25760ed43daa_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第十一条（节选）　供电企业应当加强防范窃电技术的研究开发，
加强工作
-/
def check_e2c2f9f0e4c1_11 : Rule := ⟨"供电企业", .strengthen, "防范窃电技术的研究开发"⟩
theorem rule_e2c2f9f0e4c1_11 (e : Evidence) :
    review check_e2c2f9f0e4c1_11 e = .missing ↔ gap check_e2c2f9f0e4c1_11 e :=
  gap_iff check_e2c2f9f0e4c1_11 e
example : tests check_e2c2f9f0e4c1_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
