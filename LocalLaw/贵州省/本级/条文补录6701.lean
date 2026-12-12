import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十八条（节选）　县级以上人民政府应当建立专利评议机制，
同一记录办理事项核对
-/
def check_51601a62dbff_38 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "专利评议机制"⟩
theorem rule_51601a62dbff_38 (e : Evidence) :
    review check_51601a62dbff_38 e = .matched ↔ backed check_51601a62dbff_38 e :=
  matched_iff check_51601a62dbff_38 e
example : tests check_51601a62dbff_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十一条（节选）　县级以上财政注资设立的支持企业发展的政府投资基金，应当遵循政策性导向和市场化运作原则，
同一记录办理事项核对
-/
def check_65b7053ef4fc_11 : Rule :=
  ⟨"县级以上财政注资设立的支持企业发展的政府投资基金，应当", false, .actFollow, "政策性导向和市场化运作原则"⟩
theorem rule_65b7053ef4fc_11 (e : Evidence) :
    review check_65b7053ef4fc_11 e = .matched ↔ backed check_65b7053ef4fc_11 e :=
  matched_iff check_65b7053ef4fc_11 e
example : tests check_65b7053ef4fc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三条（节选）　本省实行九年义务教育制度，凡适龄儿童、少年应当接受义务教育。
同一记录办理事项核对
-/
def check_a3325c4dc336_3 : Rule :=
  ⟨"本省实行九年义务教育制度，凡适龄儿童、少年应当", false, .actUndergo, "义务教育"⟩
theorem rule_a3325c4dc336_3 (e : Evidence) :
    review check_a3325c4dc336_3 e = .matched ↔ backed check_a3325c4dc336_3 e :=
  matched_iff check_a3325c4dc336_3 e
example : tests check_a3325c4dc336_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十一条（节选）　有条件的地方可以建立义务植树基地和义务植树责任区。
同一记录可选事项核对
-/
def check_2893ef6bba5b_11 : Rule :=
  ⟨"有条件的地方可以", true, .actBuild, "义务植树基地和义务植树责任区"⟩
theorem rule_2893ef6bba5b_11 (e : Evidence) :
    review check_2893ef6bba5b_11 e = .matched ↔ backed check_2893ef6bba5b_11 e :=
  matched_iff check_2893ef6bba5b_11 e
example : tests check_2893ef6bba5b_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二十一条（节选）　单位和个人认种、认养林木、林地、绿地，以及营造纪念林和种植纪念树的，应当接受县级以上人民政府绿化委员会办公室和住房城乡建设行政主管部门的指导和管理，
同一记录办理事项核对
-/
def check_2893ef6bba5b_21 : Rule :=
  ⟨"单位和个人认种、认养林木、林地、绿地，以及营造纪念林和种植纪念树的，应当", false, .actUndergo, "县级以上人民政府绿化委员会办公室和住房城乡建设行政主管部门的指导和管理"⟩
theorem rule_2893ef6bba5b_21 (e : Evidence) :
    review check_2893ef6bba5b_21 e = .matched ↔ backed check_2893ef6bba5b_21 e :=
  matched_iff check_2893ef6bba5b_21 e
example : tests check_2893ef6bba5b_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十八条（节选）　从事河道采砂的单位或者个人应当遵循河道采砂许可证规定的范围、作业方式等要求，
同一记录办理事项核对
-/
def check_560d0390d2af_18 : Rule :=
  ⟨"从事河道采砂的单位或者个人应当", false, .actFollow, "河道采砂许可证规定的范围、作业方式等要求"⟩
theorem rule_560d0390d2af_18 (e : Evidence) :
    review check_560d0390d2af_18 e = .matched ↔ backed check_560d0390d2af_18 e :=
  matched_iff check_560d0390d2af_18 e
example : tests check_560d0390d2af_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十条（节选）　代表提交议案纸质内容的同时应当提供电子文档。
同一记录办理事项核对
-/
def check_50fde4d989b9_10 : Rule :=
  ⟨"代表提交议案纸质内容的同时应当", false, .actSupply, "电子文档"⟩
theorem rule_50fde4d989b9_10 (e : Evidence) :
    review check_50fde4d989b9_10 e = .matched ↔ backed check_50fde4d989b9_10 e :=
  matched_iff check_50fde4d989b9_10 e
example : tests check_50fde4d989b9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十六条（节选）　代表提交建议纸质内容的同时应当提供电子文档。
同一记录办理事项核对
-/
def check_50fde4d989b9_16 : Rule :=
  ⟨"代表提交建议纸质内容的同时应当", false, .actSupply, "电子文档"⟩
theorem rule_50fde4d989b9_16 (e : Evidence) :
    review check_50fde4d989b9_16 e = .matched ↔ backed check_50fde4d989b9_16 e :=
  matched_iff check_50fde4d989b9_16 e
example : tests check_50fde4d989b9_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十五条（节选）　列入会议议程的议案,提案人或者省人大有关专门委员会、省人大常委会有关工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_50fde4d989b9_25 : Rule :=
  ⟨"列入会议议程的议案,提案人或者省人大有关专门委员会、省人大常委会有关工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_50fde4d989b9_25 (e : Evidence) :
    review check_50fde4d989b9_25 e = .matched ↔ backed check_50fde4d989b9_25 e :=
  matched_iff check_50fde4d989b9_25 e
example : tests check_50fde4d989b9_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十三条（节选）　省人大选举任免联络委员会应当组织部分代表召开座谈会、听取专题汇报、实地查看等方式进行督办,及时了解建议的落实情况。
同一记录办理事项核对
-/
def check_50fde4d989b9_43 : Rule :=
  ⟨"省人大选举任免联络委员会应当", false, .actOrganize, "部分代表召开座谈会、听取专题汇报、实地查看等方式进行督办,及时了解建议的落实情况"⟩
theorem rule_50fde4d989b9_43 (e : Evidence) :
    review check_50fde4d989b9_43 e = .matched ↔ backed check_50fde4d989b9_43 e :=
  matched_iff check_50fde4d989b9_43 e
example : tests check_50fde4d989b9_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十五条（节选）　每年11月,省人大常委会主任会议应当听取省人大常委会主任会议督办建议、省人大代表跟踪督办建议督促落实情况的汇报。
同一记录办理事项核对
-/
def check_50fde4d989b9_45 : Rule :=
  ⟨"每年11月,省人大常委会主任会议应当", false, .actHear, "省人大常委会主任会议督办建议、省人大代表跟踪督办建议督促落实情况的汇报"⟩
theorem rule_50fde4d989b9_45 (e : Evidence) :
    review check_50fde4d989b9_45 e = .matched ↔ backed check_50fde4d989b9_45 e :=
  matched_iff check_50fde4d989b9_45 e
example : tests check_50fde4d989b9_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第二条（节选）　常务委员会组成人员履行职责、开展工作，应当遵守本守则。
同一记录办理事项核对
-/
def check_b80d1f16d747_2 : Rule :=
  ⟨"常务委员会组成人员履行职责、开展工作，应当", false, .actObserve, "本守则"⟩
theorem rule_b80d1f16d747_2 (e : Evidence) :
    review check_b80d1f16d747_2 e = .matched ↔ backed check_b80d1f16d747_2 e :=
  matched_iff check_b80d1f16d747_2 e
example : tests check_b80d1f16d747_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十一条（节选）　列入会议议程的议案，提案人或者省人民代表大会有关专门委员会、省人民代表大会常务委员会有关工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_98c09cfc92aa_31 : Rule :=
  ⟨"列入会议议程的议案，提案人或者省人民代表大会有关专门委员会、省人民代表大会常务委员会有关工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_98c09cfc92aa_31 (e : Evidence) :
    review check_98c09cfc92aa_31 e = .matched ↔ backed check_98c09cfc92aa_31 e :=
  matched_iff check_98c09cfc92aa_31 e
example : tests check_98c09cfc92aa_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十二条（节选）　省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会或者省人民代表大会十分之一以上的代表联名，可以提出对省人民代表大会常务委员会组成人员、省人民政府组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的罢免案；
同一记录可选事项核对
-/
def check_98c09cfc92aa_52 : Rule :=
  ⟨"省人民代表大会举行会议期间，主席团、省人民代表大会常务委员会或者省人民代表大会十分之一以上的代表联名，可以", true, .actPropose, "对省人民代表大会常务委员会组成人员、省人民政府组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长的罢免案"⟩
theorem rule_98c09cfc92aa_52 (e : Evidence) :
    review check_98c09cfc92aa_52 e = .matched ↔ backed check_98c09cfc92aa_52 e :=
  matched_iff check_98c09cfc92aa_52 e
example : tests check_98c09cfc92aa_52 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第五条（节选）　工资集体协商应当遵循合法、公开、平等、诚信的原则，
同一记录办理事项核对
-/
def check_4b1ba96c0783_5 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、公开、平等、诚信的原则"⟩
theorem rule_4b1ba96c0783_5 (e : Evidence) :
    review check_4b1ba96c0783_5 e = .matched ↔ backed check_4b1ba96c0783_5 e :=
  matched_iff check_4b1ba96c0783_5 e
example : tests check_4b1ba96c0783_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七十条（节选）　各级人民政府及其有关部门应当建立政府规章、行政规范性文件清理工作机制，
同一记录办理事项核对
-/
def check_dfdc5c01499e_70 : Rule :=
  ⟨"各级人民政府及其有关部门应当", false, .actBuild, "政府规章、行政规范性文件清理工作机制"⟩
theorem rule_dfdc5c01499e_70 (e : Evidence) :
    review check_dfdc5c01499e_70 e = .matched ↔ backed check_dfdc5c01499e_70 e :=
  matched_iff check_dfdc5c01499e_70 e
example : tests check_dfdc5c01499e_70 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第二十四条（节选）　公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等公益性文化单位应当完善服务项目、丰富服务内容，
同一记录办理事项核对
-/
def check_9e8339ab0789_24 : Rule :=
  ⟨"公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等公益性文化单位应当", false, .actImprove, "服务项目、丰富服务内容"⟩
theorem rule_9e8339ab0789_24 (e : Evidence) :
    review check_9e8339ab0789_24 e = .matched ↔ backed check_9e8339ab0789_24 e :=
  matched_iff check_9e8339ab0789_24 e
example : tests check_9e8339ab0789_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第四十一条（节选）　县级以上人民政府及文化和旅游、人力资源社会保障等主管部门，应当建立公共文化服务人才引进、培养和激励机制，
同一记录办理事项核对
-/
def check_9e8339ab0789_41 : Rule :=
  ⟨"县级以上人民政府及文化和旅游、人力资源社会保障等主管部门，应当", false, .actBuild, "公共文化服务人才引进、培养和激励机制"⟩
theorem rule_9e8339ab0789_41 (e : Evidence) :
    review check_9e8339ab0789_41 e = .matched ↔ backed check_9e8339ab0789_41 e :=
  matched_iff check_9e8339ab0789_41 e
example : tests check_9e8339ab0789_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十八条（节选）　交通运输主管部门、公路管理机构应当建立举报投诉制度，
同一记录办理事项核对
-/
def check_fe13ece2359a_58 : Rule :=
  ⟨"交通运输主管部门、公路管理机构应当", false, .actBuild, "举报投诉制度"⟩
theorem rule_fe13ece2359a_58 (e : Evidence) :
    review check_fe13ece2359a_58 e = .matched ↔ backed check_fe13ece2359a_58 e :=
  matched_iff check_fe13ece2359a_58 e
example : tests check_fe13ece2359a_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十六条（节选）　规模养殖、种植生产者应当建立农产品生产档案，
同一记录办理事项核对
-/
def check_3e277fbdb6ae_16 : Rule :=
  ⟨"规模养殖、种植生产者应当", false, .actBuild, "农产品生产档案"⟩
theorem rule_3e277fbdb6ae_16 (e : Evidence) :
    review check_3e277fbdb6ae_16 e = .matched ↔ backed check_3e277fbdb6ae_16 e :=
  matched_iff check_3e277fbdb6ae_16 e
example : tests check_3e277fbdb6ae_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第二十三条（节选）　县级以上人民政府水行政、卫生健康和生态环境部门应当建立农村供水水质信息共享机制，
同一记录办理事项核对
-/
def check_3d1bfafba0a0_23 : Rule :=
  ⟨"县级以上人民政府水行政、卫生健康和生态环境部门应当", false, .actBuild, "农村供水水质信息共享机制"⟩
theorem rule_3d1bfafba0a0_23 (e : Evidence) :
    review check_3d1bfafba0a0_23 e = .matched ↔ backed check_3d1bfafba0a0_23 e :=
  matched_iff check_3d1bfafba0a0_23 e
example : tests check_3d1bfafba0a0_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第二十四条（节选）　农村供水工程应当明确管护主体，
同一记录办理事项核对
-/
def check_3d1bfafba0a0_24 : Rule :=
  ⟨"农村供水工程应当", false, .actSpecify, "管护主体"⟩
theorem rule_3d1bfafba0a0_24 (e : Evidence) :
    review check_3d1bfafba0a0_24 e = .matched ↔ backed check_3d1bfafba0a0_24 e :=
  matched_iff check_3d1bfafba0a0_24 e
example : tests check_3d1bfafba0a0_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第四条（节选）　经营者在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_023d3308a771_4 : Rule :=
  ⟨"经营者在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_023d3308a771_4 (e : Evidence) :
    review check_023d3308a771_4 e = .matched ↔ backed check_023d3308a771_4 e :=
  matched_iff check_023d3308a771_4 e
example : tests check_023d3308a771_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十九条（节选）　对符合法律援助的受害人，法律援助机构应当提供法律援助，
同一记录办理事项核对
-/
def check_3bca8d2c5830_29 : Rule :=
  ⟨"对符合法律援助的受害人，法律援助机构应当", false, .actSupply, "法律援助"⟩
theorem rule_3bca8d2c5830_29 (e : Evidence) :
    review check_3bca8d2c5830_29 e = .matched ↔ backed check_3bca8d2c5830_29 e :=
  matched_iff check_3bca8d2c5830_29 e
example : tests check_3bca8d2c5830_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十九条（节选）　利用古树名木大树开展旅游、科普等活动，古树名木大树主管部门应当组织专家进行论证，
同一记录办理事项核对
-/
def check_e79eae5b1b8a_39 : Rule :=
  ⟨"利用古树名木大树开展旅游、科普等活动，古树名木大树主管部门应当", false, .actOrganize, "专家进行论证"⟩
theorem rule_e79eae5b1b8a_39 (e : Evidence) :
    review check_e79eae5b1b8a_39 e = .matched ↔ backed check_e79eae5b1b8a_39 e :=
  matched_iff check_e79eae5b1b8a_39 e
example : tests check_e79eae5b1b8a_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十二条（节选）　在古茶树集中分布区域，县级人民政府应当划定保护范围，
同一记录办理事项核对
-/
def check_6ef9cc845d8f_12 : Rule :=
  ⟨"在古茶树集中分布区域，县级人民政府应当", false, .actDemarcate, "保护范围"⟩
theorem rule_6ef9cc845d8f_12 (e : Evidence) :
    review check_6ef9cc845d8f_12 e = .matched ↔ backed check_6ef9cc845d8f_12 e :=
  matched_iff check_6ef9cc845d8f_12 e
example : tests check_6ef9cc845d8f_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第三十九条（节选）　必要时，可以通知委托人到场见证。
同一记录可选事项核对
-/
def check_7c4598d5db53_39 : Rule :=
  ⟨"必要时，可以", true, .actNotify, "委托人到场见证"⟩
theorem rule_7c4598d5db53_39 (e : Evidence) :
    review check_7c4598d5db53_39 e = .matched ↔ backed check_7c4598d5db53_39 e :=
  matched_iff check_7c4598d5db53_39 e
example : tests check_7c4598d5db53_39 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十三条（节选）　省和市州人民政府司法行政部门应当建立完善随机抽取检查对象、随机选派检查人员工作机制，
同一记录办理事项核对
-/
def check_7c4598d5db53_43 : Rule :=
  ⟨"省和市州人民政府司法行政部门应当", false, .actBuild, "完善随机抽取检查对象、随机选派检查人员工作机制"⟩
theorem rule_7c4598d5db53_43 (e : Evidence) :
    review check_7c4598d5db53_43 e = .matched ↔ backed check_7c4598d5db53_43 e :=
  matched_iff check_7c4598d5db53_43 e
example : tests check_7c4598d5db53_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第三十一条（节选）　国有林场管理机构应当建立健全森林资源档案管理制度;利用现代科技手段建立森林资源信息库，
同一记录办理事项核对
-/
def check_d2f6205bd09d_31 : Rule :=
  ⟨"国有林场管理机构应当", false, .actBuildAndImprove, "森林资源档案管理制度;利用现代科技手段建立森林资源信息库"⟩
theorem rule_d2f6205bd09d_31 (e : Evidence) :
    review check_d2f6205bd09d_31 e = .matched ↔ backed check_d2f6205bd09d_31 e :=
  matched_iff check_d2f6205bd09d_31 e
example : tests check_d2f6205bd09d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第七十一条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_3f94a88eb82f_71 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_3f94a88eb82f_71 (e : Evidence) :
    review check_3f94a88eb82f_71 e = .matched ↔ backed check_3f94a88eb82f_71 e :=
  matched_iff check_3f94a88eb82f_71 e
example : tests check_3f94a88eb82f_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十二条（节选）　在夜郎湖行驶的船舶应当配备符合国家规定的防止污染水源的设备，
同一记录办理事项核对
-/
def check_af61c35e1ea6_12 : Rule :=
  ⟨"在夜郎湖行驶的船舶应当", false, .actEquip, "符合国家规定的防止污染水源的设备"⟩
theorem rule_af61c35e1ea6_12 (e : Evidence) :
    review check_af61c35e1ea6_12 e = .matched ↔ backed check_af61c35e1ea6_12 e :=
  matched_iff check_af61c35e1ea6_12 e
example : tests check_af61c35e1ea6_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十七条（节选）　渣土消纳场和垃圾填埋场应当实施分区作业，
同一记录办理事项核对
-/
def check_af8aece8f9ad_57 : Rule :=
  ⟨"渣土消纳场和垃圾填埋场应当", false, .actApply, "分区作业"⟩
theorem rule_af8aece8f9ad_57 (e : Evidence) :
    review check_af8aece8f9ad_57 e = .matched ↔ backed check_af8aece8f9ad_57 e :=
  matched_iff check_af8aece8f9ad_57 e
example : tests check_af8aece8f9ad_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第三条（节选）　学前教育应当落实立德树人根本任务，
同一记录办理事项核对
-/
def check_6a8eee119388_3 : Rule :=
  ⟨"学前教育应当", false, .actImplement, "立德树人根本任务"⟩
theorem rule_6a8eee119388_3 (e : Evidence) :
    review check_6a8eee119388_3 e = .matched ↔ backed check_6a8eee119388_3 e :=
  matched_iff check_6a8eee119388_3 e
example : tests check_6a8eee119388_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第九条（节选）　有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_8c87335f528a_9 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_8c87335f528a_9 (e : Evidence) :
    review check_8c87335f528a_9 e = .matched ↔ backed check_8c87335f528a_9 e :=
  matched_iff check_8c87335f528a_9 e
example : tests check_8c87335f528a_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二十条（节选）　地铁、公交、车站、机场、旅游景点等人员聚集和流动的公共场所，应当建立对性骚扰的防范和干预机制，
同一记录办理事项核对
-/
def check_8c87335f528a_20 : Rule :=
  ⟨"地铁、公交、车站、机场、旅游景点等人员聚集和流动的公共场所，应当", false, .actBuild, "对性骚扰的防范和干预机制"⟩
theorem rule_8c87335f528a_20 (e : Evidence) :
    review check_8c87335f528a_20 e = .matched ↔ backed check_8c87335f528a_20 e :=
  matched_iff check_8c87335f528a_20 e
example : tests check_8c87335f528a_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第四条（节选）　公民在行使集会、游行、示威权利的时候，必须遵守宪法、法律和法规，
同一记录办理事项核对
-/
def check_e270f298d61e_4 : Rule :=
  ⟨"公民在行使集会、游行、示威权利的时候，必须", false, .actObserve, "宪法、法律和法规"⟩
theorem rule_e270f298d61e_4 (e : Evidence) :
    review check_e270f298d61e_4 e = .matched ↔ backed check_e270f298d61e_4 e :=
  matched_iff check_e270f298d61e_4 e
example : tests check_e270f298d61e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十六条（节选）　职工二百人以上的企业、事业单位、社会组织的工会，可以设立专职工会主席。
同一记录可选事项核对
-/
def check_43176c0f8570_16 : Rule :=
  ⟨"职工二百人以上的企业、事业单位、社会组织的工会，可以", true, .actCreate, "专职工会主席"⟩
theorem rule_43176c0f8570_16 (e : Evidence) :
    review check_43176c0f8570_16 e = .matched ↔ backed check_43176c0f8570_16 e :=
  matched_iff check_43176c0f8570_16 e
example : tests check_43176c0f8570_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第十八条（节选）　取得特许经营权的经营者，应当支付市政公用事业特许经营权使用费。
同一记录办理事项核对
-/
def check_68dfe638cb55_18 : Rule :=
  ⟨"取得特许经营权的经营者，应当", false, .actRemit, "市政公用事业特许经营权使用费"⟩
theorem rule_68dfe638cb55_18 (e : Evidence) :
    review check_68dfe638cb55_18 e = .matched ↔ backed check_68dfe638cb55_18 e :=
  matched_iff check_68dfe638cb55_18 e
example : tests check_68dfe638cb55_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十二条（节选）　建设工程服务机构和监理单位及其从业人员从事建筑活动，应当执行工程建设标准、规范和规程，
同一记录办理事项核对
-/
def check_314e16b7b217_32 : Rule :=
  ⟨"建设工程服务机构和监理单位及其从业人员从事建筑活动，应当", false, .actExecute, "工程建设标准、规范和规程"⟩
theorem rule_314e16b7b217_32 (e : Evidence) :
    review check_314e16b7b217_32 e = .matched ↔ backed check_314e16b7b217_32 e :=
  matched_iff check_314e16b7b217_32 e
example : tests check_314e16b7b217_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十二条（节选）　慈善行业组织应当健全行业规范，
同一记录办理事项核对
-/
def check_d6c709412b76_12 : Rule :=
  ⟨"慈善行业组织应当", false, .actStrengthen, "行业规范"⟩
theorem rule_d6c709412b76_12 (e : Evidence) :
    review check_d6c709412b76_12 e = .matched ↔ backed check_d6c709412b76_12 e :=
  matched_iff check_d6c709412b76_12 e
example : tests check_d6c709412b76_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十二条（节选）　各级政务服务中心应当建立健全政务服务大厅管理制度,提高政务服务质量,规范政务服务行为,维护政务服务秩序。
同一记录办理事项核对
-/
def check_8c04426c8c57_52 : Rule :=
  ⟨"各级政务服务中心应当", false, .actBuildAndImprove, "政务服务大厅管理制度,提高政务服务质量,规范政务服务行为,维护政务服务秩序"⟩
theorem rule_8c04426c8c57_52 (e : Evidence) :
    review check_8c04426c8c57_52 e = .matched ↔ backed check_8c04426c8c57_52 e :=
  matched_iff check_8c04426c8c57_52 e
example : tests check_8c04426c8c57_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十六条（节选）　旅游景区景点经营者应当完善旅游设施设备，
同一记录办理事项核对
-/
def check_0b7bbd2bd614_26 : Rule :=
  ⟨"旅游景区景点经营者应当", false, .actImprove, "旅游设施设备"⟩
theorem rule_0b7bbd2bd614_26 (e : Evidence) :
    review check_0b7bbd2bd614_26 e = .matched ↔ backed check_0b7bbd2bd614_26 e :=
  matched_iff check_0b7bbd2bd614_26 e
example : tests check_0b7bbd2bd614_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第六条（节选）　村（居）民应当履行清洁义务，
同一记录办理事项核对
-/
def check_11dd5901e280_6 : Rule :=
  ⟨"村（居）民应当", false, .actFulfill, "清洁义务"⟩
theorem rule_11dd5901e280_6 (e : Evidence) :
    review check_11dd5901e280_6 e = .matched ↔ backed check_11dd5901e280_6 e :=
  matched_iff check_11dd5901e280_6 e
example : tests check_11dd5901e280_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第四十一条（节选）　经省级人民政府有关主管部门考核合格的林业科研机构、高等院校及其他检验机构，可以接受林业主管部门的委托，
同一记录可选事项核对
-/
def check_bf9b91065aed_41 : Rule :=
  ⟨"经省级人民政府有关主管部门考核合格的林业科研机构、高等院校及其他检验机构，可以", true, .actUndergo, "林业主管部门的委托"⟩
theorem rule_bf9b91065aed_41 (e : Evidence) :
    review check_bf9b91065aed_41 e = .matched ↔ backed check_bf9b91065aed_41 e :=
  matched_iff check_bf9b91065aed_41 e
example : tests check_bf9b91065aed_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十条（节选）　县级以上人民政府设立的森林、林木、林地流转交易服务机构，应当建立流转信息库，
同一记录办理事项核对
-/
def check_99079c04de67_20 : Rule :=
  ⟨"县级以上人民政府设立的森林、林木、林地流转交易服务机构，应当", false, .actBuild, "流转信息库"⟩
theorem rule_99079c04de67_20 (e : Evidence) :
    review check_99079c04de67_20 e = .matched ↔ backed check_99079c04de67_20 e :=
  matched_iff check_99079c04de67_20 e
example : tests check_99079c04de67_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第八条（节选）　民族乡应当遵守法律、法规和政策，
同一记录办理事项核对
-/
def check_ed8ac5f24ffd_8 : Rule :=
  ⟨"民族乡应当", false, .actObserve, "法律、法规和政策"⟩
theorem rule_ed8ac5f24ffd_8 (e : Evidence) :
    review check_ed8ac5f24ffd_8 e = .matched ↔ backed check_ed8ac5f24ffd_8 e :=
  matched_iff check_ed8ac5f24ffd_8 e
example : tests check_ed8ac5f24ffd_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第六条（节选）　省人民政府住房和城乡建设行政主管部门、发展和改革部门应当制定民用建筑节能技术、工艺、材料、设备的推广使用、限制使用、禁止使用目录，
同一记录办理事项核对
-/
def check_0149c14be79d_6 : Rule :=
  ⟨"省人民政府住房和城乡建设行政主管部门、发展和改革部门应当", false, .actMake, "民用建筑节能技术、工艺、材料、设备的推广使用、限制使用、禁止使用目录"⟩
theorem rule_0149c14be79d_6 (e : Evidence) :
    review check_0149c14be79d_6 e = .matched ↔ backed check_0149c14be79d_6 e :=
  matched_iff check_0149c14be79d_6 e
example : tests check_0149c14be79d_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十九条（节选）　绿色建筑发展应当遵循全面推进、突出重点，
同一记录办理事项核对
-/
def check_0149c14be79d_29 : Rule :=
  ⟨"绿色建筑发展应当", false, .actFollow, "全面推进、突出重点"⟩
theorem rule_0149c14be79d_29 (e : Evidence) :
    review check_0149c14be79d_29 e = .matched ↔ backed check_0149c14be79d_29 e :=
  matched_iff check_0149c14be79d_29 e
example : tests check_0149c14be79d_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十一条（节选）　进入机场地区的车辆，应当遵守道路交通安全管理相关法律法规的规定，
同一记录办理事项核对
-/
def check_c16980c9bd82_31 : Rule :=
  ⟨"进入机场地区的车辆，应当", false, .actObserve, "道路交通安全管理相关法律法规的规定"⟩
theorem rule_c16980c9bd82_31 (e : Evidence) :
    review check_c16980c9bd82_31 e = .matched ↔ backed check_c16980c9bd82_31 e :=
  matched_iff check_c16980c9bd82_31 e
example : tests check_c16980c9bd82_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十五条（节选）　查封、扣押、冻结涉案财物，应当遵守法定权限、条件和程序，
同一记录办理事项核对
-/
def check_8717252db81a_55 : Rule :=
  ⟨"查封、扣押、冻结涉案财物，应当", false, .actObserve, "法定权限、条件和程序"⟩
theorem rule_8717252db81a_55 (e : Evidence) :
    review check_8717252db81a_55 e = .matched ↔ backed check_8717252db81a_55 e :=
  matched_iff check_8717252db81a_55 e
example : tests check_8717252db81a_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第二十三条（节选）　水库、水电站的所有者、管理者或者经营者应当编制调度规程、年度调度运用计划、安全管理专项应急预案、防汛抢险应急预案，
同一记录办理事项核对
-/
def check_7a1225cc6167_23 : Rule :=
  ⟨"水库、水电站的所有者、管理者或者经营者应当", false, .actPrepare, "调度规程、年度调度运用计划、安全管理专项应急预案、防汛抢险应急预案"⟩
theorem rule_7a1225cc6167_23 (e : Evidence) :
    review check_7a1225cc6167_23 e = .matched ↔ backed check_7a1225cc6167_23 e :=
  matched_iff check_7a1225cc6167_23 e
example : tests check_7a1225cc6167_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十六条（节选）　未达到水环境质量目标的有关人民政府，应当制定水环境质量限期达标规划，
同一记录办理事项核对
-/
def check_065fd24002b8_16 : Rule :=
  ⟨"未达到水环境质量目标的有关人民政府，应当", false, .actMake, "水环境质量限期达标规划"⟩
theorem rule_065fd24002b8_16 (e : Evidence) :
    review check_065fd24002b8_16 e = .matched ↔ backed check_065fd24002b8_16 e :=
  matched_iff check_065fd24002b8_16 e
example : tests check_065fd24002b8_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十九条（节选）　生态环境主管部门应当监督入河（湖）排污口设置单位进行治理，
同一记录办理事项核对
-/
def check_1f2bc661ef49_19 : Rule :=
  ⟨"生态环境主管部门应当", false, .actOversee, "入河（湖）排污口设置单位进行治理"⟩
theorem rule_1f2bc661ef49_19 (e : Evidence) :
    review check_1f2bc661ef49_19 e = .matched ↔ backed check_1f2bc661ef49_19 e :=
  matched_iff check_1f2bc661ef49_19 e
example : tests check_1f2bc661ef49_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_e89378e5bdcf_4 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_e89378e5bdcf_4 (e : Evidence) :
    review check_e89378e5bdcf_4 e = .matched ↔ backed check_e89378e5bdcf_4 e :=
  matched_iff check_e89378e5bdcf_4 e
example : tests check_e89378e5bdcf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十二条（节选）　经营者向未成年人提供商品或者服务，应当遵守法律、法规和国家有关规定，
同一记录办理事项核对
-/
def check_e89378e5bdcf_22 : Rule :=
  ⟨"经营者向未成年人提供商品或者服务，应当", false, .actObserve, "法律、法规和国家有关规定"⟩
theorem rule_e89378e5bdcf_22 (e : Evidence) :
    review check_e89378e5bdcf_22 e = .matched ↔ backed check_e89378e5bdcf_22 e :=
  matched_iff check_e89378e5bdcf_22 e
example : tests check_e89378e5bdcf_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十九条（节选）　机关、团体、企业、事业等单位以及有固定生产经营场所的个体工商户，应当接受消防救援机构的消防监督检查。
同一记录办理事项核对
-/
def check_662daf1c56b6_59 : Rule :=
  ⟨"机关、团体、企业、事业等单位以及有固定生产经营场所的个体工商户，应当", false, .actUndergo, "消防救援机构的消防监督检查"⟩
theorem rule_662daf1c56b6_59 (e : Evidence) :
    review check_662daf1c56b6_59 e = .matched ↔ backed check_662daf1c56b6_59 e :=
  matched_iff check_662daf1c56b6_59 e
example : tests check_662daf1c56b6_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十四条（节选）　首次业主大会会议应当表决管理规约草案、业主大会议事规则草案，
同一记录办理事项核对
-/
def check_6294190bf7d2_24 : Rule :=
  ⟨"首次业主大会会议应当", false, .actVote, "管理规约草案、业主大会议事规则草案"⟩
theorem rule_6294190bf7d2_24 (e : Evidence) :
    review check_6294190bf7d2_24 e = .matched ↔ backed check_6294190bf7d2_24 e :=
  matched_iff check_6294190bf7d2_24 e
example : tests check_6294190bf7d2_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十七条（节选）　业主参与表决应当作出同意、不同意、弃权的意思表示。
同一记录办理事项核对
-/
def check_6294190bf7d2_27 : Rule :=
  ⟨"业主参与表决应当", false, .actRender, "同意、不同意、弃权的意思表示"⟩
theorem rule_6294190bf7d2_27 (e : Evidence) :
    review check_6294190bf7d2_27 e = .matched ↔ backed check_6294190bf7d2_27 e :=
  matched_iff check_6294190bf7d2_27 e
example : tests check_6294190bf7d2_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第五十五条（节选）　业主共同决定依法选聘物业服务人提供物业服务，物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_6294190bf7d2_55 : Rule :=
  ⟨"业主共同决定依法选聘物业服务人提供物业服务，物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_6294190bf7d2_55 (e : Evidence) :
    review check_6294190bf7d2_55 e = .matched ↔ backed check_6294190bf7d2_55 e :=
  matched_iff check_6294190bf7d2_55 e
example : tests check_6294190bf7d2_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十六条（节选）　涉及公众权益和公共利益的生态文明建设重大决策，或者可能对生态系统产生重大影响的建设项目，有关部门在作出决策前应当听取公众意见。
同一记录办理事项核对
-/
def check_7dcdcdea39ef_56 : Rule :=
  ⟨"涉及公众权益和公共利益的生态文明建设重大决策，或者可能对生态系统产生重大影响的建设项目，有关部门在作出决策前应当", false, .actHear, "公众意见"⟩
theorem rule_7dcdcdea39ef_56 (e : Evidence) :
    review check_7dcdcdea39ef_56 e = .matched ↔ backed check_7dcdcdea39ef_56 e :=
  matched_iff check_7dcdcdea39ef_56 e
example : tests check_7dcdcdea39ef_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第二十条（节选）　电梯销售单位应当建立电梯检查验收和销售记录制度，
同一记录办理事项核对
-/
def check_66b9ba44518c_20 : Rule :=
  ⟨"电梯销售单位应当", false, .actBuild, "电梯检查验收和销售记录制度"⟩
theorem rule_66b9ba44518c_20 (e : Evidence) :
    review check_66b9ba44518c_20 e = .matched ↔ backed check_66b9ba44518c_20 e :=
  matched_iff check_66b9ba44518c_20 e
example : tests check_66b9ba44518c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十一条（节选）　矿业权设置应当遵循市场经济规律和地质工作规律，
同一记录办理事项核对
-/
def check_7d8b127ab40a_11 : Rule :=
  ⟨"矿业权设置应当", false, .actFollow, "市场经济规律和地质工作规律"⟩
theorem rule_7d8b127ab40a_11 (e : Evidence) :
    review check_7d8b127ab40a_11 e = .matched ↔ backed check_7d8b127ab40a_11 e :=
  matched_iff check_7d8b127ab40a_11 e
example : tests check_7d8b127ab40a_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第七条（节选）　老年教育机构应当接受教育行政部门依职责开展的业务指导。
同一记录办理事项核对
-/
def check_ea27cbe79a97_7 : Rule :=
  ⟨"老年教育机构应当", false, .actUndergo, "教育行政部门依职责开展的业务指导"⟩
theorem rule_ea27cbe79a97_7 (e : Evidence) :
    review check_ea27cbe79a97_7 e = .matched ↔ backed check_ea27cbe79a97_7 e :=
  matched_iff check_ea27cbe79a97_7 e
example : tests check_ea27cbe79a97_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十四条（节选）　编制自然灾害防治规划应当遵循统筹兼顾、源头治理、确保重点、标本兼治和以防为主、防抗救相结合、工程措施与非工程措施相统一的原则，
同一记录办理事项核对
-/
def check_46c6e8b741f1_14 : Rule :=
  ⟨"编制自然灾害防治规划应当", false, .actFollow, "统筹兼顾、源头治理、确保重点、标本兼治和以防为主、防抗救相结合、工程措施与非工程措施相统一的原则"⟩
theorem rule_46c6e8b741f1_14 (e : Evidence) :
    review check_46c6e8b741f1_14 e = .matched ↔ backed check_46c6e8b741f1_14 e :=
  matched_iff check_46c6e8b741f1_14 e
example : tests check_46c6e8b741f1_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二十四条（节选）　配装眼镜应当配备相应的计量器具，
同一记录办理事项核对
-/
def check_ecb8dece76b6_24 : Rule :=
  ⟨"配装眼镜应当", false, .actEquip, "相应的计量器具"⟩
theorem rule_ecb8dece76b6_24 (e : Evidence) :
    review check_ecb8dece76b6_24 e = .matched ↔ backed check_ecb8dece76b6_24 e :=
  matched_iff check_ecb8dece76b6_24 e
example : tests check_ecb8dece76b6_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十一条（节选）　防御山洪灾害，应当采取全面规划、统筹兼顾、标本兼治、综合治理的原则和以防为主、防治结合的方针，
同一记录办理事项核对
-/
def check_a817a50ad380_11 : Rule :=
  ⟨"防御山洪灾害，应当", false, .actTake, "全面规划、统筹兼顾、标本兼治、综合治理的原则和以防为主、防治结合的方针"⟩
theorem rule_a817a50ad380_11 (e : Evidence) :
    review check_a817a50ad380_11 e = .matched ↔ backed check_a817a50ad380_11 e :=
  matched_iff check_a817a50ad380_11 e
example : tests check_a817a50ad380_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第七条（节选）　县级以上人民代表大会财政经济委员会或者常务委员会预算审查监督有关工作机构应当邀请本级人大的其他专门委员会、常委会其他工作机构共同参与预算审查工作。
同一记录办理事项核对
-/
def check_143ab9313683_7 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会或者常务委员会预算审查监督有关工作机构应当", false, .actInvite, "本级人大的其他专门委员会、常委会其他工作机构共同参与预算审查工作"⟩
theorem rule_143ab9313683_7 (e : Evidence) :
    review check_143ab9313683_7 e = .matched ↔ backed check_143ab9313683_7 e :=
  matched_iff check_143ab9313683_7 e
example : tests check_143ab9313683_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十九条（节选）　各级人民政府用于技术改造和科技发展的各类专项资金和基金应当安排一定比例的资金，
同一记录办理事项核对
-/
def check_bb0aaecca007_29 : Rule :=
  ⟨"各级人民政府用于技术改造和科技发展的各类专项资金和基金应当", false, .actArrange, "一定比例的资金"⟩
theorem rule_bb0aaecca007_29 (e : Evidence) :
    review check_bb0aaecca007_29 e = .matched ↔ backed check_bb0aaecca007_29 e :=
  matched_iff check_bb0aaecca007_29 e
example : tests check_bb0aaecca007_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
