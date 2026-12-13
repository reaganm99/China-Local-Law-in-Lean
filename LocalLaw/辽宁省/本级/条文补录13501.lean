import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十八条（节选）　由有关市、县人民政府或者其他投资主体建设管理的部分相关工程，参照本条例执行。
参照依据与可比性记录
-/
def check_16a55e2d1ea0_38 : Rule :=
  ⟨"由有关市、县人民政府或者其他投资主体建设管理的部分相关工程，", "本条例", "执行", .reference⟩
theorem rule_16a55e2d1ea0_38 (e : Evidence) :
    documented check_16a55e2d1ea0_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_16a55e2d1ea0_38.matter = .yes ∧
      e.identified check_16a55e2d1ea0_38.basis = .yes ∧ e.fits check_16a55e2d1ea0_38.matter check_16a55e2d1ea0_38.basis = .yes ∧
      condition check_16a55e2d1ea0_38.mode e = true ∧ e.performed check_16a55e2d1ea0_38.basis check_16a55e2d1ea0_38.action = .yes :=
  documented_iff check_16a55e2d1ea0_38 e
example : tests check_16a55e2d1ea0_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二条（节选）　常务委员会坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使人事任免权。
转引依据与办理记录
-/
def check_8b1f4985a375_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使人事任免权", .direct⟩
theorem rule_8b1f4985a375_2 (e : Evidence) :
    documented check_8b1f4985a375_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b1f4985a375_2.matter = .yes ∧
      e.identified check_8b1f4985a375_2.basis = .yes ∧ e.fits check_8b1f4985a375_2.matter check_8b1f4985a375_2.basis = .yes ∧
      condition check_8b1f4985a375_2.mode e = true ∧ e.performed check_8b1f4985a375_2.basis check_8b1f4985a375_2.action = .yes :=
  documented_iff check_8b1f4985a375_2 e
example : tests check_8b1f4985a375_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二条（节选）　常务委员会坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_fce6857bffaa_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_fce6857bffaa_2 (e : Evidence) :
    documented check_fce6857bffaa_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_fce6857bffaa_2.matter = .yes ∧
      e.identified check_fce6857bffaa_2.basis = .yes ∧ e.fits check_fce6857bffaa_2.matter check_fce6857bffaa_2.basis = .yes ∧
      condition check_fce6857bffaa_2.mode e = true ∧ e.performed check_fce6857bffaa_2.basis check_fce6857bffaa_2.action = .yes :=
  documented_iff check_fce6857bffaa_2 e
example : tests check_fce6857bffaa_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五十三条（节选）　常务委员会听取和审议专项工作报告，审查和批准决算，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告，听取和审议执法检查报告，处理询问和质询、特定问题调查以及对撤职案的审议和决定的程序，依照《辽宁省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》执行。
转引依据与办理记录
-/
def check_fce6857bffaa_53 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告，审查和批准决算，听取和审议国民经济和社会发展计划、预算的执行情况报告，听取和审议审计工作报告，听取和审议执法检查报告，处理询问和质询、特定问题调查以及对撤职案的审议和决定的程序，", "《辽宁省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》", "执行", .direct⟩
theorem rule_fce6857bffaa_53 (e : Evidence) :
    documented check_fce6857bffaa_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_fce6857bffaa_53.matter = .yes ∧
      e.identified check_fce6857bffaa_53.basis = .yes ∧ e.fits check_fce6857bffaa_53.matter check_fce6857bffaa_53.basis = .yes ∧
      condition check_fce6857bffaa_53.mode e = true ∧ e.performed check_fce6857bffaa_53.basis check_fce6857bffaa_53.action = .yes :=
  documented_iff check_fce6857bffaa_53 e
example : tests check_fce6857bffaa_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第十八条（节选）　上述重大事项的批准或者决定，国有资产监督管理机构和国家出资企业应当按照法律、法规和企业章程规定的权限和程序执行。
转引依据与办理记录
-/
def check_67cfe99e8bb9_18 : Rule :=
  ⟨"上述重大事项的批准或者决定，国有资产监督管理机构和国家出资企业应当", "法律、法规和企业章程规定的权限和程序", "执行", .direct⟩
theorem rule_67cfe99e8bb9_18 (e : Evidence) :
    documented check_67cfe99e8bb9_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_67cfe99e8bb9_18.matter = .yes ∧
      e.identified check_67cfe99e8bb9_18.basis = .yes ∧ e.fits check_67cfe99e8bb9_18.matter check_67cfe99e8bb9_18.basis = .yes ∧
      condition check_67cfe99e8bb9_18.mode e = true ∧ e.performed check_67cfe99e8bb9_18.basis check_67cfe99e8bb9_18.action = .yes :=
  documented_iff check_67cfe99e8bb9_18 e
example : tests check_67cfe99e8bb9_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）交通运输主管部门主管本行政区域内的公路工作，其所属的公路管理机构依照《公路法》和本条例规定行使公路行政管理职责。
转引依据与办理记录
-/
def check_fd7c93069473_3 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）交通运输主管部门主管本行政区域内的公路工作，其所属的公路管理机构", "《公路法》和本条例规定", "行使公路行政管理职责", .direct⟩
theorem rule_fd7c93069473_3 (e : Evidence) :
    documented check_fd7c93069473_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd7c93069473_3.matter = .yes ∧
      e.identified check_fd7c93069473_3.basis = .yes ∧ e.fits check_fd7c93069473_3.matter check_fd7c93069473_3.basis = .yes ∧
      condition check_fd7c93069473_3.mode e = true ∧ e.performed check_fd7c93069473_3.basis check_fd7c93069473_3.action = .yes :=
  documented_iff check_fd7c93069473_3 e
example : tests check_fd7c93069473_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第九条（节选）　公路建设应当按照国家规定的基本建设程序和国家、省有关规定进行，其中县道、乡道、村道建设由县人民政府负责，乡（镇）人民政府和村民委员会在乡道、村道建设中的具体责任由县人民政府确定。
转引依据与办理记录
-/
def check_fd7c93069473_9 : Rule :=
  ⟨"公路建设应当", "国家规定的基本建设程序和国家、省有关规定", "进行，其中县道、乡道、村道建设由县人民政府负责，乡（镇）人民政府和村民委员会在乡道、村道建设中的具体责任由县人民政府确定", .direct⟩
theorem rule_fd7c93069473_9 (e : Evidence) :
    documented check_fd7c93069473_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd7c93069473_9.matter = .yes ∧
      e.identified check_fd7c93069473_9.basis = .yes ∧ e.fits check_fd7c93069473_9.matter check_fd7c93069473_9.basis = .yes ∧
      condition check_fd7c93069473_9.mode e = true ∧ e.performed check_fd7c93069473_9.basis check_fd7c93069473_9.action = .yes :=
  documented_iff check_fd7c93069473_9 e
example : tests check_fd7c93069473_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第四条（节选）　失业保险费按照国务院《社会保险费征缴暂行条例》规定征缴。
转引依据与办理记录
-/
def check_3aadb7c6210c_4 : Rule :=
  ⟨"失业保险费", "国务院《社会保险费征缴暂行条例》规定", "征缴", .direct⟩
theorem rule_3aadb7c6210c_4 (e : Evidence) :
    documented check_3aadb7c6210c_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_3aadb7c6210c_4.matter = .yes ∧
      e.identified check_3aadb7c6210c_4.basis = .yes ∧ e.fits check_3aadb7c6210c_4.matter check_3aadb7c6210c_4.basis = .yes ∧
      condition check_3aadb7c6210c_4.mode e = true ∧ e.performed check_3aadb7c6210c_4.basis check_3aadb7c6210c_4.action = .yes :=
  documented_iff check_3aadb7c6210c_4 e
example : tests check_3aadb7c6210c_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十条（节选）　失业人员在领取失业保险金期间死亡的，按照当地对在职职工死亡的待遇规定，对其家属一次性发放丧葬补助金和抚恤金。
转引依据与办理记录
-/
def check_3aadb7c6210c_20 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的，", "当地对在职职工死亡的待遇规定", "对其家属一次性发放丧葬补助金和抚恤金", .direct⟩
theorem rule_3aadb7c6210c_20 (e : Evidence) :
    documented check_3aadb7c6210c_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_3aadb7c6210c_20.matter = .yes ∧
      e.identified check_3aadb7c6210c_20.basis = .yes ∧ e.fits check_3aadb7c6210c_20.matter check_3aadb7c6210c_20.basis = .yes ∧
      condition check_3aadb7c6210c_20.mode e = true ∧ e.performed check_3aadb7c6210c_20.basis check_3aadb7c6210c_20.action = .yes :=
  documented_iff check_3aadb7c6210c_20 e
example : tests check_3aadb7c6210c_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二条（节选）　农民专业合作社以其成员为主要服务对象，按照国家规定的有关范围开展业务。
转引依据与办理记录
-/
def check_7ce4974ab7a9_2 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，", "国家规定的有关范围", "开展业务", .direct⟩
theorem rule_7ce4974ab7a9_2 (e : Evidence) :
    documented check_7ce4974ab7a9_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ce4974ab7a9_2.matter = .yes ∧
      e.identified check_7ce4974ab7a9_2.basis = .yes ∧ e.fits check_7ce4974ab7a9_2.matter check_7ce4974ab7a9_2.basis = .yes ∧
      condition check_7ce4974ab7a9_2.mode e = true ∧ e.performed check_7ce4974ab7a9_2.basis check_7ce4974ab7a9_2.action = .yes :=
  documented_iff check_7ce4974ab7a9_2 e
example : tests check_7ce4974ab7a9_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二十二条（节选）　常务委员会审查和批准本级决算、预算调整方案，监督预算执行情况，对预算执行和其他财政收支的审计工作情况以及审计查出问题整改情况的监督，依照监督法、《中华人民共和国预算法》、《中华人民共和国预算法实施条例》、全国人民代表大会常务委员会有关决定和《辽宁省预算审查监督条例》的有关规定执行。
转引依据与办理记录
-/
def check_2f9819b82902_22 : Rule :=
  ⟨"常务委员会审查和批准本级决算、预算调整方案，监督预算执行情况，对预算执行和其他财政收支的审计工作情况以及审计查出问题整改情况的监督，", "监督法、《中华人民共和国预算法》、《中华人民共和国预算法实施条例》、全国人民代表大会常务委员会有关决定和《辽宁省预算审查监督条例》的有关规定", "执行", .direct⟩
theorem rule_2f9819b82902_22 (e : Evidence) :
    documented check_2f9819b82902_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_2f9819b82902_22.matter = .yes ∧
      e.identified check_2f9819b82902_22.basis = .yes ∧ e.fits check_2f9819b82902_22.matter check_2f9819b82902_22.basis = .yes ∧
      condition check_2f9819b82902_22.mode e = true ∧ e.performed check_2f9819b82902_22.basis check_2f9819b82902_22.action = .yes :=
  documented_iff check_2f9819b82902_22 e
example : tests check_2f9819b82902_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十六条（节选）　常务委员会开展规范性文件备案审查工作，依照监督法、全国人民代表大会常务委员会有关决定和《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
转引依据与办理记录
-/
def check_2f9819b82902_46 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查工作，", "监督法、全国人民代表大会常务委员会有关决定和《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_2f9819b82902_46 (e : Evidence) :
    documented check_2f9819b82902_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_2f9819b82902_46.matter = .yes ∧
      e.identified check_2f9819b82902_46.basis = .yes ∧ e.fits check_2f9819b82902_46.matter check_2f9819b82902_46.basis = .yes ∧
      condition check_2f9819b82902_46.mode e = true ∧ e.performed check_2f9819b82902_46.basis check_2f9819b82902_46.action = .yes :=
  documented_iff check_2f9819b82902_46 e
example : tests check_2f9819b82902_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五条（节选）　各级工会组织依据《中华人民共和国工会法》和《辽宁省工会条例》，对矿山安全实施群众监督。
转引依据与办理记录
-/
def check_8b7aaf407bf8_5 : Rule :=
  ⟨"各级工会组织", "《中华人民共和国工会法》和《辽宁省工会条例》", "对矿山安全实施群众监督", .direct⟩
theorem rule_8b7aaf407bf8_5 (e : Evidence) :
    documented check_8b7aaf407bf8_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b7aaf407bf8_5.matter = .yes ∧
      e.identified check_8b7aaf407bf8_5.basis = .yes ∧ e.fits check_8b7aaf407bf8_5.matter check_8b7aaf407bf8_5.basis = .yes ∧
      condition check_8b7aaf407bf8_5.mode e = true ∧ e.performed check_8b7aaf407bf8_5.basis check_8b7aaf407bf8_5.action = .yes :=
  documented_iff check_8b7aaf407bf8_5 e
example : tests check_8b7aaf407bf8_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十九条（节选）　对违反本条例规定损害社会公共利益的行为，检察机关和符合条件的社会组织可以依照有关法律规定提起公益诉讼。
转引依据与办理记录
-/
def check_5f86fcfe0080_39 : Rule :=
  ⟨"对违反本条例规定损害社会公共利益的行为，检察机关和符合条件的社会组织可以", "有关法律规定", "提起公益诉讼", .direct⟩
theorem rule_5f86fcfe0080_39 (e : Evidence) :
    documented check_5f86fcfe0080_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_5f86fcfe0080_39.matter = .yes ∧
      e.identified check_5f86fcfe0080_39.basis = .yes ∧ e.fits check_5f86fcfe0080_39.matter check_5f86fcfe0080_39.basis = .yes ∧
      condition check_5f86fcfe0080_39.mode e = true ∧ e.performed check_5f86fcfe0080_39.basis check_5f86fcfe0080_39.action = .yes :=
  documented_iff check_5f86fcfe0080_39 e
example : tests check_5f86fcfe0080_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二十四条（节选）　村河长有前款规定行为之一的，按照其与乡镇人民政府、街道办事处的约定承担相应责任。
转引依据与办理记录
-/
def check_a4039624d036_24 : Rule :=
  ⟨"村河长有前款规定行为之一的，", "其与乡镇人民政府、街道办事处的约定", "承担相应责任", .direct⟩
theorem rule_a4039624d036_24 (e : Evidence) :
    documented check_a4039624d036_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_a4039624d036_24.matter = .yes ∧
      e.identified check_a4039624d036_24.basis = .yes ∧ e.fits check_a4039624d036_24.matter check_a4039624d036_24.basis = .yes ∧
      condition check_a4039624d036_24.mode e = true ∧ e.performed check_a4039624d036_24.basis check_a4039624d036_24.action = .yes :=
  documented_iff check_a4039624d036_24 e
example : tests check_a4039624d036_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二十一条（节选）　对需要变卖处理的过期无主物，参照本条例进行估价。
参照依据与可比性记录
-/
def check_a171c15d6162_21 : Rule :=
  ⟨"对需要变卖处理的过期无主物，", "本条例", "进行估价", .reference⟩
theorem rule_a171c15d6162_21 (e : Evidence) :
    documented check_a171c15d6162_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_a171c15d6162_21.matter = .yes ∧
      e.identified check_a171c15d6162_21.basis = .yes ∧ e.fits check_a171c15d6162_21.matter check_a171c15d6162_21.basis = .yes ∧
      condition check_a171c15d6162_21.mode e = true ∧ e.performed check_a171c15d6162_21.basis check_a171c15d6162_21.action = .yes :=
  documented_iff check_a171c15d6162_21 e
example : tests check_a171c15d6162_21 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十八条（节选）　对违反本条例规定损害社会公共利益的行为，检察机关、法律规定的其他机关和符合条件的社会组织可以依照有关法律规定提起公益诉讼。
转引依据与办理记录
-/
def check_bf7631348d3d_38 : Rule :=
  ⟨"对违反本条例规定损害社会公共利益的行为，检察机关、法律规定的其他机关和符合条件的社会组织可以", "有关法律规定", "提起公益诉讼", .direct⟩
theorem rule_bf7631348d3d_38 (e : Evidence) :
    documented check_bf7631348d3d_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf7631348d3d_38.matter = .yes ∧
      e.identified check_bf7631348d3d_38.basis = .yes ∧ e.fits check_bf7631348d3d_38.matter check_bf7631348d3d_38.basis = .yes ∧
      condition check_bf7631348d3d_38.mode e = true ∧ e.performed check_bf7631348d3d_38.basis check_bf7631348d3d_38.action = .yes :=
  documented_iff check_bf7631348d3d_38 e
example : tests check_bf7631348d3d_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十条（节选）　在用载人电梯应当按照省市场监督管理部门的规定加装前款规定的设施、装置。
转引依据与办理记录
-/
def check_e5f1bc90fe6c_10 : Rule :=
  ⟨"在用载人电梯应当", "省市场监督管理部门的规定", "加装前款规定的设施、装置", .direct⟩
theorem rule_e5f1bc90fe6c_10 (e : Evidence) :
    documented check_e5f1bc90fe6c_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_e5f1bc90fe6c_10.matter = .yes ∧
      e.identified check_e5f1bc90fe6c_10.basis = .yes ∧ e.fits check_e5f1bc90fe6c_10.matter check_e5f1bc90fe6c_10.basis = .yes ∧
      condition check_e5f1bc90fe6c_10.mode e = true ∧ e.performed check_e5f1bc90fe6c_10.basis check_e5f1bc90fe6c_10.action = .yes :=
  documented_iff check_e5f1bc90fe6c_10 e
example : tests check_e5f1bc90fe6c_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十四条（节选）　科协机关工作人员参照国家公务员制度进行管理，科协所属事业单位按国家对事业单位的管理规定进行管理。
参照依据与可比性记录
-/
def check_a273af02f0cb_24 : Rule :=
  ⟨"科协机关工作人员", "国家公务员制度", "进行管理，科协所属事业单位按国家对事业单位的管理规定进行管理", .reference⟩
theorem rule_a273af02f0cb_24 (e : Evidence) :
    documented check_a273af02f0cb_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_a273af02f0cb_24.matter = .yes ∧
      e.identified check_a273af02f0cb_24.basis = .yes ∧ e.fits check_a273af02f0cb_24.matter check_a273af02f0cb_24.basis = .yes ∧
      condition check_a273af02f0cb_24.mode e = true ∧ e.performed check_a273af02f0cb_24.basis check_a273af02f0cb_24.action = .yes :=
  documented_iff check_a273af02f0cb_24 e
example : tests check_a273af02f0cb_24 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
