import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十六条（节选）　修改后的保护规划应当按照法定程序重新报送审批和公布。
明示办理依据核对
-/
def check_0e7762a63ea7_26 : Rule :=
  ⟨"修改后的保护规划应当", false, "按照法定程序", "重新报送审批和公布", .process, false⟩
theorem rule_0e7762a63ea7_26 (e : Evidence) :
    review check_0e7762a63ea7_26 e = .met ↔ observed check_0e7762a63ea7_26 e :=
  met_iff check_0e7762a63ea7_26 e
example : tests check_0e7762a63ea7_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第五十一条（节选）　土壤污染重点监管单位拟变更生产经营用地的用途或者其土地使用权拟收回、转让的，土地使用权人应当按照规定进行土壤污染状况调查并形成调查报告。
明示办理依据核对
-/
def check_3bab600ae07f_51 : Rule :=
  ⟨"土壤污染重点监管单位拟变更生产经营用地的用途或者其土地使用权拟收回、转让的，土地使用权人应当", false, "按照规定", "进行土壤污染状况调查并形成调查报告", .rules, false⟩
theorem rule_3bab600ae07f_51 (e : Evidence) :
    review check_3bab600ae07f_51 e = .met ↔ observed check_3bab600ae07f_51 e :=
  met_iff check_3bab600ae07f_51 e
example : tests check_3bab600ae07f_51 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十条（节选）　为执行本单位的地方史志编写任务或者利用本单位的物质技术条件收集、积累的地方史志资料，应当按照有关规定归档管理，
明示办理依据核对
-/
def check_c0ce3d3cc229_10 : Rule :=
  ⟨"为执行本单位的地方史志编写任务或者利用本单位的物质技术条件收集、积累的地方史志资料，应当", false, "按照有关规定", "归档管理", .rules, false⟩
theorem rule_c0ce3d3cc229_10 (e : Evidence) :
    review check_c0ce3d3cc229_10 e = .met ↔ observed check_c0ce3d3cc229_10 e :=
  met_iff check_c0ce3d3cc229_10 e
example : tests check_c0ce3d3cc229_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十五条（节选）　向大气排放恶臭气体的排污单位以及垃圾处置场、污水处理厂，应当按照规定设置合理的防护距离，
明示办理依据核对
-/
def check_3a96df763123_35 : Rule :=
  ⟨"向大气排放恶臭气体的排污单位以及垃圾处置场、污水处理厂，应当", false, "按照规定", "设置合理的防护距离", .rules, false⟩
theorem rule_3a96df763123_35 (e : Evidence) :
    review check_3a96df763123_35 e = .met ↔ observed check_3a96df763123_35 e :=
  met_iff check_3a96df763123_35 e
example : tests check_3a96df763123_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十一条（节选）　国家依法征用的土地，自批准征用下一年起，应当依照有关规定相应减免该土地所负担的农业税和农产品定购任务。
明示办理依据核对
-/
def check_feb9c044a4c4_31 : Rule :=
  ⟨"国家依法征用的土地，自批准征用下一年起，应当", false, "依照有关规定", "相应减免该土地所负担的农业税和农产品定购任务", .rules, false⟩
theorem rule_feb9c044a4c4_31 (e : Evidence) :
    review check_feb9c044a4c4_31 e = .met ↔ observed check_feb9c044a4c4_31 e :=
  met_iff check_feb9c044a4c4_31 e
example : tests check_feb9c044a4c4_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十七条（节选）　以划拨国有土地使用权作价入股或者作价出资，土地使用者必须按规定报经批准，
明示办理依据核对
-/
def check_feb9c044a4c4_37 : Rule :=
  ⟨"以划拨国有土地使用权作价入股或者作价出资，土地使用者必须", false, "按规定", "报经批准", .rules, false⟩
theorem rule_feb9c044a4c4_37 (e : Evidence) :
    review check_feb9c044a4c4_37 e = .met ↔ observed check_feb9c044a4c4_37 e :=
  met_iff check_feb9c044a4c4_37 e
example : tests check_feb9c044a4c4_37 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十九条（节选）　关闭煤矿或者报废矿井，应当按照管理权限向县级以上人民政府煤炭管理部门提交关闭或者报废申请报告；
明示办理依据核对
-/
def check_f44f060c38a5_19 : Rule :=
  ⟨"关闭煤矿或者报废矿井，应当", false, "按照管理权限", "向县级以上人民政府煤炭管理部门提交关闭或者报废申请报告", .power, false⟩
theorem rule_f44f060c38a5_19 (e : Evidence) :
    review check_f44f060c38a5_19 e = .met ↔ observed check_f44f060c38a5_19 e :=
  met_iff check_f44f060c38a5_19 e
example : tests check_f44f060c38a5_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十一条（节选）　注册登记的营运载客汽车、载货汽车和半挂牵引车的车门上应当按照规定喷涂单位名称、核定载客人数、核定载质量等内容。
明示办理依据核对
-/
def check_f8d99323e4e3_11 : Rule :=
  ⟨"注册登记的营运载客汽车、载货汽车和半挂牵引车的车门上应当", false, "按照规定", "喷涂单位名称、核定载客人数、核定载质量等内容", .rules, false⟩
theorem rule_f8d99323e4e3_11 (e : Evidence) :
    review check_f8d99323e4e3_11 e = .met ↔ observed check_f8d99323e4e3_11 e :=
  met_iff check_f8d99323e4e3_11 e
example : tests check_f8d99323e4e3_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十四条（节选）　建设单位和建设工程勘察、设计企业法定代表人和直接责任人员应当按照各自的职责，对其经办或者负责的建设工程勘察、设计事项，
明示办理依据核对
-/
def check_a1f0a083c243_44 : Rule :=
  ⟨"建设单位和建设工程勘察、设计企业法定代表人和直接责任人员应当", false, "按照各自的职责", "对其经办或者负责的建设工程勘察、设计事项", .division, false⟩
theorem rule_a1f0a083c243_44 (e : Evidence) :
    review check_a1f0a083c243_44 e = .met ↔ observed check_a1f0a083c243_44 e :=
  met_iff check_a1f0a083c243_44 e
example : tests check_a1f0a083c243_44 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十四条（节选）　对国家建设工程抗震设防技术标准以及工业、交通、水利、电力、核电、通信、铁路、民航等行业抗震设计规范规定的特殊设防类和重点设防类建设工程，有关部门和单位应当按照规定提高抗震设防要求或者提高抗震措施。
明示办理依据核对
-/
def check_6d8e39b17234_14 : Rule :=
  ⟨"对国家建设工程抗震设防技术标准以及工业、交通、水利、电力、核电、通信、铁路、民航等行业抗震设计规范规定的特殊设防类和重点设防类建设工程，有关部门和单位应当", false, "按照规定", "提高抗震设防要求或者提高抗震措施", .rules, false⟩
theorem rule_6d8e39b17234_14 (e : Evidence) :
    review check_6d8e39b17234_14 e = .met ↔ observed check_6d8e39b17234_14 e :=
  met_iff check_6d8e39b17234_14 e
example : tests check_6d8e39b17234_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十三条（节选）　县级以上人民政府标准化行政主管部门、有关部门应当依照法定职责，对团体标准和企业标准的制定和实施进行指导、监督，
明示办理依据核对
-/
def check_9a2c971c9263_33 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门、有关部门应当", false, "依照法定职责", "对团体标准和企业标准的制定和实施进行指导、监督", .division, false⟩
theorem rule_9a2c971c9263_33 (e : Evidence) :
    review check_9a2c971c9263_33 e = .met ↔ observed check_9a2c971c9263_33 e :=
  met_iff check_9a2c971c9263_33 e
example : tests check_9a2c971c9263_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十五条（节选）　国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当按照规定对建筑能源利用效率进行测评和标识，
明示办理依据核对
-/
def check_0962f592862f_25 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人或者使用权人应当", false, "按照规定", "对建筑能源利用效率进行测评和标识", .rules, false⟩
theorem rule_0962f592862f_25 (e : Evidence) :
    review check_0962f592862f_25 e = .met ↔ observed check_0962f592862f_25 e :=
  met_iff check_0962f592862f_25 e
example : tests check_0962f592862f_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十六条（节选）　屋顶绿化面积可以按照规定折算为建设项目绿地率指标。
可选办理依据核对
-/
def check_0962f592862f_26 : Rule :=
  ⟨"屋顶绿化面积可以", true, "按照规定", "折算为建设项目绿地率指标", .rules, false⟩
theorem rule_0962f592862f_26 (e : Evidence) :
    review check_0962f592862f_26 e = .met ↔ observed check_0962f592862f_26 e :=
  met_iff check_0962f592862f_26 e
example : tests check_0962f592862f_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十八条（节选）　县级以上人民政府或者海上搜救中心应当按照有关规定统一、准确、及时向社会发布海上搜寻救助信息。
明示办理依据核对
-/
def check_b778c354ebb3_38 : Rule :=
  ⟨"县级以上人民政府或者海上搜救中心应当", false, "按照有关规定", "统一、准确、及时向社会发布海上搜寻救助信息", .rules, false⟩
theorem rule_b778c354ebb3_38 (e : Evidence) :
    review check_b778c354ebb3_38 e = .met ↔ observed check_b778c354ebb3_38 e :=
  met_iff check_b778c354ebb3_38 e
example : tests check_b778c354ebb3_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十五条（节选）　海域使用金必须按规定上缴财政，
明示办理依据核对
-/
def check_26f07fd0c6c7_35 : Rule :=
  ⟨"海域使用金必须", false, "按规定", "上缴财政", .rules, false⟩
theorem rule_26f07fd0c6c7_35 (e : Evidence) :
    review check_26f07fd0c6c7_35 e = .met ↔ observed check_26f07fd0c6c7_35 e :=
  met_iff check_26f07fd0c6c7_35 e
example : tests check_26f07fd0c6c7_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十六条（节选）　消防车、消防艇应当按照规定喷涂标志图案，
明示办理依据核对
-/
def check_ca9dd422bfcd_56 : Rule :=
  ⟨"消防车、消防艇应当", false, "按照规定", "喷涂标志图案", .rules, false⟩
theorem rule_ca9dd422bfcd_56 (e : Evidence) :
    review check_ca9dd422bfcd_56 e = .met ↔ observed check_ca9dd422bfcd_56 e :=
  met_iff check_ca9dd422bfcd_56 e
example : tests check_ca9dd422bfcd_56 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三十六条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员经本单位同意，在完成本职工作前提下，可以按照规定到企业、科学技术研究开发机构、高等学校、社会组织等兼职、挂职、参与项目合作并取得合法报酬，
可选办理依据核对
-/
def check_4b91f803c4ce_36 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员经本单位同意，在完成本职工作前提下，可以", true, "按照规定", "到企业、科学技术研究开发机构、高等学校、社会组织等兼职、挂职、参与项目合作并取得合法报酬", .rules, false⟩
theorem rule_4b91f803c4ce_36 (e : Evidence) :
    review check_4b91f803c4ce_36 e = .met ↔ observed check_4b91f803c4ce_36 e :=
  met_iff check_4b91f803c4ce_36 e
example : tests check_4b91f803c4ce_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第九条（节选）　行政事业性收费应当按照规定缴入国库或者财政专户，
明示办理依据核对
-/
def check_31db93e940da_9 : Rule :=
  ⟨"行政事业性收费应当", false, "按照规定", "缴入国库或者财政专户", .rules, false⟩
theorem rule_31db93e940da_9 (e : Evidence) :
    review check_31db93e940da_9 e = .met ↔ observed check_31db93e940da_9 e :=
  met_iff check_31db93e940da_9 e
example : tests check_31db93e940da_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第十条（节选）　经批准的行政事业性收费，有关单位和个人应当按照规定缴纳。
明示办理依据核对
-/
def check_31db93e940da_10 : Rule :=
  ⟨"经批准的行政事业性收费，有关单位和个人应当", false, "按照规定", "缴纳", .rules, false⟩
theorem rule_31db93e940da_10 (e : Evidence) :
    review check_31db93e940da_10 e = .met ↔ observed check_31db93e940da_10 e :=
  met_iff check_31db93e940da_10 e
example : tests check_31db93e940da_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十六条（节选）　泰山风景名胜区内的单位和个人，应当按照规定负责指定区域内的清扫保洁工作。
明示办理依据核对
-/
def check_d05e811d8f05_26 : Rule :=
  ⟨"泰山风景名胜区内的单位和个人，应当", false, "按照规定", "负责指定区域内的清扫保洁工作", .rules, false⟩
theorem rule_d05e811d8f05_26 (e : Evidence) :
    review check_d05e811d8f05_26 e = .met ↔ observed check_d05e811d8f05_26 e :=
  met_iff check_d05e811d8f05_26 e
example : tests check_d05e811d8f05_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
