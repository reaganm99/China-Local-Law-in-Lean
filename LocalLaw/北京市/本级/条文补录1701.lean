import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十五条（节选）　市人民政府、保护对象所在地的区人民政府及其有关部门应当加强对北京中轴线保护区域内业态的引导，
加强工作
-/
def check_b7cac74d8305_25 : Rule := ⟨"市人民政府、保护对象所在地的区人民政府及其有关部门", .strengthen, "对北京中轴线保护区域内业态的引导"⟩
theorem rule_b7cac74d8305_25 (e : Evidence) :
    review check_b7cac74d8305_25 e = .missing ↔ gap check_b7cac74d8305_25 e :=
  gap_iff check_b7cac74d8305_25 e
example : tests check_b7cac74d8305_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十条（节选）　市科学技术、教育、卫生健康、经济和信息化等部门应当加强科研诚信建设，
加强工作
-/
def check_a06ed38236a5_60 : Rule := ⟨"市科学技术、教育、卫生健康、经济和信息化等部门", .strengthen, "科研诚信建设"⟩
theorem rule_a06ed38236a5_60 (e : Evidence) :
    review check_a06ed38236a5_60 e = .missing ↔ gap check_a06ed38236a5_60 e :=
  gap_iff check_a06ed38236a5_60 e
example : tests check_a06ed38236a5_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十二条（节选）　市人民政府及其有关部门应当加强科学技术普及基础设施和能力建设，
加强工作
-/
def check_a06ed38236a5_62 : Rule := ⟨"市人民政府及其有关部门", .strengthen, "科学技术普及基础设施和能力建设"⟩
theorem rule_a06ed38236a5_62 (e : Evidence) :
    review check_a06ed38236a5_62 e = .missing ↔ gap check_a06ed38236a5_62 e :=
  gap_iff check_a06ed38236a5_62 e
example : tests check_a06ed38236a5_62 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十四条（节选）　市、区教育、人力资源和社会保障、卫生健康、中医药等部门应当组织开展中医药毕业后教育，
组织开展活动
-/
def check_45fd5cbb52ca_34 : Rule := ⟨"市、区教育、人力资源和社会保障、卫生健康、中医药等部门", .organizeConduct, "中医药毕业后教育"⟩
theorem rule_45fd5cbb52ca_34 (e : Evidence) :
    review check_45fd5cbb52ca_34 e = .missing ↔ gap check_45fd5cbb52ca_34 e :=
  gap_iff check_45fd5cbb52ca_34 e
example : tests check_45fd5cbb52ca_34 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十九条（节选）　涉农区、乡镇人民政府应当加强农村公共法律服务，
加强工作
-/
def check_9233738b5baf_49 : Rule := ⟨"涉农区、乡镇人民政府", .strengthen, "农村公共法律服务"⟩
theorem rule_9233738b5baf_49 (e : Evidence) :
    review check_9233738b5baf_49 e = .missing ↔ gap check_9233738b5baf_49 e :=
  gap_iff check_9233738b5baf_49 e
example : tests check_9233738b5baf_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第四条（节选）　市、区人民政府应当加强对科技成果转化工作的领导，
加强工作
-/
def check_832c2986d018_4 : Rule := ⟨"市、区人民政府", .strengthen, "对科技成果转化工作的领导"⟩
theorem rule_832c2986d018_4 (e : Evidence) :
    review check_832c2986d018_4 e = .missing ↔ gap check_832c2986d018_4 e :=
  gap_iff check_832c2986d018_4 e
example : tests check_832c2986d018_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第五条（节选）　市、区人民政府应当加强对本行政区域内医院安全秩序管理工作的领导，
加强工作
-/
def check_407049c81aa3_5 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域内医院安全秩序管理工作的领导"⟩
theorem rule_407049c81aa3_5 (e : Evidence) :
    review check_407049c81aa3_5 e = .missing ↔ gap check_407049c81aa3_5 e :=
  gap_iff check_407049c81aa3_5 e
example : tests check_407049c81aa3_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第五条（节选）　市、区人民政府应当加强对本行政区域内危险废物污染环境防治工作的组织领导，
加强工作
-/
def check_e7a45bffd17e_5 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域内危险废物污染环境防治工作的组织领导"⟩
theorem rule_e7a45bffd17e_5 (e : Evidence) :
    review check_e7a45bffd17e_5 e = .missing ↔ gap check_e7a45bffd17e_5 e :=
  gap_iff check_e7a45bffd17e_5 e
example : tests check_e7a45bffd17e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六十九条（节选）　市人民代表大会常务委员会应当加强备案审查信息平台的建设；
加强工作
-/
def check_40a96db71e92_69 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "备案审查信息平台的建设"⟩
theorem rule_40a96db71e92_69 (e : Evidence) :
    review check_40a96db71e92_69 e = .missing ↔ gap check_40a96db71e92_69 e :=
  gap_iff check_40a96db71e92_69 e
example : tests check_40a96db71e92_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第四条（节选）　市、区人民政府应当加强国际交往语言环境建设工作，
加强工作
-/
def check_e7e0c051a5c6_4 : Rule := ⟨"市、区人民政府", .strengthen, "国际交往语言环境建设工作"⟩
theorem rule_e7e0c051a5c6_4 (e : Evidence) :
    review check_e7e0c051a5c6_4 e = .missing ↔ gap check_e7e0c051a5c6_4 e :=
  gap_iff check_e7e0c051a5c6_4 e
example : tests check_e7e0c051a5c6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十三条（节选）　市、区政府外事部门应当加强对公共场所外语标识设置、使用情况的日常监测。
加强工作
-/
def check_e7e0c051a5c6_23 : Rule := ⟨"市、区政府外事部门", .strengthen, "对公共场所外语标识设置、使用情况的日常监测"⟩
theorem rule_e7e0c051a5c6_23 (e : Evidence) :
    review check_e7e0c051a5c6_23 e = .missing ↔ gap check_e7e0c051a5c6_23 e :=
  gap_iff check_e7e0c051a5c6_23 e
example : tests check_e7e0c051a5c6_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十四条（节选）　交通、文化和旅游、体育、商务、卫生健康、园林绿化、公安、应急管理、金融、邮政、文物、通信管理等部门应当加强对本行业、本系统公共场所设置、使用外语标识的监督管理，
加强工作
-/
def check_e7e0c051a5c6_24 : Rule := ⟨"交通、文化和旅游、体育、商务、卫生健康、园林绿化、公安、应急管理、金融、邮政、文物、通信管理等部门", .strengthen, "对本行业、本系统公共场所设置、使用外语标识的监督管理"⟩
theorem rule_e7e0c051a5c6_24 (e : Evidence) :
    review check_e7e0c051a5c6_24 e = .missing ↔ gap check_e7e0c051a5c6_24 e :=
  gap_iff check_e7e0c051a5c6_24 e
example : tests check_e7e0c051a5c6_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第九条（节选）　市和区、县文化行政主管部门应当加强对社区、村内图书馆（室）的业务指导。
加强工作
-/
def check_f4d13b260f20_9 : Rule := ⟨"市和区、县文化行政主管部门", .strengthen, "对社区、村内图书馆（室）的业务指导"⟩
theorem rule_f4d13b260f20_9 (e : Evidence) :
    review check_f4d13b260f20_9 e = .missing ↔ gap check_f4d13b260f20_9 e :=
  gap_iff check_f4d13b260f20_9 e
example : tests check_f4d13b260f20_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十条（节选）　市、区人民政府有关部门应当加强对实施主体编制实施方案的指导。
加强工作
-/
def check_491eeed24ef3_40 : Rule := ⟨"市、区人民政府有关部门", .strengthen, "对实施主体编制实施方案的指导"⟩
theorem rule_491eeed24ef3_40 (e : Evidence) :
    review check_491eeed24ef3_40 e = .missing ↔ gap check_491eeed24ef3_40 e :=
  gap_iff check_491eeed24ef3_40 e
example : tests check_491eeed24ef3_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十四条（节选）　市、区人民政府应当加强相关财政资金的统筹利用，
加强工作
-/
def check_491eeed24ef3_54 : Rule := ⟨"市、区人民政府", .strengthen, "相关财政资金的统筹利用"⟩
theorem rule_491eeed24ef3_54 (e : Evidence) :
    review check_491eeed24ef3_54 e = .missing ↔ gap check_491eeed24ef3_54 e :=
  gap_iff check_491eeed24ef3_54 e
example : tests check_491eeed24ef3_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十九条（节选）　乡、镇人民政府和区土地行政主管部门应当加强对基本农田的监督管理，
加强工作
-/
def check_afff081e271e_19 : Rule := ⟨"乡、镇人民政府和区土地行政主管部门", .strengthen, "对基本农田的监督管理"⟩
theorem rule_afff081e271e_19 (e : Evidence) :
    review check_afff081e271e_19 e = .missing ↔ gap check_afff081e271e_19 e :=
  gap_iff check_afff081e271e_19 e
example : tests check_afff081e271e_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十八条（节选）　市、区财政部门应当开展保障市场主体公平参与政府采购活动的监督检查，
开展活动
-/
def check_2139762f0f55_18 : Rule := ⟨"市、区财政部门", .conduct, "保障市场主体公平参与政府采购活动的监督检查"⟩
theorem rule_2139762f0f55_18 (e : Evidence) :
    review check_2139762f0f55_18 e = .missing ↔ gap check_2139762f0f55_18 e :=
  gap_iff check_2139762f0f55_18 e
example : tests check_2139762f0f55_18 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十八条（节选）　市、区商务部门和其他有关部门应当加强信息共享，
加强工作
-/
def check_2139762f0f55_38 : Rule := ⟨"市、区商务部门和其他有关部门", .strengthen, "信息共享"⟩
theorem rule_2139762f0f55_38 (e : Evidence) :
    review check_2139762f0f55_38 e = .missing ↔ gap check_2139762f0f55_38 e :=
  gap_iff check_2139762f0f55_38 e
example : tests check_2139762f0f55_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十条（节选）　市、区人民政府应当组织本级负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，
组织活动
-/
def check_714a6aeecc12_40 : Rule := ⟨"市、区人民政府", .organize, "本级负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单"⟩
theorem rule_714a6aeecc12_40 (e : Evidence) :
    review check_714a6aeecc12_40 e = .missing ↔ gap check_714a6aeecc12_40 e :=
  gap_iff check_714a6aeecc12_40 e
example : tests check_714a6aeecc12_40 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十三条（节选）　负有安全生产监督管理职责的部门应当加强对安全生产行政处罚信息的记录、归集、应用和公开，
加强工作
-/
def check_714a6aeecc12_53 : Rule := ⟨"负有安全生产监督管理职责的部门", .strengthen, "对安全生产行政处罚信息的记录、归集、应用和公开"⟩
theorem rule_714a6aeecc12_53 (e : Evidence) :
    review check_714a6aeecc12_53 e = .missing ↔ gap check_714a6aeecc12_53 e :=
  gap_iff check_714a6aeecc12_53 e
example : tests check_714a6aeecc12_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十三条（节选）　市和区、县人民政府应当加强对所属有关部门和下级人民政府实施义务教育工作的监督检查，
加强工作
-/
def check_92bcc0147d61_53 : Rule := ⟨"市和区、县人民政府", .strengthen, "对所属有关部门和下级人民政府实施义务教育工作的监督检查"⟩
theorem rule_92bcc0147d61_53 (e : Evidence) :
    review check_92bcc0147d61_53 e = .missing ↔ gap check_92bcc0147d61_53 e :=
  gap_iff check_92bcc0147d61_53 e
example : tests check_92bcc0147d61_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第三条（节选）　科学技术行政部门应当加强对农业技术推广工作的指导。
加强工作
-/
def check_d0c79d6bb059_3 : Rule := ⟨"科学技术行政部门", .strengthen, "对农业技术推广工作的指导"⟩
theorem rule_d0c79d6bb059_3 (e : Evidence) :
    review check_d0c79d6bb059_3 e = .missing ↔ gap check_d0c79d6bb059_3 e :=
  gap_iff check_d0c79d6bb059_3 e
example : tests check_d0c79d6bb059_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十条（节选）　综合档案馆、专门档案馆和单位档案机构应当加强档案的研究，
加强工作
-/
def check_0a6927abf77a_30 : Rule := ⟨"综合档案馆、专门档案馆和单位档案机构", .strengthen, "档案的研究"⟩
theorem rule_0a6927abf77a_30 (e : Evidence) :
    review check_0a6927abf77a_30 e = .missing ↔ gap check_0a6927abf77a_30 e :=
  gap_iff check_0a6927abf77a_30 e
example : tests check_0a6927abf77a_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十条（节选）　区人民政府应当加强对发展林下经济和森林旅游工作的领导，
加强工作
-/
def check_663cc1b16af1_30 : Rule := ⟨"区人民政府", .strengthen, "对发展林下经济和森林旅游工作的领导"⟩
theorem rule_663cc1b16af1_30 (e : Evidence) :
    review check_663cc1b16af1_30 e = .missing ↔ gap check_663cc1b16af1_30 e :=
  gap_iff check_663cc1b16af1_30 e
example : tests check_663cc1b16af1_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十七条（节选）　市和区、县人民政府应当组织力量尽快恢复受影响地区的生产、生活和社会秩序，
组织活动
-/
def check_c747a087ce4a_57 : Rule := ⟨"市和区、县人民政府", .organize, "力量尽快恢复受影响地区的生产、生活和社会秩序"⟩
theorem rule_c747a087ce4a_57 (e : Evidence) :
    review check_c747a087ce4a_57 e = .missing ↔ gap check_c747a087ce4a_57 e :=
  gap_iff check_c747a087ce4a_57 e
example : tests check_c747a087ce4a_57 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第五条（节选）　市和区、县人民政府应当加强对本行政区域内职业教育工作的领导，
加强工作
-/
def check_27499f068498_5 : Rule := ⟨"市和区、县人民政府", .strengthen, "对本行政区域内职业教育工作的领导"⟩
theorem rule_27499f068498_5 (e : Evidence) :
    review check_27499f068498_5 e = .missing ↔ gap check_27499f068498_5 e :=
  gap_iff check_27499f068498_5 e
example : tests check_27499f068498_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十八条（节选）　市发展改革部门应当组织对重点用能单位报送的能源利用状况报告进行审查。
组织活动
-/
def check_5f0023bddd78_48 : Rule := ⟨"市发展改革部门", .organize, "对重点用能单位报送的能源利用状况报告进行审查"⟩
theorem rule_5f0023bddd78_48 (e : Evidence) :
    review check_5f0023bddd78_48 e = .missing ↔ gap check_5f0023bddd78_48 e :=
  gap_iff check_5f0023bddd78_48 e
example : tests check_5f0023bddd78_48 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第四条（节选）　各级人民政府应当加强对防洪工作的统一领导，
加强工作
-/
def check_48a8b1488034_4 : Rule := ⟨"各级人民政府", .strengthen, "对防洪工作的统一领导"⟩
theorem rule_48a8b1488034_4 (e : Evidence) :
    review check_48a8b1488034_4 e = .missing ↔ gap check_48a8b1488034_4 e :=
  gap_iff check_48a8b1488034_4 e
example : tests check_48a8b1488034_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十五条（节选）　水行政主管部门应当加强水库、闸坝和其他水工程设施的运营管护，
加强工作
-/
def check_48a8b1488034_35 : Rule := ⟨"水行政主管部门", .strengthen, "水库、闸坝和其他水工程设施的运营管护"⟩
theorem rule_48a8b1488034_35 (e : Evidence) :
    review check_48a8b1488034_35 e = .missing ↔ gap check_48a8b1488034_35 e :=
  gap_iff check_48a8b1488034_35 e
example : tests check_48a8b1488034_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第五条（节选）　市和区、县人民政府应当加强防震减灾知识的宣传和教育工作，
加强工作
-/
def check_a031177a6e8e_5 : Rule := ⟨"市和区、县人民政府", .strengthen, "防震减灾知识的宣传和教育工作"⟩
theorem rule_a031177a6e8e_5 (e : Evidence) :
    review check_a031177a6e8e_5 e = .missing ↔ gap check_a031177a6e8e_5 e :=
  gap_iff check_a031177a6e8e_5 e
example : tests check_a031177a6e8e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十条（节选）　民族学校应当开展民族政策、民族常识和民族团结的教育。
开展活动
-/
def check_3a418b23f3a3_20 : Rule := ⟨"民族学校", .conduct, "民族政策、民族常识和民族团结的教育"⟩
theorem rule_3a418b23f3a3_20 (e : Evidence) :
    review check_3a418b23f3a3_20 e = .missing ↔ gap check_3a418b23f3a3_20 e :=
  gap_iff check_3a418b23f3a3_20 e
example : tests check_3a418b23f3a3_20 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五条（节选）　市、区人民政府应当加强对建筑绿色发展工作的组织领导与支持保障，
加强工作
-/
def check_869b4067cc8c_5 : Rule := ⟨"市、区人民政府", .strengthen, "对建筑绿色发展工作的组织领导与支持保障"⟩
theorem rule_869b4067cc8c_5 (e : Evidence) :
    review check_869b4067cc8c_5 e = .missing ↔ gap check_869b4067cc8c_5 e :=
  gap_iff check_869b4067cc8c_5 e
example : tests check_869b4067cc8c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第七条（节选）　涉及户外广告设施、牌匾标识和标语宣传品设置的相关协会、商会等社会组织应当加强行业自律，
加强工作
-/
def check_a7be32fafc73_7 : Rule := ⟨"涉及户外广告设施、牌匾标识和标语宣传品设置的相关协会、商会等社会组织", .strengthen, "行业自律"⟩
theorem rule_a7be32fafc73_7 (e : Evidence) :
    review check_a7be32fafc73_7 e = .missing ↔ gap check_a7be32fafc73_7 e :=
  gap_iff check_a7be32fafc73_7 e
example : tests check_a7be32fafc73_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十条（节选）　市和区人民政府有关行政监督部门应当加强对招标投标活动的监督检查，
加强工作
-/
def check_2acedd4bc502_40 : Rule := ⟨"市和区人民政府有关行政监督部门", .strengthen, "对招标投标活动的监督检查"⟩
theorem rule_2acedd4bc502_40 (e : Evidence) :
    review check_2acedd4bc502_40 e = .missing ↔ gap check_2acedd4bc502_40 e :=
  gap_iff check_2acedd4bc502_40 e
example : tests check_2acedd4bc502_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四条（节选）　市、区人民政府应当加强对数字经济促进工作的领导，
加强工作
-/
def check_38d40b066a52_4 : Rule := ⟨"市、区人民政府", .strengthen, "对数字经济促进工作的领导"⟩
theorem rule_38d40b066a52_4 (e : Evidence) :
    review check_38d40b066a52_4 e = .missing ↔ gap check_38d40b066a52_4 e :=
  gap_iff check_38d40b066a52_4 e
example : tests check_38d40b066a52_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十四条（节选）　市、区人民政府应当加强公共图书馆、中小学图书馆、街道（乡镇）及社区（村）图书室、流动站点等全民阅读设施建设，
加强工作
-/
def check_f169fc7964b5_44 : Rule := ⟨"市、区人民政府", .strengthen, "公共图书馆、中小学图书馆、街道（乡镇）及社区（村）图书室、流动站点等全民阅读设施建设"⟩
theorem rule_f169fc7964b5_44 (e : Evidence) :
    review check_f169fc7964b5_44 e = .missing ↔ gap check_f169fc7964b5_44 e :=
  gap_iff check_f169fc7964b5_44 e
example : tests check_f169fc7964b5_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十一条（节选）　旅游客运经营者应当加强对旅游客运车辆及其驾驶人员的管理，
加强工作
-/
def check_4c578a87a59e_41 : Rule := ⟨"旅游客运经营者", .strengthen, "对旅游客运车辆及其驾驶人员的管理"⟩
theorem rule_4c578a87a59e_41 (e : Evidence) :
    review check_4c578a87a59e_41 e = .missing ↔ gap check_4c578a87a59e_41 e :=
  gap_iff check_4c578a87a59e_41 e
example : tests check_4c578a87a59e_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第四条（节选）　市、区人民政府应当加强无障碍环境建设与管理，
加强工作
-/
def check_79c697495497_4 : Rule := ⟨"市、区人民政府", .strengthen, "无障碍环境建设与管理"⟩
theorem rule_79c697495497_4 (e : Evidence) :
    review check_79c697495497_4 e = .missing ↔ gap check_79c697495497_4 e :=
  gap_iff check_79c697495497_4 e
example : tests check_79c697495497_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第三十八条（节选）　排水设施运营单位应当加强排水管网和防涝设施的建设与改造，
加强工作
-/
def check_3672cad15814_38 : Rule := ⟨"排水设施运营单位", .strengthen, "排水管网和防涝设施的建设与改造"⟩
theorem rule_3672cad15814_38 (e : Evidence) :
    review check_3672cad15814_38 e = .missing ↔ gap check_3672cad15814_38 e :=
  gap_iff check_3672cad15814_38 e
example : tests check_3672cad15814_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第十九条（节选）　水行政部门应当加强对生态清洁小流域管护工作的指导和监督，
加强工作
-/
def check_59c897e1fced_19 : Rule := ⟨"水行政部门", .strengthen, "对生态清洁小流域管护工作的指导和监督"⟩
theorem rule_59c897e1fced_19 (e : Evidence) :
    review check_59c897e1fced_19 e = .missing ↔ gap check_59c897e1fced_19 e :=
  gap_iff check_59c897e1fced_19 e
example : tests check_59c897e1fced_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第七十五条（节选）　再生水设施运营单位应当加强设施的维护管理，
加强工作
-/
def check_c07088b7d566_75 : Rule := ⟨"再生水设施运营单位", .strengthen, "设施的维护管理"⟩
theorem rule_c07088b7d566_75 (e : Evidence) :
    review check_c07088b7d566_75 e = .missing ↔ gap check_c07088b7d566_75 e :=
  gap_iff check_c07088b7d566_75 e
example : tests check_c07088b7d566_75 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十七条（节选）　市、有关区人民政府应当加强对永定河流域防洪工作的统筹协调，
加强工作
-/
def check_a1d28a3cc3d7_17 : Rule := ⟨"市、有关区人民政府", .strengthen, "对永定河流域防洪工作的统筹协调"⟩
theorem rule_a1d28a3cc3d7_17 (e : Evidence) :
    review check_a1d28a3cc3d7_17 e = .missing ↔ gap check_a1d28a3cc3d7_17 e :=
  gap_iff check_a1d28a3cc3d7_17 e
example : tests check_a1d28a3cc3d7_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十条（节选）　市、有关区人民政府应当加强永定河流域水源保护，
加强工作
-/
def check_a1d28a3cc3d7_30 : Rule := ⟨"市、有关区人民政府", .strengthen, "永定河流域水源保护"⟩
theorem rule_a1d28a3cc3d7_30 (e : Evidence) :
    review check_a1d28a3cc3d7_30 e = .missing ↔ gap check_a1d28a3cc3d7_30 e :=
  gap_iff check_a1d28a3cc3d7_30 e
example : tests check_a1d28a3cc3d7_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十八条（节选）　市、有关区文化和旅游、规划和自然资源、文物、水务、农业农村等部门应当组织对流域的文化资源进行调查、认定，
组织活动
-/
def check_a1d28a3cc3d7_48 : Rule := ⟨"市、有关区文化和旅游、规划和自然资源、文物、水务、农业农村等部门", .organize, "对流域的文化资源进行调查、认定"⟩
theorem rule_a1d28a3cc3d7_48 (e : Evidence) :
    review check_a1d28a3cc3d7_48 e = .missing ↔ gap check_a1d28a3cc3d7_48 e :=
  gap_iff check_a1d28a3cc3d7_48 e
example : tests check_a1d28a3cc3d7_48 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十三条（节选）　市、有关区农业农村、文化和旅游、住房城乡建设、规划和自然资源等部门应当加强流域传统村落保护，
加强工作
-/
def check_a1d28a3cc3d7_53 : Rule := ⟨"市、有关区农业农村、文化和旅游、住房城乡建设、规划和自然资源等部门", .strengthen, "流域传统村落保护"⟩
theorem rule_a1d28a3cc3d7_53 (e : Evidence) :
    review check_a1d28a3cc3d7_53 e = .missing ↔ gap check_a1d28a3cc3d7_53 e :=
  gap_iff check_a1d28a3cc3d7_53 e
example : tests check_a1d28a3cc3d7_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第四条（节选）　市和区人民政府应当加强对河湖保护管理工作的组织领导，
加强工作
-/
def check_67ba9cb96090_4 : Rule := ⟨"市和区人民政府", .strengthen, "对河湖保护管理工作的组织领导"⟩
theorem rule_67ba9cb96090_4 (e : Evidence) :
    review check_67ba9cb96090_4 e = .missing ↔ gap check_67ba9cb96090_4 e :=
  gap_iff check_67ba9cb96090_4 e
example : tests check_67ba9cb96090_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三条（节选）　市和区、县人民政府应当加强对测绘工作的领导。
加强工作
-/
def check_c48ba73bd3a9_3 : Rule := ⟨"市和区、县人民政府", .strengthen, "对测绘工作的领导"⟩
theorem rule_c48ba73bd3a9_3 (e : Evidence) :
    review check_c48ba73bd3a9_3 e = .missing ↔ gap check_c48ba73bd3a9_3 e :=
  gap_iff check_c48ba73bd3a9_3 e
example : tests check_c48ba73bd3a9_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十六条（节选）　消防监管部门应当加强消防法律、法规、规章及消防安全技术、知识的宣传教育；
加强工作
-/
def check_e9ae54ac125c_56 : Rule := ⟨"消防监管部门", .strengthen, "消防法律、法规、规章及消防安全技术、知识的宣传教育"⟩
theorem rule_e9ae54ac125c_56 (e : Evidence) :
    review check_e9ae54ac125c_56 e = .missing ↔ gap check_e9ae54ac125c_56 e :=
  gap_iff check_e9ae54ac125c_56 e
example : tests check_e9ae54ac125c_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十九条（节选）　市园林绿化部门应当组织设立湿地保护专家委员会，
组织活动
-/
def check_89753a224609_29 : Rule := ⟨"市园林绿化部门", .organize, "设立湿地保护专家委员会"⟩
theorem rule_89753a224609_29 (e : Evidence) :
    review check_89753a224609_29 e = .missing ↔ gap check_89753a224609_29 e :=
  gap_iff check_89753a224609_29 e
example : tests check_89753a224609_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第六条（节选）　各级人民政府、城市管理部门、城市管理综合执法部门和燃气供应企业应当加强燃气安全知识宣传和普及工作，
加强工作
-/
def check_5f15951357a5_6 : Rule := ⟨"各级人民政府、城市管理部门、城市管理综合执法部门和燃气供应企业", .strengthen, "燃气安全知识宣传和普及工作"⟩
theorem rule_5f15951357a5_6 (e : Evidence) :
    review check_5f15951357a5_6 e = .missing ↔ gap check_5f15951357a5_6 e :=
  gap_iff check_5f15951357a5_6 e
example : tests check_5f15951357a5_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第八条（节选）　市、区人民政府应当加强对献血工作的领导和统筹协调，
加强工作
-/
def check_04091771d681_8 : Rule := ⟨"市、区人民政府", .strengthen, "对献血工作的领导和统筹协调"⟩
theorem rule_04091771d681_8 (e : Evidence) :
    review check_04091771d681_8 e = .missing ↔ gap check_04091771d681_8 e :=
  gap_iff check_04091771d681_8 e
example : tests check_04091771d681_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第五条（节选）　市、有关区人民政府应当加强对生态涵养区生态保护和绿色发展工作的领导和统筹，
加强工作
-/
def check_3c0366df0d92_5 : Rule := ⟨"市、有关区人民政府", .strengthen, "对生态涵养区生态保护和绿色发展工作的领导和统筹"⟩
theorem rule_3c0366df0d92_5 (e : Evidence) :
    review check_3c0366df0d92_5 e = .missing ↔ gap check_3c0366df0d92_5 e :=
  gap_iff check_3c0366df0d92_5 e
example : tests check_3c0366df0d92_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第六条（节选）　市、区人民政府应当加强对知识产权保护工作的领导，
加强工作
-/
def check_37cf4ece56e5_6 : Rule := ⟨"市、区人民政府", .strengthen, "对知识产权保护工作的领导"⟩
theorem rule_37cf4ece56e5_6 (e : Evidence) :
    review check_37cf4ece56e5_6 e = .missing ↔ gap check_37cf4ece56e5_6 e :=
  gap_iff check_37cf4ece56e5_6 e
example : tests check_37cf4ece56e5_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十五条（节选）　知识产权部门、市场监督管理部门应当加强商标管理，
加强工作
-/
def check_37cf4ece56e5_15 : Rule := ⟨"知识产权部门、市场监督管理部门", .strengthen, "商标管理"⟩
theorem rule_37cf4ece56e5_15 (e : Evidence) :
    review check_37cf4ece56e5_15 e = .missing ↔ gap check_37cf4ece56e5_15 e :=
  gap_iff check_37cf4ece56e5_15 e
example : tests check_37cf4ece56e5_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十条（节选）　市、区人民政府及有关部门应当加强对戒毒、康复人员的就业扶持，
加强工作
-/
def check_ea0d759128f0_40 : Rule := ⟨"市、区人民政府及有关部门", .strengthen, "对戒毒、康复人员的就业扶持"⟩
theorem rule_ea0d759128f0_40 (e : Evidence) :
    review check_ea0d759128f0_40 e = .missing ↔ gap check_ea0d759128f0_40 e :=
  gap_iff check_ea0d759128f0_40 e
example : tests check_ea0d759128f0_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四条（节选）　市、区人民政府应当加强对种子工作的领导，
加强工作
-/
def check_ea7d5f1b9db0_4 : Rule := ⟨"市、区人民政府", .strengthen, "对种子工作的领导"⟩
theorem rule_ea7d5f1b9db0_4 (e : Evidence) :
    review check_ea7d5f1b9db0_4 e = .missing ↔ gap check_ea7d5f1b9db0_4 e :=
  gap_iff check_ea7d5f1b9db0_4 e
example : tests check_ea7d5f1b9db0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第九条（节选）　市和区、县人民政府应当加强对科普工作的领导，
加强工作
-/
def check_d02355c26278_9 : Rule := ⟨"市和区、县人民政府", .strengthen, "对科普工作的领导"⟩
theorem rule_d02355c26278_9 (e : Evidence) :
    review check_d02355c26278_9 e = .missing ↔ gap check_d02355c26278_9 e :=
  gap_iff check_d02355c26278_9 e
example : tests check_d02355c26278_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十三条（节选）　市科学技术协会应当组织所属学会、协会、研究会开展日常性、群众性科普活动，
组织活动
-/
def check_d02355c26278_13 : Rule := ⟨"市科学技术协会", .organize, "所属学会、协会、研究会开展日常性、群众性科普活动"⟩
theorem rule_d02355c26278_13 (e : Evidence) :
    review check_d02355c26278_13 e = .missing ↔ gap check_d02355c26278_13 e :=
  gap_iff check_d02355c26278_13 e
example : tests check_d02355c26278_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十五条（节选）　本市有关行政执法部门应当加强信息共享、案件移送、证据互认，
加强工作
-/
def check_d0d3c410d074_55 : Rule := ⟨"本市有关行政执法部门", .strengthen, "信息共享、案件移送、证据互认"⟩
theorem rule_d0d3c410d074_55 (e : Evidence) :
    review check_d0d3c410d074_55 e = .missing ↔ gap check_d0d3c410d074_55 e :=
  gap_iff check_d0d3c410d074_55 e
example : tests check_d0d3c410d074_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十二条（节选）　卫生行政部门应当组织开展心理危机干预的业务培训。
组织开展活动
-/
def check_20a816d10e6c_12 : Rule := ⟨"卫生行政部门", .organizeConduct, "心理危机干预的业务培训"⟩
theorem rule_20a816d10e6c_12 (e : Evidence) :
    review check_20a816d10e6c_12 e = .missing ↔ gap check_20a816d10e6c_12 e :=
  gap_iff check_20a816d10e6c_12 e
example : tests check_20a816d10e6c_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十三条（节选）　园林绿化部门应当加强对绿化工程的监督；
加强工作
-/
def check_0073d439641f_53 : Rule := ⟨"园林绿化部门", .strengthen, "对绿化工程的监督"⟩
theorem rule_0073d439641f_53 (e : Evidence) :
    review check_0073d439641f_53 e = .missing ↔ gap check_0073d439641f_53 e :=
  gap_iff check_0073d439641f_53 e
example : tests check_0073d439641f_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十三条（节选）　市经济和信息化、公安机关交通管理、市场监管等部门应当加强自动驾驶汽车质量检验检测体系建设。
加强工作
-/
def check_ef82b6b0f7fb_13 : Rule := ⟨"市经济和信息化、公安机关交通管理、市场监管等部门", .strengthen, "自动驾驶汽车质量检验检测体系建设"⟩
theorem rule_ef82b6b0f7fb_13 (e : Evidence) :
    review check_ef82b6b0f7fb_13 e = .missing ↔ gap check_ef82b6b0f7fb_13 e :=
  gap_iff check_ef82b6b0f7fb_13 e
example : tests check_ef82b6b0f7fb_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十五条（节选）　区人民政府应当加强街道办事处综合行政执法队伍建设。
加强工作
-/
def check_bb64a57ec8c1_25 : Rule := ⟨"区人民政府", .strengthen, "街道办事处综合行政执法队伍建设"⟩
theorem rule_bb64a57ec8c1_25 (e : Evidence) :
    review check_bb64a57ec8c1_25 e = .missing ↔ gap check_bb64a57ec8c1_25 e :=
  gap_iff check_bb64a57ec8c1_25 e
example : tests check_bb64a57ec8c1_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十二条（节选）　市、区人民政府应当加强管理网格规范化建设，
加强工作
-/
def check_bb64a57ec8c1_42 : Rule := ⟨"市、区人民政府", .strengthen, "管理网格规范化建设"⟩
theorem rule_bb64a57ec8c1_42 (e : Evidence) :
    review check_bb64a57ec8c1_42 e = .missing ↔ gap check_bb64a57ec8c1_42 e :=
  gap_iff check_bb64a57ec8c1_42 e
example : tests check_bb64a57ec8c1_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第四条（节选）　市、区人民政府应当加强对野生动物保护管理工作的领导，
加强工作
-/
def check_57c160480a31_4 : Rule := ⟨"市、区人民政府", .strengthen, "对野生动物保护管理工作的领导"⟩
theorem rule_57c160480a31_4 (e : Evidence) :
    review check_57c160480a31_4 e = .missing ↔ gap check_57c160480a31_4 e :=
  gap_iff check_57c160480a31_4 e
example : tests check_57c160480a31_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十一条（节选）　市、区人民政府应当加强院前医疗急救人员队伍建设。
加强工作
-/
def check_07bdbb0617bb_41 : Rule := ⟨"市、区人民政府", .strengthen, "院前医疗急救人员队伍建设"⟩
theorem rule_07bdbb0617bb_41 (e : Evidence) :
    review check_07bdbb0617bb_41 e = .missing ↔ gap check_07bdbb0617bb_41 e :=
  gap_iff check_07bdbb0617bb_41 e
example : tests check_07bdbb0617bb_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
