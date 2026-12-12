import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十九条（节选）　施工单位应当开展事故隐患排查治理，
开展活动
-/
def check_27bf1934bd0d_29 : Rule := ⟨"施工单位", .conduct, "事故隐患排查治理"⟩
theorem rule_27bf1934bd0d_29 (e : Evidence) :
    review check_27bf1934bd0d_29 e = .missing ↔ gap check_27bf1934bd0d_29 e :=
  gap_iff check_27bf1934bd0d_29 e
example : tests check_27bf1934bd0d_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第九条（节选）　市场监督管理部门和有关主管部门应当加强督促、指导和帮助。
加强工作
-/
def check_4fa737f7272e_9 : Rule := ⟨"市场监督管理部门和有关主管部门", .strengthen, "督促、指导和帮助"⟩
theorem rule_4fa737f7272e_9 (e : Evidence) :
    review check_4fa737f7272e_9 e = .missing ↔ gap check_4fa737f7272e_9 e :=
  gap_iff check_4fa737f7272e_9 e
example : tests check_4fa737f7272e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第二十一条（节选）　县级以上人民政府企业负担监督主管部门、发展改革、财政、市场监督管理、审计等部门以及监察机关应当加强对违法增加企业负担行为的监督检查，
加强工作
-/
def check_9c6fca3bdf23_21 : Rule := ⟨"县级以上人民政府企业负担监督主管部门、发展改革、财政、市场监督管理、审计等部门以及监察机关", .strengthen, "对违法增加企业负担行为的监督检查"⟩
theorem rule_9c6fca3bdf23_21 (e : Evidence) :
    review check_9c6fca3bdf23_21 e = .missing ↔ gap check_9c6fca3bdf23_21 e :=
  gap_iff check_9c6fca3bdf23_21 e
example : tests check_9c6fca3bdf23_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三十一条（节选）　政府有关部门应当加强对公用企事业单位运营的监督管理。
加强工作
-/
def check_abfeea60a4d5_31 : Rule := ⟨"政府有关部门", .strengthen, "对公用企事业单位运营的监督管理"⟩
theorem rule_abfeea60a4d5_31 (e : Evidence) :
    review check_abfeea60a4d5_31 e = .missing ↔ gap check_abfeea60a4d5_31 e :=
  gap_iff check_abfeea60a4d5_31 e
example : tests check_abfeea60a4d5_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第七条（节选）　广播电视、新闻出版单位以及其他机关、团体、企业事业单位应当开展义务植树的宣传教育，
开展活动
-/
def check_2928b3afe208_7 : Rule := ⟨"广播电视、新闻出版单位以及其他机关、团体、企业事业单位", .conduct, "义务植树的宣传教育"⟩
theorem rule_2928b3afe208_7 (e : Evidence) :
    review check_2928b3afe208_7 e = .missing ↔ gap check_2928b3afe208_7 e :=
  gap_iff check_2928b3afe208_7 e
example : tests check_2928b3afe208_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十条（节选）　县（市、区）、乡（镇）人民政府应当加强对农村公路上超限超载运输行为的治理，
加强工作
-/
def check_831da815302e_60 : Rule := ⟨"县（市、区）、乡（镇）人民政府", .strengthen, "对农村公路上超限超载运输行为的治理"⟩
theorem rule_831da815302e_60 (e : Evidence) :
    review check_831da815302e_60 e = .missing ↔ gap check_831da815302e_60 e :=
  gap_iff check_831da815302e_60 e
example : tests check_831da815302e_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十条（节选）　交通运输管理部门、公安机关交通管理部门应当加强对公路的巡查，
加强工作
-/
def check_ce5dd1c93fb7_10 : Rule := ⟨"交通运输管理部门、公安机关交通管理部门", .strengthen, "对公路的巡查"⟩
theorem rule_ce5dd1c93fb7_10 (e : Evidence) :
    review check_ce5dd1c93fb7_10 e = .missing ↔ gap check_ce5dd1c93fb7_10 e :=
  gap_iff check_ce5dd1c93fb7_10 e
example : tests check_ce5dd1c93fb7_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第六条（节选）　各级人民检察院应当加强对办理涉及军人军属权益案件的法律监督，
加强工作
-/
def check_e2edd1c806f3_6 : Rule := ⟨"各级人民检察院", .strengthen, "对办理涉及军人军属权益案件的法律监督"⟩
theorem rule_e2edd1c806f3_6 (e : Evidence) :
    review check_e2edd1c806f3_6 e = .missing ↔ gap check_e2edd1c806f3_6 e :=
  gap_iff check_e2edd1c806f3_6 e
example : tests check_e2edd1c806f3_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四条（节选）　各级人民政府应当加强对农业机械化工作的领导，
加强工作
-/
def check_da1a1e9ed21e_4 : Rule := ⟨"各级人民政府", .strengthen, "对农业机械化工作的领导"⟩
theorem rule_da1a1e9ed21e_4 (e : Evidence) :
    review check_da1a1e9ed21e_4 e = .missing ↔ gap check_da1a1e9ed21e_4 e :=
  gap_iff check_da1a1e9ed21e_4 e
example : tests check_da1a1e9ed21e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十一条（节选）　县级以上人民政府农业、林业主管部门应当加强对野生植物的监测、保护、研究和利用，
加强工作
-/
def check_9daca2d18a89_21 : Rule := ⟨"县级以上人民政府农业、林业主管部门", .strengthen, "对野生植物的监测、保护、研究和利用"⟩
theorem rule_9daca2d18a89_21 (e : Evidence) :
    review check_9daca2d18a89_21 e = .missing ↔ gap check_9daca2d18a89_21 e :=
  gap_iff check_9daca2d18a89_21 e
example : tests check_9daca2d18a89_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十条（节选）　设区的市、县级人民政府农业农村主管部门应当加强地方特色农作物种质资源的保护。
加强工作
-/
def check_71ae564d8fc3_10 : Rule := ⟨"设区的市、县级人民政府农业农村主管部门", .strengthen, "地方特色农作物种质资源的保护"⟩
theorem rule_71ae564d8fc3_10 (e : Evidence) :
    review check_71ae564d8fc3_10 e = .missing ↔ gap check_71ae564d8fc3_10 e :=
  gap_iff check_71ae564d8fc3_10 e
example : tests check_71ae564d8fc3_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十七条（节选）　县级人民政府水行政主管部门和乡镇水利服务机构应当加强对农田水利工程建设的指导和监督，
加强工作
-/
def check_be3134af0827_17 : Rule := ⟨"县级人民政府水行政主管部门和乡镇水利服务机构", .strengthen, "对农田水利工程建设的指导和监督"⟩
theorem rule_be3134af0827_17 (e : Evidence) :
    review check_be3134af0827_17 e = .missing ↔ gap check_be3134af0827_17 e :=
  gap_iff check_be3134af0827_17 e
example : tests check_be3134af0827_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十四条（节选）　县级以上地方各级人民代表大会常务委员会代表工作机构应当加强代表履职学习培训，
加强工作
-/
def check_69e05ddb7c53_14 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会代表工作机构", .strengthen, "代表履职学习培训"⟩
theorem rule_69e05ddb7c53_14 (e : Evidence) :
    review check_69e05ddb7c53_14 e = .missing ↔ gap check_69e05ddb7c53_14 e :=
  gap_iff check_69e05ddb7c53_14 e
example : tests check_69e05ddb7c53_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十一条（节选）　承办单位应当加强对代表建议、批评和意见的综合分析，
加强工作
-/
def check_69e05ddb7c53_21 : Rule := ⟨"承办单位", .strengthen, "对代表建议、批评和意见的综合分析"⟩
theorem rule_69e05ddb7c53_21 (e : Evidence) :
    review check_69e05ddb7c53_21 e = .missing ↔ gap check_69e05ddb7c53_21 e :=
  gap_iff check_69e05ddb7c53_21 e
example : tests check_69e05ddb7c53_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十五条（节选）　地质灾害易发区县、乡两级人民政府应当加强群测群防的组织领导，
加强工作
-/
def check_7ae6630cecfb_15 : Rule := ⟨"地质灾害易发区县、乡两级人民政府", .strengthen, "群测群防的组织领导"⟩
theorem rule_7ae6630cecfb_15 (e : Evidence) :
    review check_7ae6630cecfb_15 e = .missing ↔ gap check_7ae6630cecfb_15 e :=
  gap_iff check_7ae6630cecfb_15 e
example : tests check_7ae6630cecfb_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十八条（节选）　设区的市、县（市）人民政府应当加强城乡建设用地市场调节，
加强工作
-/
def check_a99591739121_28 : Rule := ⟨"设区的市、县（市）人民政府", .strengthen, "城乡建设用地市场调节"⟩
theorem rule_a99591739121_28 (e : Evidence) :
    review check_a99591739121_28 e = .missing ↔ gap check_a99591739121_28 e :=
  gap_iff check_a99591739121_28 e
example : tests check_a99591739121_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十二条（节选）　接收单位应当组织相关部门对没收建筑物和其他设施是否符合法律法规规定、是否具有可利用价值进行综合评估。
组织活动
-/
def check_a99591739121_52 : Rule := ⟨"接收单位", .organize, "相关部门对没收建筑物和其他设施是否符合法律法规规定、是否具有可利用价值进行综合评估"⟩
theorem rule_a99591739121_52 (e : Evidence) :
    review check_a99591739121_52 e = .missing ↔ gap check_a99591739121_52 e :=
  gap_iff check_a99591739121_52 e
example : tests check_a99591739121_52 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二十三条（节选）　气象主管机构应当加强对本行政区域内防雷减灾工作的管理、监督，
加强工作
-/
def check_f9cd050fb1b9_23 : Rule := ⟨"气象主管机构", .strengthen, "对本行政区域内防雷减灾工作的管理、监督"⟩
theorem rule_f9cd050fb1b9_23 (e : Evidence) :
    review check_f9cd050fb1b9_23 e = .missing ↔ gap check_f9cd050fb1b9_23 e :=
  gap_iff check_f9cd050fb1b9_23 e
example : tests check_f9cd050fb1b9_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第二十九条（节选）　县级以上人民政府交通运输主管部门应当加强对营运车船燃料消耗检测的监督管理，
加强工作
-/
def check_c18e0e5a40f5_29 : Rule := ⟨"县级以上人民政府交通运输主管部门", .strengthen, "对营运车船燃料消耗检测的监督管理"⟩
theorem rule_c18e0e5a40f5_29 (e : Evidence) :
    review check_c18e0e5a40f5_29 e = .missing ↔ gap check_c18e0e5a40f5_29 e :=
  gap_iff check_c18e0e5a40f5_29 e
example : tests check_c18e0e5a40f5_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十一条（节选）　县级以上人民政府应当加强野生动物栖息地保护，
加强工作
-/
def check_ef334dbfde52_11 : Rule := ⟨"县级以上人民政府", .strengthen, "野生动物栖息地保护"⟩
theorem rule_ef334dbfde52_11 (e : Evidence) :
    review check_ef334dbfde52_11 e = .missing ↔ gap check_ef334dbfde52_11 e :=
  gap_iff check_ef334dbfde52_11 e
example : tests check_ef334dbfde52_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第四十五条（节选）　财政、审计行政主管部门应当加强防洪费用、水利建设基金等专项资金使用情况的监督检查和专项审计，
加强工作
-/
def check_b5d1a5ca8b9e_45 : Rule := ⟨"财政、审计行政主管部门", .strengthen, "防洪费用、水利建设基金等专项资金使用情况的监督检查和专项审计"⟩
theorem rule_b5d1a5ca8b9e_45 (e : Evidence) :
    review check_b5d1a5ca8b9e_45 e = .missing ↔ gap check_b5d1a5ca8b9e_45 e :=
  gap_iff check_b5d1a5ca8b9e_45 e
example : tests check_b5d1a5ca8b9e_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十七条（节选）　九江市人民政府、风景区所在地县级人民政府应当加强道路、水电、通信、医疗、停车场、无障碍设施、游客服务中心等旅游配套设施建设，
加强工作
-/
def check_7ccb75805a56_27 : Rule := ⟨"九江市人民政府、风景区所在地县级人民政府", .strengthen, "道路、水电、通信、医疗、停车场、无障碍设施、游客服务中心等旅游配套设施建设"⟩
theorem rule_7ccb75805a56_27 (e : Evidence) :
    review check_7ccb75805a56_27 e = .missing ↔ gap check_7ccb75805a56_27 e :=
  gap_iff check_7ccb75805a56_27 e
example : tests check_7ccb75805a56_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十一条（节选）　县级以上人民政府应当加强区域合作和交流，
加强工作
-/
def check_6acfc96cd556_21 : Rule := ⟨"县级以上人民政府", .strengthen, "区域合作和交流"⟩
theorem rule_6acfc96cd556_21 (e : Evidence) :
    review check_6acfc96cd556_21 e = .missing ↔ gap check_6acfc96cd556_21 e :=
  gap_iff check_6acfc96cd556_21 e
example : tests check_6acfc96cd556_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第六条（节选）　省人民政府自然资源、财政、发展改革、住房和城乡建设、人力资源和社会保障、农业农村、林业等有关部门应当加强对征收土地相关工作的指导和监督检查。
加强工作
-/
def check_d6a105acbdd2_6 : Rule := ⟨"省人民政府自然资源、财政、发展改革、住房和城乡建设、人力资源和社会保障、农业农村、林业等有关部门", .strengthen, "对征收土地相关工作的指导和监督检查"⟩
theorem rule_d6a105acbdd2_6 (e : Evidence) :
    review check_d6a105acbdd2_6 e = .missing ↔ gap check_d6a105acbdd2_6 e :=
  gap_iff check_d6a105acbdd2_6 e
example : tests check_d6a105acbdd2_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当组织开展征收土地社会稳定风险评估，
组织开展活动
-/
def check_d6a105acbdd2_12 : Rule := ⟨"设区的市、县（市、区）人民政府", .organizeConduct, "征收土地社会稳定风险评估"⟩
theorem rule_d6a105acbdd2_12 (e : Evidence) :
    review check_d6a105acbdd2_12 e = .missing ↔ gap check_d6a105acbdd2_12 e :=
  gap_iff check_d6a105acbdd2_12 e
example : tests check_d6a105acbdd2_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第四十六条（节选）　机关、团体、企业事业单位应当加强数据领域相关知识和技术的宣传、教育、培训，
加强工作
-/
def check_bd71bb2d39e5_46 : Rule := ⟨"机关、团体、企业事业单位", .strengthen, "数据领域相关知识和技术的宣传、教育、培训"⟩
theorem rule_bd71bb2d39e5_46 (e : Evidence) :
    review check_bd71bb2d39e5_46 e = .missing ↔ gap check_bd71bb2d39e5_46 e :=
  gap_iff check_bd71bb2d39e5_46 e
example : tests check_bd71bb2d39e5_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十条（节选）　无线电管理机构应当组织对本辖区内无线电信号实施监测，
组织活动
-/
def check_7afb6123e475_30 : Rule := ⟨"无线电管理机构", .organize, "对本辖区内无线电信号实施监测"⟩
theorem rule_7afb6123e475_30 (e : Evidence) :
    review check_7afb6123e475_30 e = .missing ↔ gap check_7afb6123e475_30 e :=
  gap_iff check_7afb6123e475_30 e
example : tests check_7afb6123e475_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十一条（节选）　网信、公安、教育、文化和旅游、新闻出版、广播电视、电影、卫生健康、市场监督管理、通信管理等部门应当加强对未成年人网络保护工作的监督检查，
加强工作
-/
def check_83579ad42747_41 : Rule := ⟨"网信、公安、教育、文化和旅游、新闻出版、广播电视、电影、卫生健康、市场监督管理、通信管理等部门", .strengthen, "对未成年人网络保护工作的监督检查"⟩
theorem rule_83579ad42747_41 (e : Evidence) :
    review check_83579ad42747_41 e = .missing ↔ gap check_83579ad42747_41 e :=
  gap_iff check_83579ad42747_41 e
example : tests check_83579ad42747_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十二条（节选）　省、设区的市人民政府标准化主管部门应当组织标准化技术委员会承担地方标准的起草、技术审查工作。
组织活动
-/
def check_21da0d8f9015_12 : Rule := ⟨"省、设区的市人民政府标准化主管部门", .organize, "标准化技术委员会承担地方标准的起草、技术审查工作"⟩
theorem rule_21da0d8f9015_12 (e : Evidence) :
    review check_21da0d8f9015_12 e = .missing ↔ gap check_21da0d8f9015_12 e :=
  gap_iff check_21da0d8f9015_12 e
example : tests check_21da0d8f9015_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十五条（节选）　机关、团体、企业事业单位和其他组织应当加强办公自动化系统、业务系统归档功能建设和电子档案管理信息系统建设，
加强工作
-/
def check_df63097d177b_45 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "办公自动化系统、业务系统归档功能建设和电子档案管理信息系统建设"⟩
theorem rule_df63097d177b_45 (e : Evidence) :
    review check_df63097d177b_45 e = .missing ↔ gap check_df63097d177b_45 e :=
  gap_iff check_df63097d177b_45 e
example : tests check_df63097d177b_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第七条（节选）　武夷山国家公园管理机构和所在地设区的市、县（市、区）、乡（镇）人民政府、街道办事处及有关部门应当加强武夷山国家公园保护的宣传教育工作，
加强工作
-/
def check_48e7f3ed55fa_7 : Rule := ⟨"武夷山国家公园管理机构和所在地设区的市、县（市、区）、乡（镇）人民政府、街道办事处及有关部门", .strengthen, "武夷山国家公园保护的宣传教育工作"⟩
theorem rule_48e7f3ed55fa_7 (e : Evidence) :
    review check_48e7f3ed55fa_7 e = .missing ↔ gap check_48e7f3ed55fa_7 e :=
  gap_iff check_48e7f3ed55fa_7 e
example : tests check_48e7f3ed55fa_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十六条（节选）　文化和旅游、新闻出版、广播电视、电影等部门和单位应当加强对残疾人事业、残疾人自强模范和扶残助残先进事迹的宣传，
加强工作
-/
def check_2d81521eaaf1_26 : Rule := ⟨"文化和旅游、新闻出版、广播电视、电影等部门和单位", .strengthen, "对残疾人事业、残疾人自强模范和扶残助残先进事迹的宣传"⟩
theorem rule_2d81521eaaf1_26 (e : Evidence) :
    review check_2d81521eaaf1_26 e = .missing ↔ gap check_2d81521eaaf1_26 e :=
  gap_iff check_2d81521eaaf1_26 e
example : tests check_2d81521eaaf1_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府及有关部门应当加强城市排水（涝）管网、排涝泵站等建设、维护、改造，
加强工作
-/
def check_161f3c56700e_18 : Rule := ⟨"设区的市、县（市、区）人民政府及有关部门", .strengthen, "城市排水（涝）管网、排涝泵站等建设、维护、改造"⟩
theorem rule_161f3c56700e_18 (e : Evidence) :
    review check_161f3c56700e_18 e = .missing ↔ gap check_161f3c56700e_18 e :=
  gap_iff check_161f3c56700e_18 e
example : tests check_161f3c56700e_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十四条（节选）　县级以上人民政府水行政主管部门应当加强对水利工程安全的监督管理，
加强工作
-/
def check_1719c6a94816_14 : Rule := ⟨"县级以上人民政府水行政主管部门", .strengthen, "对水利工程安全的监督管理"⟩
theorem rule_1719c6a94816_14 (e : Evidence) :
    review check_1719c6a94816_14 e = .missing ↔ gap check_1719c6a94816_14 e :=
  gap_iff check_1719c6a94816_14 e
example : tests check_1719c6a94816_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第九条（节选）　县级以上人民政府应当加强对航道和港口公用基础设施、水利工程、市政工程、环保设施等建设计划和项目的协调，
加强工作
-/
def check_44737141bb83_9 : Rule := ⟨"县级以上人民政府", .strengthen, "对航道和港口公用基础设施、水利工程、市政工程、环保设施等建设计划和项目的协调"⟩
theorem rule_44737141bb83_9 (e : Evidence) :
    review check_44737141bb83_9 e = .missing ↔ gap check_44737141bb83_9 e :=
  gap_iff check_44737141bb83_9 e
example : tests check_44737141bb83_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十二条（节选）　港口所在地设区的市、县级人民政府应当组织交通运输、环境卫生、生态环境、住房和城乡建设等部门，
组织活动
-/
def check_44737141bb83_22 : Rule := ⟨"港口所在地设区的市、县级人民政府", .organize, "交通运输、环境卫生、生态环境、住房和城乡建设等部门"⟩
theorem rule_44737141bb83_22 (e : Evidence) :
    review check_44737141bb83_22 e = .missing ↔ gap check_44737141bb83_22 e :=
  gap_iff check_44737141bb83_22 e
example : tests check_44737141bb83_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门应当加强河道管理范围内的运砂监督管理工作，
加强工作
-/
def check_7414f8ad09ff_35 : Rule := ⟨"县级以上人民政府水行政主管部门", .strengthen, "河道管理范围内的运砂监督管理工作"⟩
theorem rule_7414f8ad09ff_35 (e : Evidence) :
    review check_7414f8ad09ff_35 e = .missing ↔ gap check_7414f8ad09ff_35 e :=
  gap_iff check_7414f8ad09ff_35 e
example : tests check_7414f8ad09ff_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三十五条（节选）　鄱阳湖湿地区域人民政府应当加强水土保持和湿地植被保护与恢复工作，
加强工作
-/
def check_017f367cf7cb_35 : Rule := ⟨"鄱阳湖湿地区域人民政府", .strengthen, "水土保持和湿地植被保护与恢复工作"⟩
theorem rule_017f367cf7cb_35 (e : Evidence) :
    review check_017f367cf7cb_35 e = .missing ↔ gap check_017f367cf7cb_35 e :=
  gap_iff check_017f367cf7cb_35 e
example : tests check_017f367cf7cb_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第七条（节选）　烟叶产区的人民政府和烟草专卖主管部门应当加强烟叶种植规划和收购计划的管理，
加强工作
-/
def check_e30e448815a4_7 : Rule := ⟨"烟叶产区的人民政府和烟草专卖主管部门", .strengthen, "烟叶种植规划和收购计划的管理"⟩
theorem rule_e30e448815a4_7 (e : Evidence) :
    review check_e30e448815a4_7 e = .missing ↔ gap check_e30e448815a4_7 e :=
  gap_iff check_e30e448815a4_7 e
example : tests check_e30e448815a4_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四条（节选）　县级以上人民政府应当加强对特种设备安全工作的领导，
加强工作
-/
def check_b111b306bc3f_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对特种设备安全工作的领导"⟩
theorem rule_b111b306bc3f_4 (e : Evidence) :
    review check_b111b306bc3f_4 e = .missing ↔ gap check_b111b306bc3f_4 e :=
  gap_iff check_b111b306bc3f_4 e
example : tests check_b111b306bc3f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强对在用机动车尾气污染的防治，
加强工作
-/
def check_d9d8aef24565_39 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对在用机动车尾气污染的防治"⟩
theorem rule_d9d8aef24565_39 (e : Evidence) :
    review check_d9d8aef24565_39 e = .missing ↔ gap check_d9d8aef24565_39 e :=
  gap_iff check_d9d8aef24565_39 e
example : tests check_d9d8aef24565_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十二条（节选）　学校应当开展生活垃圾减量、分类知识的普及和实践活动。
开展活动
-/
def check_65e1f07e5d9b_42 : Rule := ⟨"学校", .conduct, "生活垃圾减量、分类知识的普及和实践活动"⟩
theorem rule_65e1f07e5d9b_42 (e : Evidence) :
    review check_65e1f07e5d9b_42 e = .missing ↔ gap check_65e1f07e5d9b_42 e :=
  gap_iff check_65e1f07e5d9b_42 e
example : tests check_65e1f07e5d9b_42 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第十五条（节选）　电信业务经营者应当加强对电信业务代理商的管理，
加强工作
-/
def check_e12f1ac97a7b_15 : Rule := ⟨"电信业务经营者", .strengthen, "对电信业务代理商的管理"⟩
theorem rule_e12f1ac97a7b_15 (e : Evidence) :
    review check_e12f1ac97a7b_15 e = .missing ↔ gap check_e12f1ac97a7b_15 e :=
  gap_iff check_e12f1ac97a7b_15 e
example : tests check_e12f1ac97a7b_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十四条（节选）　司法行政部门应当加强人民调解委员会建设；
加强工作
-/
def check_0c592052d1b8_14 : Rule := ⟨"司法行政部门", .strengthen, "人民调解委员会建设"⟩
theorem rule_0c592052d1b8_14 (e : Evidence) :
    review check_0c592052d1b8_14 e = .missing ↔ gap check_0c592052d1b8_14 e :=
  gap_iff check_0c592052d1b8_14 e
example : tests check_0c592052d1b8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十一条（节选）　禁毒委员会应当组织公安、司法行政、教育、卫生等部门，
组织活动
-/
def check_e7b1b9dea823_11 : Rule := ⟨"禁毒委员会", .organize, "公安、司法行政、教育、卫生等部门"⟩
theorem rule_e7b1b9dea823_11 (e : Evidence) :
    review check_e7b1b9dea823_11 e = .missing ↔ gap check_e7b1b9dea823_11 e :=
  gap_iff check_e7b1b9dea823_11 e
example : tests check_e7b1b9dea823_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十一条（节选）　影视生产、发行和放映机构应当加强科普影视作品的制作、发行和放映；
加强工作
-/
def check_3e9b7ef3c1a1_21 : Rule := ⟨"影视生产、发行和放映机构", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_3e9b7ef3c1a1_21 (e : Evidence) :
    review check_3e9b7ef3c1a1_21 e = .missing ↔ gap check_3e9b7ef3c1a1_21 e :=
  gap_iff check_3e9b7ef3c1a1_21 e
example : tests check_3e9b7ef3c1a1_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十条（节选）　省、设区的市人民政府及有关部门应当加强基础研究能力建设，
加强工作
-/
def check_c0971a342a03_10 : Rule := ⟨"省、设区的市人民政府及有关部门", .strengthen, "基础研究能力建设"⟩
theorem rule_c0971a342a03_10 (e : Evidence) :
    review check_c0971a342a03_10 e = .missing ↔ gap check_c0971a342a03_10 e :=
  gap_iff check_c0971a342a03_10 e
example : tests check_c0971a342a03_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第四十六条（节选）　省、设区的市人民政府应当加强协同创新，
加强工作
-/
def check_c0971a342a03_46 : Rule := ⟨"省、设区的市人民政府", .strengthen, "协同创新"⟩
theorem rule_c0971a342a03_46 (e : Evidence) :
    review check_c0971a342a03_46 e = .missing ↔ gap check_c0971a342a03_46 e :=
  gap_iff check_c0971a342a03_46 e
example : tests check_c0971a342a03_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第十四条（节选）　税务机关、财政部门和人民银行等单位应当加强财税库银联网系统运维管理，
加强工作
-/
def check_10edd4804f41_14 : Rule := ⟨"税务机关、财政部门和人民银行等单位", .strengthen, "财税库银联网系统运维管理"⟩
theorem rule_10edd4804f41_14 (e : Evidence) :
    review check_10edd4804f41_14 e = .missing ↔ gap check_10edd4804f41_14 e :=
  gap_iff check_10edd4804f41_14 e
example : tests check_10edd4804f41_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十七条（节选）　血防专业机构应当加强对血防药品的监督管理，
加强工作
-/
def check_aa4bd11ffd86_27 : Rule := ⟨"血防专业机构", .strengthen, "对血防药品的监督管理"⟩
theorem rule_aa4bd11ffd86_27 (e : Evidence) :
    review check_aa4bd11ffd86_27 e = .missing ↔ gap check_aa4bd11ffd86_27 e :=
  gap_iff check_aa4bd11ffd86_27 e
example : tests check_aa4bd11ffd86_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十条（节选）　行政执法监督机构应当加强对行政执法主体资格的管理，
加强工作
-/
def check_a6f93a69e05a_10 : Rule := ⟨"行政执法监督机构", .strengthen, "对行政执法主体资格的管理"⟩
theorem rule_a6f93a69e05a_10 (e : Evidence) :
    review check_a6f93a69e05a_10 e = .missing ↔ gap check_a6f93a69e05a_10 e :=
  gap_iff check_a6f93a69e05a_10 e
example : tests check_a6f93a69e05a_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十八条（节选）　省水行政主管部门应当加强灌区内水利工程的岁修检查。
加强工作
-/
def check_8b6d3b098901_18 : Rule := ⟨"省水行政主管部门", .strengthen, "灌区内水利工程的岁修检查"⟩
theorem rule_8b6d3b098901_18 (e : Evidence) :
    review check_8b6d3b098901_18 e = .missing ↔ gap check_8b6d3b098901_18 e :=
  gap_iff check_8b6d3b098901_18 e
example : tests check_8b6d3b098901_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十五条（节选）　邮政管理部门应当加强对本行政区域内邮政普遍服务和邮政市场的监督管理，
加强工作
-/
def check_16f0dc247c9c_45 : Rule := ⟨"邮政管理部门", .strengthen, "对本行政区域内邮政普遍服务和邮政市场的监督管理"⟩
theorem rule_16f0dc247c9c_45 (e : Evidence) :
    review check_16f0dc247c9c_45 e = .missing ↔ gap check_16f0dc247c9c_45 e :=
  gap_iff check_16f0dc247c9c_45 e
example : tests check_16f0dc247c9c_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十条（节选）　县级以上人民政府应当加强湿地生态修复和保护工作，
加强工作
-/
def check_cee3b18c0e6e_20 : Rule := ⟨"县级以上人民政府", .strengthen, "湿地生态修复和保护工作"⟩
theorem rule_cee3b18c0e6e_20 (e : Evidence) :
    review check_cee3b18c0e6e_20 e = .missing ↔ gap check_cee3b18c0e6e_20 e :=
  gap_iff check_cee3b18c0e6e_20 e
example : tests check_cee3b18c0e6e_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
