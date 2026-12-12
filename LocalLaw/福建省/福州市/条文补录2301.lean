import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十四条（节选）　承办单位的书面答复，应当经单位负责人签署、加盖公章后送达提出建议、批评和意见的代表，并抄送市人大常委会代表工作机构和有关县(市、区)人大常委会。
并列行为核对
-/
def check_a35e949f4005_24 : Rule := ⟨"承办单位的书面答复，", "经单位负责人签署、加盖公章后送达提出建议、批评和意见的代表", .none, "抄送市人大常委会代表工作机构和有关县(市、区)人大常委会"⟩
theorem rule_a35e949f4005_24 (e : Evidence) :
    review check_a35e949f4005_24 e = .met ↔ fulfilled check_a35e949f4005_24 e :=
  met_iff check_a35e949f4005_24 e
example : tests check_a35e949f4005_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第二十三条（节选）　听证会结束后，主持人和其他听证人应当进行合议，制作合议记录，并在合议记录上签名。
并列行为核对
-/
def check_71a1000ee845_23 : Rule := ⟨"听证会结束后，主持人和其他听证人", "进行合议，制作合议记录", .none, "在合议记录上签名"⟩
theorem rule_71a1000ee845_23 (e : Evidence) :
    review check_71a1000ee845_23 e = .met ↔ fulfilled check_71a1000ee845_23 e :=
  met_iff check_71a1000ee845_23 e
example : tests check_71a1000ee845_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十六条（节选）　专用票据的申领、使用、保存、核销管理，应当按照财政部门的有关规定执行，并接受财政部门的监督检查。
并列行为核对
-/
def check_a7b399073dfb_36 : Rule := ⟨"专用票据的申领、使用、保存、核销管理，", "按照财政部门的有关规定执行", .none, "接受财政部门的监督检查"⟩
theorem rule_a7b399073dfb_36 (e : Evidence) :
    review check_a7b399073dfb_36 e = .met ↔ fulfilled check_a7b399073dfb_36 e :=
  met_iff check_a7b399073dfb_36 e
example : tests check_a7b399073dfb_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当依法划定和调整畜禽养殖禁养区，优化畜禽养殖布局，科学确定畜禽养殖的规模和总量，并向社会公布。
并列公开核对
-/
def check_7b43cc60864e_32 : Rule := ⟨"市、县（市、区）人民政府", "依法划定和调整畜禽养殖禁养区，优化畜禽养殖布局，科学确定畜禽养殖的规模和总量", .audience "向社会", "公布"⟩
theorem rule_7b43cc60864e_32 (e : Evidence) :
    review check_7b43cc60864e_32 e = .met ↔ fulfilled check_7b43cc60864e_32 e :=
  met_iff check_7b43cc60864e_32 e
example : tests check_7b43cc60864e_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第十九条（节选）　市、区人民政府应当严格执行历史文化名城保护规划，加强对各有关部门实施情况的监督检查，对保护状况定期进行监测评估并作出评价，
并列行为核对
-/
def check_25f57fdafde8_19 : Rule := ⟨"市、区人民政府", "严格执行历史文化名城保护规划，加强对各有关部门实施情况的监督检查，对保护状况定期进行监测评估", .none, "作出评价"⟩
theorem rule_25f57fdafde8_19 (e : Evidence) :
    review check_25f57fdafde8_19 e = .met ↔ fulfilled check_25f57fdafde8_19 e :=
  met_iff check_25f57fdafde8_19 e
example : tests check_25f57fdafde8_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第七条（节选）　从事城市供水工程设计、施工及监理的单位，应当具有相应的资质，并遵守国家规定的技术标准和规范。
并列行为核对
-/
def check_d57f67a8d2c5_7 : Rule := ⟨"从事城市供水工程设计、施工及监理的单位，", "具有相应的资质", .none, "遵守国家规定的技术标准和规范"⟩
theorem rule_d57f67a8d2c5_7 (e : Evidence) :
    review check_d57f67a8d2c5_7 e = .met ↔ fulfilled check_d57f67a8d2c5_7 e :=
  met_iff check_d57f67a8d2c5_7 e
example : tests check_d57f67a8d2c5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十一条（节选）　城市排水设施建设工程的设计、施工，应当由具备相应资质等级的单位承担，并执行国家和地方技术标准和规范。
并列行为核对
-/
def check_148c18c0bd02_11 : Rule := ⟨"城市排水设施建设工程的设计、施工，", "由具备相应资质等级的单位承担", .none, "执行国家和地方技术标准和规范"⟩
theorem rule_148c18c0bd02_11 (e : Evidence) :
    review check_148c18c0bd02_11 e = .met ↔ fulfilled check_148c18c0bd02_11 e :=
  met_iff check_148c18c0bd02_11 e
example : tests check_148c18c0bd02_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十六条（节选）　城市排水设施行政主管部门应当对排入城市公共排水设施的污水水质进行监测，并建立监测档案；
并列行为核对
-/
def check_148c18c0bd02_16 : Rule := ⟨"城市排水设施行政主管部门", "对排入城市公共排水设施的污水水质进行监测", .none, "建立监测档案"⟩
theorem rule_148c18c0bd02_16 (e : Evidence) :
    review check_148c18c0bd02_16 e = .met ↔ fulfilled check_148c18c0bd02_16 e :=
  met_iff check_148c18c0bd02_16 e
example : tests check_148c18c0bd02_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第二十一条（节选）　申请时必须提供与志愿服务有关的真实、准确、完整信息，说明潜在的风险，并按照志愿服务组织的要求提供相关材料。
并列行为核对
-/
def check_7493a0f21be0_21 : Rule := ⟨"申请时", "提供与志愿服务有关的真实、准确、完整信息，说明潜在的风险", .none, "按照志愿服务组织的要求提供相关材料"⟩
theorem rule_7493a0f21be0_21 (e : Evidence) :
    review check_7493a0f21be0_21 e = .met ↔ fulfilled check_7493a0f21be0_21 e :=
  met_iff check_7493a0f21be0_21 e
example : tests check_7493a0f21be0_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十三条（节选）　编制户外广告设置专项规划、详细规划和技术规范，应当向社会公示，并采取座谈会、论证会等形式征求行业协会、专家和社会公众的意见。
并列行为核对
-/
def check_b3f0046e0a4e_13 : Rule := ⟨"编制户外广告设置专项规划、详细规划和技术规范，", "向社会公示", .none, "采取座谈会、论证会等形式征求行业协会、专家和社会公众的意见"⟩
theorem rule_b3f0046e0a4e_13 (e : Evidence) :
    review check_b3f0046e0a4e_13 e = .met ↔ fulfilled check_b3f0046e0a4e_13 e :=
  met_iff check_b3f0046e0a4e_13 e
example : tests check_b3f0046e0a4e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十六条（节选）　建立公墓应当利用荒山瘠地，并严格控制用地面积，
并列行为核对
-/
def check_76ae26ece708_16 : Rule := ⟨"建立公墓", "利用荒山瘠地", .none, "严格控制用地面积"⟩
theorem rule_76ae26ece708_16 (e : Evidence) :
    review check_76ae26ece708_16 e = .met ↔ fulfilled check_76ae26ece708_16 e :=
  met_iff check_76ae26ece708_16 e
example : tests check_76ae26ece708_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第七条（节选）　兴建水工程项目应当符合水资源的保护、开发、利用，水土保持和防汛抗旱的要求，并严格按照建设程序，
并列行为核对
-/
def check_2a1923a44b40_7 : Rule := ⟨"兴建水工程项目", "符合水资源的保护、开发、利用，水土保持和防汛抗旱的要求", .none, "严格按照建设程序"⟩
theorem rule_2a1923a44b40_7 (e : Evidence) :
    review check_2a1923a44b40_7 e = .met ↔ fulfilled check_2a1923a44b40_7 e :=
  met_iff check_2a1923a44b40_7 e
example : tests check_2a1923a44b40_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十四条（节选）　在闽江口内港区水域航行的一百总吨以上内河船舶应当配备船舶自动识别系统，并按照规定进行显示和记录。
并列行为核对
-/
def check_229fb5a4feb6_14 : Rule := ⟨"在闽江口内港区水域航行的一百总吨以上内河船舶", "配备船舶自动识别系统", .none, "按照规定进行显示和记录"⟩
theorem rule_229fb5a4feb6_14 (e : Evidence) :
    review check_229fb5a4feb6_14 e = .met ↔ fulfilled check_229fb5a4feb6_14 e :=
  met_iff check_229fb5a4feb6_14 e
example : tests check_229fb5a4feb6_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十三条（节选）　船舶、海上设施遇险时，应当发出遇险报警信号，积极组织自救互救，并立即报告海上搜救中心。
并列时效核对
-/
def check_229fb5a4feb6_33 : Rule := ⟨"船舶、海上设施遇险时，", "发出遇险报警信号，积极组织自救互救", .timing "立即", "报告海上搜救中心"⟩
theorem rule_229fb5a4feb6_33 (e : Evidence) :
    review check_229fb5a4feb6_33 e = .met ↔ fulfilled check_229fb5a4feb6_33 e :=
  met_iff check_229fb5a4feb6_33 e
example : tests check_229fb5a4feb6_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十三条（节选）　市、县（市、区）林业主管部门应当会同自然资源和规划、水行政、住房和城乡建设、园林绿化、生态环境、农业农村、海洋与渔业等有关部门，根据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报本级人民政府批准后组织实施，并报上一级林业主管部门备案。
并列行为核对
-/
def check_39f63e2f1184_13 : Rule := ⟨"市、县（市、区）林业主管部门", "会同自然资源和规划、水行政、住房和城乡建设、园林绿化、生态环境、农业农村、海洋与渔业等有关部门，根据本级国土空间规划和上一级湿地保护规划编制本行政区域内的湿地保护规划，报本级人民政府批准后组织实施", .none, "报上一级林业主管部门备案"⟩
theorem rule_39f63e2f1184_13 (e : Evidence) :
    review check_39f63e2f1184_13 e = .met ↔ fulfilled check_39f63e2f1184_13 e :=
  met_iff check_39f63e2f1184_13 e
example : tests check_39f63e2f1184_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据湿地保护规划和湿地保护需要，将湿地纳入自然保护区、自然公园、水利风景区、饮用水水源保护区、水产种质资源保护区等，并在资金、项目安排上给予支持。
并列行为核对
-/
def check_39f63e2f1184_31 : Rule := ⟨"市、县（市、区）人民政府", "根据湿地保护规划和湿地保护需要，将湿地纳入自然保护区、自然公园、水利风景区、饮用水水源保护区、水产种质资源保护区等", .none, "在资金、项目安排上给予支持"⟩
theorem rule_39f63e2f1184_31 (e : Evidence) :
    review check_39f63e2f1184_31 e = .met ↔ fulfilled check_39f63e2f1184_31 e :=
  met_iff check_39f63e2f1184_31 e
example : tests check_39f63e2f1184_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十五条（节选）　业主大会和业主委员会工作经费的使用情况应当每季度在物业服务区域内的显著位置公布，并接受业主的监督。
并列行为核对
-/
def check_e2cc5eec283e_15 : Rule := ⟨"业主大会和业主委员会工作经费的使用情况", "每季度在物业服务区域内的显著位置公布", .none, "接受业主的监督"⟩
theorem rule_e2cc5eec283e_15 (e : Evidence) :
    review check_e2cc5eec283e_15 e = .met ↔ fulfilled check_e2cc5eec283e_15 e :=
  met_iff check_e2cc5eec283e_15 e
example : tests check_e2cc5eec283e_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十九条（节选）　轨道交通工程建设项目的勘察、设计、施工（含设备安装）、监理，应当由具备相应资质等级的单位承担，并遵守国家和地方规定的标准。
并列行为核对
-/
def check_c1c8ed7b74ac_19 : Rule := ⟨"轨道交通工程建设项目的勘察、设计、施工（含设备安装）、监理，", "由具备相应资质等级的单位承担", .none, "遵守国家和地方规定的标准"⟩
theorem rule_c1c8ed7b74ac_19 (e : Evidence) :
    review check_c1c8ed7b74ac_19 e = .met ↔ fulfilled check_c1c8ed7b74ac_19 e :=
  met_iff check_c1c8ed7b74ac_19 e
example : tests check_c1c8ed7b74ac_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第二十八条（节选）　在轨道交通车站周边五百米范围内的公交车站和主要路段，应当设置清晰醒目的轨道交通车站导向标志，并保持导向标志的正确、完整、易识别。
并列行为核对
-/
def check_c1c8ed7b74ac_28 : Rule := ⟨"在轨道交通车站周边五百米范围内的公交车站和主要路段，", "设置清晰醒目的轨道交通车站导向标志", .none, "保持导向标志的正确、完整、易识别"⟩
theorem rule_c1c8ed7b74ac_28 (e : Evidence) :
    review check_c1c8ed7b74ac_28 e = .met ↔ fulfilled check_c1c8ed7b74ac_28 e :=
  met_iff check_c1c8ed7b74ac_28 e
example : tests check_c1c8ed7b74ac_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十条（节选）　拟列入保护名录的项目，应当组织专家论证并向社会公开征求意见。
并列公开核对
-/
def check_00618cc66b09_10 : Rule := ⟨"拟列入保护名录的项目，", "组织专家论证", .audience "向社会", "公开征求意见"⟩
theorem rule_00618cc66b09_10 (e : Evidence) :
    review check_00618cc66b09_10 e = .met ↔ fulfilled check_00618cc66b09_10 e :=
  met_iff check_00618cc66b09_10 e
example : tests check_00618cc66b09_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第四条（节选）　在规划用地区域内建设的项目应当依法严格审批，并符合国家有关机场净空保护和飞行安全的技术规范要求。
并列行为核对
-/
def check_e74110da441e_4 : Rule := ⟨"在规划用地区域内建设的项目", "依法严格审批", .none, "符合国家有关机场净空保护和飞行安全的技术规范要求"⟩
theorem rule_e74110da441e_4 (e : Evidence) :
    review check_e74110da441e_4 e = .met ↔ fulfilled check_e74110da441e_4 e :=
  met_iff check_e74110da441e_4 e
example : tests check_e74110da441e_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十二条（节选）　福清市人民政府有关部门在开发区设立机构，必须经开发区管委会同意，并报福清市人民政府批准。
并列行为核对
-/
def check_30687452a989_12 : Rule := ⟨"福清市人民政府有关部门在开发区设立机构，", "经开发区管委会同意", .none, "报福清市人民政府批准"⟩
theorem rule_30687452a989_12 (e : Evidence) :
    review check_30687452a989_12 e = .met ↔ fulfilled check_30687452a989_12 e :=
  met_iff check_30687452a989_12 e
example : tests check_30687452a989_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
