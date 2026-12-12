import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四条（节选）　市、区人民政府应当加强本行政区域优化营商环境工作的组织领导，
加强工作
-/
def check_0b518ae15e59_4 : Rule := ⟨"市、区人民政府", .strengthen, "本行政区域优化营商环境工作的组织领导"⟩
theorem rule_0b518ae15e59_4 (e : Evidence) :
    review check_0b518ae15e59_4 e = .missing ↔ gap check_0b518ae15e59_4 e :=
  gap_iff check_0b518ae15e59_4 e
example : tests check_0b518ae15e59_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十一条（节选）　行业主管部门和登记管理部门应当加强对行业协会、商会的指导，
加强工作
-/
def check_0b518ae15e59_31 : Rule := ⟨"行业主管部门和登记管理部门", .strengthen, "对行业协会、商会的指导"⟩
theorem rule_0b518ae15e59_31 (e : Evidence) :
    review check_0b518ae15e59_31 e = .missing ↔ gap check_0b518ae15e59_31 e :=
  gap_iff check_0b518ae15e59_31 e
example : tests check_0b518ae15e59_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十七条（节选）　商务、港务、发展改革、市场监督管理等部门应当加强口岸收费目录清单管理。
加强工作
-/
def check_0b518ae15e59_47 : Rule := ⟨"商务、港务、发展改革、市场监督管理等部门", .strengthen, "口岸收费目录清单管理"⟩
theorem rule_0b518ae15e59_47 (e : Evidence) :
    review check_0b518ae15e59_47 e = .missing ↔ gap check_0b518ae15e59_47 e :=
  gap_iff check_0b518ae15e59_47 e
example : tests check_0b518ae15e59_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六十条（节选）　市、区人民政府及其有关部门应当加强对花市、广府庙会、粤剧、粤菜、粤语等岭南文化的保护和宣传，
加强工作
-/
def check_0b518ae15e59_60 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "对花市、广府庙会、粤剧、粤菜、粤语等岭南文化的保护和宣传"⟩
theorem rule_0b518ae15e59_60 (e : Evidence) :
    review check_0b518ae15e59_60 e = .missing ↔ gap check_0b518ae15e59_60 e :=
  gap_iff check_0b518ae15e59_60 e
example : tests check_0b518ae15e59_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十五条（节选）　市、区人民代表大会及其常务委员会应当加强对本行政区域优化营商环境工作的监督。
加强工作
-/
def check_0b518ae15e59_75 : Rule := ⟨"市、区人民代表大会及其常务委员会", .strengthen, "对本行政区域优化营商环境工作的监督"⟩
theorem rule_0b518ae15e59_75 (e : Evidence) :
    review check_0b518ae15e59_75 e = .missing ↔ gap check_0b518ae15e59_75 e :=
  gap_iff check_0b518ae15e59_75 e
example : tests check_0b518ae15e59_75 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十六条（节选）　供水行政主管部门应当组织建设应急备用水源，
组织活动
-/
def check_4e2181b9fd90_56 : Rule := ⟨"供水行政主管部门", .organize, "建设应急备用水源"⟩
theorem rule_4e2181b9fd90_56 (e : Evidence) :
    review check_4e2181b9fd90_56 e = .missing ↔ gap check_4e2181b9fd90_56 e :=
  gap_iff check_4e2181b9fd90_56 e
example : tests check_4e2181b9fd90_56 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十一条（节选）　市人民政府应当加强政务服务平台、政府信息平台、法规规章行政规范性文件统一公开查询平台建设，
加强工作
-/
def check_d6ee9170b8fc_11 : Rule := ⟨"市人民政府", .strengthen, "政务服务平台、政府信息平台、法规规章行政规范性文件统一公开查询平台建设"⟩
theorem rule_d6ee9170b8fc_11 (e : Evidence) :
    review check_d6ee9170b8fc_11 e = .missing ↔ gap check_d6ee9170b8fc_11 e :=
  gap_iff check_d6ee9170b8fc_11 e
example : tests check_d6ee9170b8fc_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四条（节选）　市、区人民政府应当加强对信息化工作的领导，
加强工作
-/
def check_ee33a9bef93f_4 : Rule := ⟨"市、区人民政府", .strengthen, "对信息化工作的领导"⟩
theorem rule_ee33a9bef93f_4 (e : Evidence) :
    review check_ee33a9bef93f_4 e = .missing ↔ gap check_ee33a9bef93f_4 e :=
  gap_iff check_ee33a9bef93f_4 e
example : tests check_ee33a9bef93f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第九条（节选）　相关行政管理部门应当加强对本行业、本系统公共场所外语标识设置的检查，
加强工作
-/
def check_6b5e15663763_9 : Rule := ⟨"相关行政管理部门", .strengthen, "对本行业、本系统公共场所外语标识设置的检查"⟩
theorem rule_6b5e15663763_9 (e : Evidence) :
    review check_6b5e15663763_9 e = .missing ↔ gap check_6b5e15663763_9 e :=
  gap_iff check_6b5e15663763_9 e
example : tests check_6b5e15663763_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十八条（节选）　市、区民政部门应当组织建立居家养老服务指导中心，
组织活动
-/
def check_9082bdd79955_18 : Rule := ⟨"市、区民政部门", .organize, "建立居家养老服务指导中心"⟩
theorem rule_9082bdd79955_18 (e : Evidence) :
    review check_9082bdd79955_18 e = .missing ↔ gap check_9082bdd79955_18 e :=
  gap_iff check_9082bdd79955_18 e
example : tests check_9082bdd79955_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十条（节选）　市规划和自然资源行政主管部门应当组织编制土地利用、储备、供应等自然资源年度实施计划，
组织活动
-/
def check_394abda6a156_30 : Rule := ⟨"市规划和自然资源行政主管部门", .organize, "编制土地利用、储备、供应等自然资源年度实施计划"⟩
theorem rule_394abda6a156_30 (e : Evidence) :
    review check_394abda6a156_30 e = .missing ↔ gap check_394abda6a156_30 e :=
  gap_iff check_394abda6a156_30 e
example : tests check_394abda6a156_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第三条（节选）　市、区人民政府应当加强对地名管理工作的组织领导，
加强工作
-/
def check_0bddd17f4d7f_3 : Rule := ⟨"市、区人民政府", .strengthen, "对地名管理工作的组织领导"⟩
theorem rule_0bddd17f4d7f_3 (e : Evidence) :
    review check_0bddd17f4d7f_3 e = .missing ↔ gap check_0bddd17f4d7f_3 e :=
  gap_iff check_0bddd17f4d7f_3 e
example : tests check_0bddd17f4d7f_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十三条（节选）　市、区民政部门应当加强地名档案管理和信息化建设，
加强工作
-/
def check_0bddd17f4d7f_13 : Rule := ⟨"市、区民政部门", .strengthen, "地名档案管理和信息化建设"⟩
theorem rule_0bddd17f4d7f_13 (e : Evidence) :
    review check_0bddd17f4d7f_13 e = .missing ↔ gap check_0bddd17f4d7f_13 e :=
  gap_iff check_0bddd17f4d7f_13 e
example : tests check_0bddd17f4d7f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第九条（节选）　居民委员会、村民委员会应当组织开展安全生产宣传教育活动，
组织开展活动
-/
def check_bf01e52da037_9 : Rule := ⟨"居民委员会、村民委员会", .organizeConduct, "安全生产宣传教育活动"⟩
theorem rule_bf01e52da037_9 (e : Evidence) :
    review check_bf01e52da037_9 e = .missing ↔ gap check_bf01e52da037_9 e :=
  gap_iff check_bf01e52da037_9 e
example : tests check_bf01e52da037_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十二条（节选）　市、区城市管理行政主管部门和文化、教育、卫生、新闻出版、广播电视等管理部门应当加强市容环境卫生的宣传教育，
加强工作
-/
def check_96bfb17d468d_12 : Rule := ⟨"市、区城市管理行政主管部门和文化、教育、卫生、新闻出版、广播电视等管理部门", .strengthen, "市容环境卫生的宣传教育"⟩
theorem rule_96bfb17d468d_12 (e : Evidence) :
    review check_96bfb17d468d_12 e = .missing ↔ gap check_96bfb17d468d_12 e :=
  gap_iff check_96bfb17d468d_12 e
example : tests check_96bfb17d468d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十九条（节选）　市、区教育行政部门应当加强对幼儿园教师的师风师德的教育、宣传、考核和监督，
加强工作
-/
def check_9d783a2744d0_39 : Rule := ⟨"市、区教育行政部门", .strengthen, "对幼儿园教师的师风师德的教育、宣传、考核和监督"⟩
theorem rule_9d783a2744d0_39 (e : Evidence) :
    review check_9d783a2744d0_39 e = .missing ↔ gap check_9d783a2744d0_39 e :=
  gap_iff check_9d783a2744d0_39 e
example : tests check_9d783a2744d0_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十七条（节选）　教育行政部门、审计部门应当加强对公办幼儿园、普惠性民办幼儿园和非营利性民办幼儿园财政资金使用情况的审计监督，
加强工作
-/
def check_9d783a2744d0_47 : Rule := ⟨"教育行政部门、审计部门", .strengthen, "对公办幼儿园、普惠性民办幼儿园和非营利性民办幼儿园财政资金使用情况的审计监督"⟩
theorem rule_9d783a2744d0_47 (e : Evidence) :
    review check_9d783a2744d0_47 e = .missing ↔ gap check_9d783a2744d0_47 e :=
  gap_iff check_9d783a2744d0_47 e
example : tests check_9d783a2744d0_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十九条（节选）　民政部门应当组织开展慈善活动，
组织开展活动
-/
def check_c057acaf272e_29 : Rule := ⟨"民政部门", .organizeConduct, "慈善活动"⟩
theorem rule_c057acaf272e_29 (e : Evidence) :
    review check_c057acaf272e_29 e = .missing ↔ gap check_c057acaf272e_29 e :=
  gap_iff check_c057acaf272e_29 e
example : tests check_c057acaf272e_29 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四条（节选）　市、区人民政府应当加强对排水工作的领导，
加强工作
-/
def check_a15888d3b283_4 : Rule := ⟨"市、区人民政府", .strengthen, "对排水工作的领导"⟩
theorem rule_a15888d3b283_4 (e : Evidence) :
    review check_a15888d3b283_4 e = .missing ↔ gap check_a15888d3b283_4 e :=
  gap_iff check_a15888d3b283_4 e
example : tests check_a15888d3b283_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十三条（节选）　地方金融管理、工业和信息化、科技等有关部门应当加强民营经济组织上市培育工作，
加强工作
-/
def check_74a02a9f1691_13 : Rule := ⟨"地方金融管理、工业和信息化、科技等有关部门", .strengthen, "民营经济组织上市培育工作"⟩
theorem rule_74a02a9f1691_13 (e : Evidence) :
    review check_74a02a9f1691_13 e = .missing ↔ gap check_74a02a9f1691_13 e :=
  gap_iff check_74a02a9f1691_13 e
example : tests check_74a02a9f1691_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十八条（节选）　司法行政部门应当组织律师事务所和法律工作者，
组织活动
-/
def check_74a02a9f1691_28 : Rule := ⟨"司法行政部门", .organize, "律师事务所和法律工作者"⟩
theorem rule_74a02a9f1691_28 (e : Evidence) :
    review check_74a02a9f1691_28 e = .missing ↔ gap check_74a02a9f1691_28 e :=
  gap_iff check_74a02a9f1691_28 e
example : tests check_74a02a9f1691_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十九条（节选）　市、区人民政府及其有关部门应当加强监管标准化规范化建设，
加强工作
-/
def check_74a02a9f1691_29 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "监管标准化规范化建设"⟩
theorem rule_74a02a9f1691_29 (e : Evidence) :
    review check_74a02a9f1691_29 e = .missing ↔ gap check_74a02a9f1691_29 e :=
  gap_iff check_74a02a9f1691_29 e
example : tests check_74a02a9f1691_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六条（节选）　市、区人民政府应当加强旅游基础设施建设，
加强工作
-/
def check_f7b9a5611aae_6 : Rule := ⟨"市、区人民政府", .strengthen, "旅游基础设施建设"⟩
theorem rule_f7b9a5611aae_6 (e : Evidence) :
    review check_f7b9a5611aae_6 e = .missing ↔ gap check_f7b9a5611aae_6 e :=
  gap_iff check_f7b9a5611aae_6 e
example : tests check_f7b9a5611aae_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十四条（节选）　交通行政管理部门应当加强对机动车维修单位日常维修活动的监管，
加强工作
-/
def check_a1515c96c81a_14 : Rule := ⟨"交通行政管理部门", .strengthen, "对机动车维修单位日常维修活动的监管"⟩
theorem rule_a1515c96c81a_14 (e : Evidence) :
    review check_a1515c96c81a_14 e = .missing ↔ gap check_a1515c96c81a_14 e :=
  gap_iff check_a1515c96c81a_14 e
example : tests check_a1515c96c81a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第十一条（节选）　流溪河流域管理机构应当加强对流溪河流域的日常巡查，
加强工作
-/
def check_d74ff28c1361_11 : Rule := ⟨"流溪河流域管理机构", .strengthen, "对流溪河流域的日常巡查"⟩
theorem rule_d74ff28c1361_11 (e : Evidence) :
    review check_d74ff28c1361_11 e = .missing ↔ gap check_d74ff28c1361_11 e :=
  gap_iff check_d74ff28c1361_11 e
example : tests check_d74ff28c1361_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二条（节选）　市、区人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_bec106dd19b2_2 : Rule := ⟨"市、区人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_bec106dd19b2_2 (e : Evidence) :
    review check_bec106dd19b2_2 e = .missing ↔ gap check_bec106dd19b2_2 e :=
  gap_iff check_bec106dd19b2_2 e
example : tests check_bec106dd19b2_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第三条（节选）　市、区人民政府应当加强对物业管理活动监督管理工作的领导和组织，
加强工作
-/
def check_0297df22a88d_3 : Rule := ⟨"市、区人民政府", .strengthen, "对物业管理活动监督管理工作的领导和组织"⟩
theorem rule_0297df22a88d_3 (e : Evidence) :
    review check_0297df22a88d_3 e = .missing ↔ gap check_0297df22a88d_3 e :=
  gap_iff check_0297df22a88d_3 e
example : tests check_0297df22a88d_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十九条（节选）　林业行政主管部门应当加强对非木质资源开发利用项目的规划、指导、监督和管理，
加强工作
-/
def check_94541b94951b_29 : Rule := ⟨"林业行政主管部门", .strengthen, "对非木质资源开发利用项目的规划、指导、监督和管理"⟩
theorem rule_94541b94951b_29 (e : Evidence) :
    review check_94541b94951b_29 e = .missing ↔ gap check_94541b94951b_29 e :=
  gap_iff check_94541b94951b_29 e
example : tests check_94541b94951b_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第五条（节选）　市、区人民政府应当加强对生态环境保护工作的领导，
加强工作
-/
def check_369481497de3_5 : Rule := ⟨"市、区人民政府", .strengthen, "对生态环境保护工作的领导"⟩
theorem rule_369481497de3_5 (e : Evidence) :
    review check_369481497de3_5 e = .missing ↔ gap check_369481497de3_5 e :=
  gap_iff check_369481497de3_5 e
example : tests check_369481497de3_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第九条（节选）　市、区人民政府及其部门应当加强风险源头防控，
加强工作
-/
def check_ebb6bed89426_9 : Rule := ⟨"市、区人民政府及其部门", .strengthen, "风险源头防控"⟩
theorem rule_ebb6bed89426_9 (e : Evidence) :
    review check_ebb6bed89426_9 e = .missing ↔ gap check_ebb6bed89426_9 e :=
  gap_iff check_ebb6bed89426_9 e
example : tests check_ebb6bed89426_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第九条（节选）　各级人民政府、社会保险行政主管部门、社会保险经办机构、街道办事处、村民委员会、居民委员会应当加强对社会医疗保险知识的宣传，
加强工作
-/
def check_c44b958f285e_9 : Rule := ⟨"各级人民政府、社会保险行政主管部门、社会保险经办机构、街道办事处、村民委员会、居民委员会", .strengthen, "对社会医疗保险知识的宣传"⟩
theorem rule_c44b958f285e_9 (e : Evidence) :
    review check_c44b958f285e_9 e = .missing ↔ gap check_c44b958f285e_9 e :=
  gap_iff check_c44b958f285e_9 e
example : tests check_c44b958f285e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十九条（节选）　使用财政资金购买社会工作服务的单位应当加强对社会工作服务机构的指导。
加强工作
-/
def check_6b7cfa451e48_29 : Rule := ⟨"使用财政资金购买社会工作服务的单位", .strengthen, "对社会工作服务机构的指导"⟩
theorem rule_6b7cfa451e48_29 (e : Evidence) :
    review check_6b7cfa451e48_29 e = .missing ↔ gap check_6b7cfa451e48_29 e :=
  gap_iff check_6b7cfa451e48_29 e
example : tests check_6b7cfa451e48_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十七条（节选）　绿化行政主管部门应当加强公园建设。
加强工作
-/
def check_68e198947cb1_17 : Rule := ⟨"绿化行政主管部门", .strengthen, "公园建设"⟩
theorem rule_68e198947cb1_17 (e : Evidence) :
    review check_68e198947cb1_17 e = .missing ↔ gap check_68e198947cb1_17 e :=
  gap_iff check_68e198947cb1_17 e
example : tests check_68e198947cb1_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第三条（节选）　市、区人民政府应当加强对餐饮场所污染防治工作的组织领导，
加强工作
-/
def check_daa0d0b27457_3 : Rule := ⟨"市、区人民政府", .strengthen, "对餐饮场所污染防治工作的组织领导"⟩
theorem rule_daa0d0b27457_3 (e : Evidence) :
    review check_daa0d0b27457_3 e = .missing ↔ gap check_daa0d0b27457_3 e :=
  gap_iff check_daa0d0b27457_3 e
example : tests check_daa0d0b27457_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十七条（节选）　市农业农村、林业园林、水务等行政管理部门应当加强饮用水水源保护区、准保护区以及汇水区域的农业面源污染控制，
加强工作
-/
def check_3f6dbab5c7fe_17 : Rule := ⟨"市农业农村、林业园林、水务等行政管理部门", .strengthen, "饮用水水源保护区、准保护区以及汇水区域的农业面源污染控制"⟩
theorem rule_3f6dbab5c7fe_17 (e : Evidence) :
    review check_3f6dbab5c7fe_17 e = .missing ↔ gap check_3f6dbab5c7fe_17 e :=
  gap_iff check_3f6dbab5c7fe_17 e
example : tests check_3f6dbab5c7fe_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
