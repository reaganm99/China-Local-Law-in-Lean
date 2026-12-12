import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第四条（节选）　市、县级人民政府应当将喀斯特景观资源可持续利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1b515a7a18f3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "喀斯特景观资源可持续利用"⟩
theorem rule_1b515a7a18f3_4 (e : Evidence) :
    review check_1b515a7a18f3_4 e = .missing ↔ gap check_1b515a7a18f3_4 e :=
  gap_iff check_1b515a7a18f3_4 e
example : tests check_1b515a7a18f3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十六条（节选）　市、县级人民政府自然资源行政主管部门应当建立健全喀斯特山体地质灾害排查和风险管控制度，
建立与健全事项
-/
def check_1b515a7a18f3_16 : Rule := ⟨.both, "市、县级人民政府自然资源行政主管部门", "喀斯特山体地质灾害排查和风险管控制度"⟩
theorem rule_1b515a7a18f3_16 (e : Evidence) :
    review check_1b515a7a18f3_16 e = .missing ↔ gap check_1b515a7a18f3_16 e :=
  gap_iff check_1b515a7a18f3_16 e
example : tests check_1b515a7a18f3_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第九条（节选）　制定地方性法规应当编制立法规划和年度立法计划，
编制文件
-/
def check_fdd75db03942_9 : Rule := ⟨.compile, "制定地方性法规", "立法规划和年度立法计划"⟩
theorem rule_fdd75db03942_9 (e : Evidence) :
    review check_fdd75db03942_9 e = .missing ↔ gap check_fdd75db03942_9 e :=
  gap_iff check_fdd75db03942_9 e
example : tests check_fdd75db03942_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十条（节选）　每届市人民代表大会常务委员会任期第一年应当编制本届立法规划，
编制文件
-/
def check_fdd75db03942_10 : Rule := ⟨.compile, "每届市人民代表大会常务委员会任期第一年", "本届立法规划"⟩
theorem rule_fdd75db03942_10 (e : Evidence) :
    review check_fdd75db03942_10 e = .missing ↔ gap check_fdd75db03942_10 e :=
  gap_iff check_fdd75db03942_10 e
example : tests check_fdd75db03942_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三条（节选）　市、县级人民政府应当把城市绿化建设纳入国民经济和社会发展中长期规划和年度计划，
纳入或列入事项
-/
def check_745aa61d92a0_3 : Rule := ⟨.includeIn "国民经济和社会发展中长期规划和年度计划", "市、县级人民政府", "城市绿化建设"⟩
theorem rule_745aa61d92a0_3 (e : Evidence) :
    review check_745aa61d92a0_3 e = .missing ↔ gap check_745aa61d92a0_3 e :=
  gap_iff check_745aa61d92a0_3 e
example : tests check_745aa61d92a0_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立健全政务服务联审会议制度。
建立与健全事项
-/
def check_52a04dfa5f88_14 : Rule := ⟨.both, "市、县（市、区）人民政府", "政务服务联审会议制度"⟩
theorem rule_52a04dfa5f88_14 (e : Evidence) :
    review check_52a04dfa5f88_14 e = .missing ↔ gap check_52a04dfa5f88_14 e :=
  gap_iff check_52a04dfa5f88_14 e
example : tests check_52a04dfa5f88_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全投资项目和市场主体跟踪服务机制，
建立与健全事项
-/
def check_52a04dfa5f88_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "投资项目和市场主体跟踪服务机制"⟩
theorem rule_52a04dfa5f88_19 (e : Evidence) :
    review check_52a04dfa5f88_19 e = .missing ↔ gap check_52a04dfa5f88_19 e :=
  gap_iff check_52a04dfa5f88_19 e
example : tests check_52a04dfa5f88_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立以旅游者满意度为核心的旅游市场动态监测管理和社会监督机制，
建立或设立事项
-/
def check_21f5f5333ce7_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "以旅游者满意度为核心的旅游市场动态监测管理和社会监督机制"⟩
theorem rule_21f5f5333ce7_10 (e : Evidence) :
    review check_21f5f5333ce7_10 e = .missing ↔ gap check_21f5f5333ce7_10 e :=
  gap_iff check_21f5f5333ce7_10 e
example : tests check_21f5f5333ce7_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十七条（节选）　生态环境主管部门应当建立非道路移动机械排气污染防治数据信息系统，
建立或设立事项
-/
def check_8c644459e7ab_17 : Rule := ⟨.establish, "生态环境主管部门", "非道路移动机械排气污染防治数据信息系统"⟩
theorem rule_8c644459e7ab_17 (e : Evidence) :
    review check_8c644459e7ab_17 e = .missing ↔ gap check_8c644459e7ab_17 e :=
  gap_iff check_8c644459e7ab_17 e
example : tests check_8c644459e7ab_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第九条（节选）　市、县级人民政府农业农村、商务等主管部门应当制定相关政策措施，
制定文件
-/
def check_5b2b4ccb410b_9 : Rule := ⟨.formulate, "市、县级人民政府农业农村、商务等主管部门", "相关政策措施"⟩
theorem rule_5b2b4ccb410b_9 (e : Evidence) :
    review check_5b2b4ccb410b_9 e = .missing ↔ gap check_5b2b4ccb410b_9 e :=
  gap_iff check_5b2b4ccb410b_9 e
example : tests check_5b2b4ccb410b_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十四条（节选）　市、县级人民政府发展和改革、交通运输、商务等主管部门应当制定相关政策措施，
制定文件
-/
def check_5b2b4ccb410b_14 : Rule := ⟨.formulate, "市、县级人民政府发展和改革、交通运输、商务等主管部门", "相关政策措施"⟩
theorem rule_5b2b4ccb410b_14 (e : Evidence) :
    review check_5b2b4ccb410b_14 e = .missing ↔ gap check_5b2b4ccb410b_14 e :=
  gap_iff check_5b2b4ccb410b_14 e
example : tests check_5b2b4ccb410b_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十五条（节选）　市、县级人民政府商务主管部门应当制定相关政策措施，
制定文件
-/
def check_5b2b4ccb410b_15 : Rule := ⟨.formulate, "市、县级人民政府商务主管部门", "相关政策措施"⟩
theorem rule_5b2b4ccb410b_15 (e : Evidence) :
    review check_5b2b4ccb410b_15 e = .missing ↔ gap check_5b2b4ccb410b_15 e :=
  gap_iff check_5b2b4ccb410b_15 e
example : tests check_5b2b4ccb410b_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十四条（节选）　市、县级人民政府商务、人力资源和社会保障等主管部门应当制定相关政策措施，
制定文件
-/
def check_5b2b4ccb410b_24 : Rule := ⟨.formulate, "市、县级人民政府商务、人力资源和社会保障等主管部门", "相关政策措施"⟩
theorem rule_5b2b4ccb410b_24 (e : Evidence) :
    review check_5b2b4ccb410b_24 e = .missing ↔ gap check_5b2b4ccb410b_24 e :=
  gap_iff check_5b2b4ccb410b_24 e
example : tests check_5b2b4ccb410b_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第二十五条（节选）　市、县级人民政府发展和改革、工业和信息化、科学技术等主管部门应当建立桂林米粉产业有关专利、商业秘密、植物新品种等保护维权机制，
建立或设立事项
-/
def check_5b2b4ccb410b_25 : Rule := ⟨.establish, "市、县级人民政府发展和改革、工业和信息化、科学技术等主管部门", "桂林米粉产业有关专利、商业秘密、植物新品种等保护维权机制"⟩
theorem rule_5b2b4ccb410b_25 (e : Evidence) :
    review check_5b2b4ccb410b_25 e = .missing ↔ gap check_5b2b4ccb410b_25 e :=
  gap_iff check_5b2b4ccb410b_25 e
example : tests check_5b2b4ccb410b_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十六条（节选）　灵渠保护管理机构应当建立灵渠的信息标识系统，
建立或设立事项
-/
def check_7d08e748f54f_16 : Rule := ⟨.establish, "灵渠保护管理机构", "灵渠的信息标识系统"⟩
theorem rule_7d08e748f54f_16 (e : Evidence) :
    review check_7d08e748f54f_16 e = .missing ↔ gap check_7d08e748f54f_16 e :=
  gap_iff check_7d08e748f54f_16 e
example : tests check_7d08e748f54f_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第七条（节选）　市、县级人民政府应当将石刻保护事业纳入国民经济和社会发展规划以及城乡建设规划，
纳入或列入事项
-/
def check_3054a57c1cae_7 : Rule := ⟨.includeIn "国民经济和社会发展规划以及城乡建设规划", "市、县级人民政府", "石刻保护事业"⟩
theorem rule_3054a57c1cae_7 (e : Evidence) :
    review check_3054a57c1cae_7 e = .missing ↔ gap check_3054a57c1cae_7 e :=
  gap_iff check_3054a57c1cae_7 e
example : tests check_3054a57c1cae_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十四条（节选）　石刻所在地的景点、景区、公园、人防设施的管理机构，对自身管辖范围内的石刻负有保护职责，应当建立健全安全事故报告、安全保卫和消防管理等责任制度，
建立与健全事项
-/
def check_3054a57c1cae_14 : Rule := ⟨.both, "石刻所在地的景点、景区、公园、人防设施的管理机构，对自身管辖范围内的石刻负有保护职责，", "安全事故报告、安全保卫和消防管理等责任制度"⟩
theorem rule_3054a57c1cae_14 (e : Evidence) :
    review check_3054a57c1cae_14 e = .missing ↔ gap check_3054a57c1cae_14 e :=
  gap_iff check_3054a57c1cae_14 e
example : tests check_3054a57c1cae_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十一条（节选）　市、县级人民政府文物行政主管部门应当建立石刻保护执法巡查制度。
建立或设立事项
-/
def check_3054a57c1cae_21 : Rule := ⟨.establish, "市、县级人民政府文物行政主管部门", "石刻保护执法巡查制度"⟩
theorem rule_3054a57c1cae_21 (e : Evidence) :
    review check_3054a57c1cae_21 e = .missing ↔ gap check_3054a57c1cae_21 e :=
  gap_iff check_3054a57c1cae_21 e
example : tests check_3054a57c1cae_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三十五条（节选）　制作出版物、电影、电视剧以及开展实景演出等活动需要拍摄、使用石刻的，应当制定石刻安全保护方案，
制定文件
-/
def check_3054a57c1cae_35 : Rule := ⟨.formulate, "制作出版物、电影、电视剧以及开展实景演出等活动需要拍摄、使用石刻的，", "石刻安全保护方案"⟩
theorem rule_3054a57c1cae_35 (e : Evidence) :
    review check_3054a57c1cae_35 e = .missing ↔ gap check_3054a57c1cae_35 e :=
  gap_iff check_3054a57c1cae_35 e
example : tests check_3054a57c1cae_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第九条（节选）　市人民政府应当制定渔业生态养殖方案，
制定文件
-/
def check_d6a1c16629ae_9 : Rule := ⟨.formulate, "市人民政府", "渔业生态养殖方案"⟩
theorem rule_d6a1c16629ae_9 (e : Evidence) :
    review check_d6a1c16629ae_9 e = .missing ↔ gap check_d6a1c16629ae_9 e :=
  gap_iff check_d6a1c16629ae_9 e
example : tests check_d6a1c16629ae_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
