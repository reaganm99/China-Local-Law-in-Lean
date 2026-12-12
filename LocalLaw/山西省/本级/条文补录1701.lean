import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第二十条（节选）　省、设区的市人民政府应当组织开展专利维权援助工作，
组织开展活动
-/
def check_917fbf72c0e2_20 : Rule := ⟨"省、设区的市人民政府", .organizeConduct, "专利维权援助工作"⟩
theorem rule_917fbf72c0e2_20 (e : Evidence) :
    review check_917fbf72c0e2_20 e = .missing ↔ gap check_917fbf72c0e2_20 e :=
  gap_iff check_917fbf72c0e2_20 e
example : tests check_917fbf72c0e2_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第二十五条（节选）　各级人民政府应当组织开展新时代文明实践活动，
组织开展活动
-/
def check_49e682f66b74_25 : Rule := ⟨"各级人民政府", .organizeConduct, "新时代文明实践活动"⟩
theorem rule_49e682f66b74_25 (e : Evidence) :
    review check_49e682f66b74_25 e = .missing ↔ gap check_49e682f66b74_25 e :=
  gap_iff check_49e682f66b74_25 e
example : tests check_49e682f66b74_25 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二十三条（节选）　承办单位应当加强对代表建议、批评和意见的综合分析，
加强工作
-/
def check_3cdd77cc9c63_23 : Rule := ⟨"承办单位", .strengthen, "对代表建议、批评和意见的综合分析"⟩
theorem rule_3cdd77cc9c63_23 (e : Evidence) :
    review check_3cdd77cc9c63_23 e = .missing ↔ gap check_3cdd77cc9c63_23 e :=
  gap_iff check_3cdd77cc9c63_23 e
example : tests check_3cdd77cc9c63_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第三十条（节选）　省人民政府、设区的市人民政府体育行政部门应当加强运动员的培养和管理，
加强工作
-/
def check_87760d182a8a_30 : Rule := ⟨"省人民政府、设区的市人民政府体育行政部门", .strengthen, "运动员的培养和管理"⟩
theorem rule_87760d182a8a_30 (e : Evidence) :
    review check_87760d182a8a_30 e = .missing ↔ gap check_87760d182a8a_30 e :=
  gap_iff check_87760d182a8a_30 e
example : tests check_87760d182a8a_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第七条（节选）　供热主管部门、供热单位、热源单位应当加强供热用热法律、法规、政策以及供热用热知识的宣传。
加强工作
-/
def check_e238e6cd1021_7 : Rule := ⟨"供热主管部门、供热单位、热源单位", .strengthen, "供热用热法律、法规、政策以及供热用热知识的宣传"⟩
theorem rule_e238e6cd1021_7 (e : Evidence) :
    review check_e238e6cd1021_7 e = .missing ↔ gap check_e238e6cd1021_7 e :=
  gap_iff check_e238e6cd1021_7 e
example : tests check_e238e6cd1021_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十九条（节选）　热源单位、供热单位应当加强智慧供热管理系统建设，
加强工作
-/
def check_e238e6cd1021_39 : Rule := ⟨"热源单位、供热单位", .strengthen, "智慧供热管理系统建设"⟩
theorem rule_e238e6cd1021_39 (e : Evidence) :
    review check_e238e6cd1021_39 e = .missing ↔ gap check_e238e6cd1021_39 e :=
  gap_iff check_e238e6cd1021_39 e
example : tests check_e238e6cd1021_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第四条（节选）　省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府应当加强对雁门关农牧交错带建设的组织领导，
加强工作
-/
def check_a060a236c9e1_4 : Rule := ⟨"省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府", .strengthen, "对雁门关农牧交错带建设的组织领导"⟩
theorem rule_a060a236c9e1_4 (e : Evidence) :
    review check_a060a236c9e1_4 e = .missing ↔ gap check_a060a236c9e1_4 e :=
  gap_iff check_a060a236c9e1_4 e
example : tests check_a060a236c9e1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第十九条（节选）　县级以上人民政府以及有关部门应当加强公共数字文化建设，
加强工作
-/
def check_e37694a748cb_19 : Rule := ⟨"县级以上人民政府以及有关部门", .strengthen, "公共数字文化建设"⟩
theorem rule_e37694a748cb_19 (e : Evidence) :
    review check_e37694a748cb_19 e = .missing ↔ gap check_e37694a748cb_19 e :=
  gap_iff check_e37694a748cb_19 e
example : tests check_e37694a748cb_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十二条（节选）　县级以上人民政府应当加强路政执法队伍建设，
加强工作
-/
def check_42190a381f1e_32 : Rule := ⟨"县级以上人民政府", .strengthen, "路政执法队伍建设"⟩
theorem rule_42190a381f1e_32 (e : Evidence) :
    review check_42190a381f1e_32 e = .missing ↔ gap check_42190a381f1e_32 e :=
  gap_iff check_42190a381f1e_32 e
example : tests check_42190a381f1e_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第十七条（节选）　农产品生产企业、农民专业合作社、农业社会化服务组织应当加强农产品质量安全管理。
加强工作
-/
def check_9d0126ff3feb_17 : Rule := ⟨"农产品生产企业、农民专业合作社、农业社会化服务组织", .strengthen, "农产品质量安全管理"⟩
theorem rule_9d0126ff3feb_17 (e : Evidence) :
    review check_9d0126ff3feb_17 e = .missing ↔ gap check_9d0126ff3feb_17 e :=
  gap_iff check_9d0126ff3feb_17 e
example : tests check_9d0126ff3feb_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十七条（节选）　设区的市、县（市、区）人民政府应当组织相关部门对本行政区域内历史文化名城、名镇、名村、街区和历史建筑的保护工作进行检查，
组织活动
-/
def check_19d203796cb7_47 : Rule := ⟨"设区的市、县（市、区）人民政府", .organize, "相关部门对本行政区域内历史文化名城、名镇、名村、街区和历史建筑的保护工作进行检查"⟩
theorem rule_19d203796cb7_47 (e : Evidence) :
    review check_19d203796cb7_47 e = .missing ↔ gap check_19d203796cb7_47 e :=
  gap_iff check_19d203796cb7_47 e
example : tests check_19d203796cb7_47 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第九条（节选）　省、设区的市人大常委会应当加强对下级人大常委会备案审查工作的指导，
加强工作
-/
def check_53cb005f1437_9 : Rule := ⟨"省、设区的市人大常委会", .strengthen, "对下级人大常委会备案审查工作的指导"⟩
theorem rule_53cb005f1437_9 (e : Evidence) :
    review check_53cb005f1437_9 e = .missing ↔ gap check_53cb005f1437_9 e :=
  gap_iff check_53cb005f1437_9 e
example : tests check_53cb005f1437_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二十八条（节选）　备案审查工作机构和相关委员会应当加强沟通协作，
加强工作
-/
def check_53cb005f1437_28 : Rule := ⟨"备案审查工作机构和相关委员会", .strengthen, "沟通协作"⟩
theorem rule_53cb005f1437_28 (e : Evidence) :
    review check_53cb005f1437_28 e = .missing ↔ gap check_53cb005f1437_28 e :=
  gap_iff check_53cb005f1437_28 e
example : tests check_53cb005f1437_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第十三条（节选）　审计机关应当加强对征收补偿资金管理和使用情况的监督。
加强工作
-/
def check_26b4a3b2de48_13 : Rule := ⟨"审计机关", .strengthen, "对征收补偿资金管理和使用情况的监督"⟩
theorem rule_26b4a3b2de48_13 (e : Evidence) :
    review check_26b4a3b2de48_13 e = .missing ↔ gap check_26b4a3b2de48_13 e :=
  gap_iff check_26b4a3b2de48_13 e
example : tests check_26b4a3b2de48_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十三条（节选）　生态环境主管部门应当加强畜禽养殖污染防治的统一监督管理，
加强工作
-/
def check_a3f3f8843a0e_23 : Rule := ⟨"生态环境主管部门", .strengthen, "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_a3f3f8843a0e_23 (e : Evidence) :
    review check_a3f3f8843a0e_23 e = .missing ↔ gap check_a3f3f8843a0e_23 e :=
  gap_iff check_a3f3f8843a0e_23 e
example : tests check_a3f3f8843a0e_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十一条（节选）　集贸市场责任人应当加强市场管理，
加强工作
-/
def check_6a364033d690_21 : Rule := ⟨"集贸市场责任人", .strengthen, "市场管理"⟩
theorem rule_6a364033d690_21 (e : Evidence) :
    review check_6a364033d690_21 e = .missing ↔ gap check_6a364033d690_21 e :=
  gap_iff check_6a364033d690_21 e
example : tests check_6a364033d690_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府相关部门应当加强再生资源集散市场和回收网点的规划、建设和管理。
加强工作
-/
def check_6a364033d690_29 : Rule := ⟨"设区的市、县（市、区）人民政府相关部门", .strengthen, "再生资源集散市场和回收网点的规划、建设和管理"⟩
theorem rule_6a364033d690_29 (e : Evidence) :
    review check_6a364033d690_29 e = .missing ↔ gap check_6a364033d690_29 e :=
  gap_iff check_6a364033d690_29 e
example : tests check_6a364033d690_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第三十七条（节选）　设区的市、县级人民政府有关部门应当加强城市更新项目实施过程和后期运营的监督管理，
加强工作
-/
def check_4f5332f62436_37 : Rule := ⟨"设区的市、县级人民政府有关部门", .strengthen, "城市更新项目实施过程和后期运营的监督管理"⟩
theorem rule_4f5332f62436_37 (e : Evidence) :
    review check_4f5332f62436_37 e = .missing ↔ gap check_4f5332f62436_37 e :=
  gap_iff check_4f5332f62436_37 e
example : tests check_4f5332f62436_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第十二条（节选）　县级以上人民政府应当开展宏观调控、经济监测、商事服务、市场监管等政府管理和公共治理领域的大数据应用，
开展活动
-/
def check_353f3def5c6e_12 : Rule := ⟨"县级以上人民政府", .conduct, "宏观调控、经济监测、商事服务、市场监管等政府管理和公共治理领域的大数据应用"⟩
theorem rule_353f3def5c6e_12 (e : Evidence) :
    review check_353f3def5c6e_12 e = .missing ↔ gap check_353f3def5c6e_12 e :=
  gap_iff check_353f3def5c6e_12 e
example : tests check_353f3def5c6e_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十二条（节选）　省、设区的市人民政府生态环境主管部门应当加强学校及周边环境污染防治的监督管理，
加强工作
-/
def check_e27fb7a7b4a1_12 : Rule := ⟨"省、设区的市人民政府生态环境主管部门", .strengthen, "学校及周边环境污染防治的监督管理"⟩
theorem rule_e27fb7a7b4a1_12 (e : Evidence) :
    review check_e27fb7a7b4a1_12 e = .missing ↔ gap check_e27fb7a7b4a1_12 e :=
  gap_iff check_e27fb7a7b4a1_12 e
example : tests check_e27fb7a7b4a1_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十三条（节选）　负有安全生产监督管理职责的部门应当加强对安全生产技术服务机构的监督管理。
加强工作
-/
def check_d5ea0dcba52e_63 : Rule := ⟨"负有安全生产监督管理职责的部门", .strengthen, "对安全生产技术服务机构的监督管理"⟩
theorem rule_d5ea0dcba52e_63 (e : Evidence) :
    review check_d5ea0dcba52e_63 e = .missing ↔ gap check_d5ea0dcba52e_63 e :=
  gap_iff check_d5ea0dcba52e_63 e
example : tests check_d5ea0dcba52e_63 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二十三条（节选）　县级以上人民政府应当组织语言文字工作委员会、有关部门和专家，
组织活动
-/
def check_9d43749ef6bb_23 : Rule := ⟨"县级以上人民政府", .organize, "语言文字工作委员会、有关部门和专家"⟩
theorem rule_9d43749ef6bb_23 (e : Evidence) :
    review check_9d43749ef6bb_23 e = .missing ↔ gap check_9d43749ef6bb_23 e :=
  gap_iff check_9d43749ef6bb_23 e
example : tests check_9d43749ef6bb_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二条（节选）　县级以上人民政府应当加强促进就业工作的领导，
加强工作
-/
def check_6a0607183667_2 : Rule := ⟨"县级以上人民政府", .strengthen, "促进就业工作的领导"⟩
theorem rule_6a0607183667_2 (e : Evidence) :
    review check_6a0607183667_2 e = .missing ↔ gap check_6a0607183667_2 e :=
  gap_iff check_6a0607183667_2 e
example : tests check_6a0607183667_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第二十七条（节选）　省、市、县人民政府应当组织开展古城历史文化发掘研究、文化交流、技术创新和专业人才培养等工作，
组织开展活动
-/
def check_5b7b12dccc7e_27 : Rule := ⟨"省、市、县人民政府", .organizeConduct, "古城历史文化发掘研究、文化交流、技术创新和专业人才培养等工作"⟩
theorem rule_5b7b12dccc7e_27 (e : Evidence) :
    review check_5b7b12dccc7e_27 e = .missing ↔ gap check_5b7b12dccc7e_27 e :=
  gap_iff check_5b7b12dccc7e_27 e
example : tests check_5b7b12dccc7e_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十三条（节选）　设区的市人民政府应当组织开展地震活动断层探测与评价，
组织开展活动
-/
def check_638e27c35494_13 : Rule := ⟨"设区的市人民政府", .organizeConduct, "地震活动断层探测与评价"⟩
theorem rule_638e27c35494_13 (e : Evidence) :
    review check_638e27c35494_13 e = .missing ↔ gap check_638e27c35494_13 e :=
  gap_iff check_638e27c35494_13 e
example : tests check_638e27c35494_13 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十三条（节选）　省、设区的市人民政府应当加强对开发区产业发展的统筹指导，
加强工作
-/
def check_ce976d69f611_23 : Rule := ⟨"省、设区的市人民政府", .strengthen, "对开发区产业发展的统筹指导"⟩
theorem rule_ce976d69f611_23 (e : Evidence) :
    review check_ce976d69f611_23 e = .missing ↔ gap check_ce976d69f611_23 e :=
  gap_iff check_ce976d69f611_23 e
example : tests check_ce976d69f611_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十七条（节选）　[县级以上人民政府民政部门应当加强对慈善活动以及与慈善有关活动的监督管理。
加强工作
-/
def check_62dfd32adbe0_27 : Rule := ⟨"[县级以上人民政府民政部门", .strengthen, "对慈善活动以及与慈善有关活动的监督管理"⟩
theorem rule_62dfd32adbe0_27 (e : Evidence) :
    review check_62dfd32adbe0_27 e = .missing ↔ gap check_62dfd32adbe0_27 e :=
  gap_iff check_62dfd32adbe0_27 e
example : tests check_62dfd32adbe0_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第三十条（节选）　各级财政和审计部门应当加强对抗旱经费、补贴、物资、设备管理和使用情况的监督、检查。
加强工作
-/
def check_8f1c61244536_30 : Rule := ⟨"各级财政和审计部门", .strengthen, "对抗旱经费、补贴、物资、设备管理和使用情况的监督、检查"⟩
theorem rule_8f1c61244536_30 (e : Evidence) :
    review check_8f1c61244536_30 e = .missing ↔ gap check_8f1c61244536_30 e :=
  gap_iff check_8f1c61244536_30 e
example : tests check_8f1c61244536_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第十四条（节选）　省人民政府及发展改革、工业和信息化、通信管理等有关部门应当加强数据中心建设，
加强工作
-/
def check_a5742c337488_14 : Rule := ⟨"省人民政府及发展改革、工业和信息化、通信管理等有关部门", .strengthen, "数据中心建设"⟩
theorem rule_a5742c337488_14 (e : Evidence) :
    review check_a5742c337488_14 e = .missing ↔ gap check_a5742c337488_14 e :=
  gap_iff check_a5742c337488_14 e
example : tests check_a5742c337488_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第六条（节选）　省、市（地）以及具备发展旅游业条件的县（市、区）人民政府应当加强对旅游工作的领导，
加强工作
-/
def check_d1eefdaebe9d_6 : Rule := ⟨"省、市（地）以及具备发展旅游业条件的县（市、区）人民政府", .strengthen, "对旅游工作的领导"⟩
theorem rule_d1eefdaebe9d_6 (e : Evidence) :
    review check_d1eefdaebe9d_6 e = .missing ↔ gap check_d1eefdaebe9d_6 e :=
  gap_iff check_d1eefdaebe9d_6 e
example : tests check_d1eefdaebe9d_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第十七条（节选）　县级以上气象主管机构应当加强空中云水资源开发利用，
加强工作
-/
def check_8722c52b9c5c_17 : Rule := ⟨"县级以上气象主管机构", .strengthen, "空中云水资源开发利用"⟩
theorem rule_8722c52b9c5c_17 (e : Evidence) :
    review check_8722c52b9c5c_17 e = .missing ↔ gap check_8722c52b9c5c_17 e :=
  gap_iff check_8722c52b9c5c_17 e
example : tests check_8722c52b9c5c_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第十六条（节选）　市政消火栓建设、维护、管理、使用等相关部门应当加强互联互通，
加强工作
-/
def check_926a84e4ae54_16 : Rule := ⟨"市政消火栓建设、维护、管理、使用等相关部门", .strengthen, "互联互通"⟩
theorem rule_926a84e4ae54_16 (e : Evidence) :
    review check_926a84e4ae54_16 e = .missing ↔ gap check_926a84e4ae54_16 e :=
  gap_iff check_926a84e4ae54_16 e
example : tests check_926a84e4ae54_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十七条（节选）　焦化企业应当加强焦炉煤气、煤焦油、粗苯等副产品综合利用，
加强工作
-/
def check_0606e41092f9_17 : Rule := ⟨"焦化企业", .strengthen, "焦炉煤气、煤焦油、粗苯等副产品综合利用"⟩
theorem rule_0606e41092f9_17 (e : Evidence) :
    review check_0606e41092f9_17 e = .missing ↔ gap check_0606e41092f9_17 e :=
  gap_iff check_0606e41092f9_17 e
example : tests check_0606e41092f9_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第五十三条（节选）　物业服务企业应当加强装饰装修活动的巡查检查，
加强工作
-/
def check_17b1f4937134_53 : Rule := ⟨"物业服务企业", .strengthen, "装饰装修活动的巡查检查"⟩
theorem rule_17b1f4937134_53 (e : Evidence) :
    review check_17b1f4937134_53 e = .missing ↔ gap check_17b1f4937134_53 e :=
  gap_iff check_17b1f4937134_53 e
example : tests check_17b1f4937134_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第二十七条（节选）　省人民政府生态环境主管部门应当加强对设区的市、县级人民政府落实网格化生态环境监管措施的指导和监督。
加强工作
-/
def check_56943767deaf_27 : Rule := ⟨"省人民政府生态环境主管部门", .strengthen, "对设区的市、县级人民政府落实网格化生态环境监管措施的指导和监督"⟩
theorem rule_56943767deaf_27 (e : Evidence) :
    review check_56943767deaf_27 e = .missing ↔ gap check_56943767deaf_27 e :=
  gap_iff check_56943767deaf_27 e
example : tests check_56943767deaf_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十六条（节选）　设区的市、县级人民政府应当组织编制本行政区域的供热专项规划，
组织活动
-/
def check_56943767deaf_36 : Rule := ⟨"设区的市、县级人民政府", .organize, "编制本行政区域的供热专项规划"⟩
theorem rule_56943767deaf_36 (e : Evidence) :
    review check_56943767deaf_36 e = .missing ↔ gap check_56943767deaf_36 e :=
  gap_iff check_56943767deaf_36 e
example : tests check_56943767deaf_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十九条（节选）　生态环境主管部门应当加强对机动车排放检验机构的监督检查。
加强工作
-/
def check_56943767deaf_39 : Rule := ⟨"生态环境主管部门", .strengthen, "对机动车排放检验机构的监督检查"⟩
theorem rule_56943767deaf_39 (e : Evidence) :
    review check_56943767deaf_39 e = .missing ↔ gap check_56943767deaf_39 e :=
  gap_iff check_56943767deaf_39 e
example : tests check_56943767deaf_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十二条（节选）　设区的市、县（市、区）人民政府应当加强对本行政区域内互联网租赁电动自行车的管理，
加强工作
-/
def check_dadaa28b07cc_32 : Rule := ⟨"设区的市、县（市、区）人民政府", .strengthen, "对本行政区域内互联网租赁电动自行车的管理"⟩
theorem rule_dadaa28b07cc_32 (e : Evidence) :
    review check_dadaa28b07cc_32 e = .missing ↔ gap check_dadaa28b07cc_32 e :=
  gap_iff check_dadaa28b07cc_32 e
example : tests check_dadaa28b07cc_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十二条（节选）　省人民政府应当加强信用信息共享平台建设，
加强工作
-/
def check_6a9c7b1d79ed_22 : Rule := ⟨"省人民政府", .strengthen, "信用信息共享平台建设"⟩
theorem rule_6a9c7b1d79ed_22 (e : Evidence) :
    review check_6a9c7b1d79ed_22 e = .missing ↔ gap check_6a9c7b1d79ed_22 e :=
  gap_iff check_6a9c7b1d79ed_22 e
example : tests check_6a9c7b1d79ed_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第五条（节选）　县级以上人民政府应当加强对禁毒工作的领导，
加强工作
-/
def check_71629d58bdc4_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对禁毒工作的领导"⟩
theorem rule_71629d58bdc4_5 (e : Evidence) :
    review check_71629d58bdc4_5 e = .missing ↔ gap check_71629d58bdc4_5 e :=
  gap_iff check_71629d58bdc4_5 e
example : tests check_71629d58bdc4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十七条（节选）　县级人民政府应当加强社区戒毒专职队伍建设，
加强工作
-/
def check_71629d58bdc4_37 : Rule := ⟨"县级人民政府", .strengthen, "社区戒毒专职队伍建设"⟩
theorem rule_71629d58bdc4_37 (e : Evidence) :
    review check_71629d58bdc4_37 e = .missing ↔ gap check_71629d58bdc4_37 e :=
  gap_iff check_71629d58bdc4_37 e
example : tests check_71629d58bdc4_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第二十九条（节选）　用水单位和个人应当加强节水设施运行管理，
加强工作
-/
def check_5aade6f0fe33_29 : Rule := ⟨"用水单位和个人", .strengthen, "节水设施运行管理"⟩
theorem rule_5aade6f0fe33_29 (e : Evidence) :
    review check_5aade6f0fe33_29 e = .missing ↔ gap check_5aade6f0fe33_29 e :=
  gap_iff check_5aade6f0fe33_29 e
example : tests check_5aade6f0fe33_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十条（节选）　市场监督管理、卫生健康、商务、民政等部门应当加强对文身服务提供者的监督检查。
加强工作
-/
def check_e2e5ce352c7f_20 : Rule := ⟨"市场监督管理、卫生健康、商务、民政等部门", .strengthen, "对文身服务提供者的监督检查"⟩
theorem rule_e2e5ce352c7f_20 (e : Evidence) :
    review check_e2e5ce352c7f_20 e = .missing ↔ gap check_e2e5ce352c7f_20 e :=
  gap_iff check_e2e5ce352c7f_20 e
example : tests check_e2e5ce352c7f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第十五条（节选）　省高速公路综合行政执法机构应当加强对养护工程作业的监督管理。
加强工作
-/
def check_bc3d1024eb4a_15 : Rule := ⟨"省高速公路综合行政执法机构", .strengthen, "对养护工程作业的监督管理"⟩
theorem rule_bc3d1024eb4a_15 (e : Evidence) :
    review check_bc3d1024eb4a_15 e = .missing ↔ gap check_bc3d1024eb4a_15 e :=
  gap_iff check_bc3d1024eb4a_15 e
example : tests check_bc3d1024eb4a_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
