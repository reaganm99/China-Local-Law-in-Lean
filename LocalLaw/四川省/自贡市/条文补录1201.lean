import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第九条（节选）　对在历史文化名城保护工作中做出突出贡献的单位和个人，市、县级人民政府应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_336cf44b95eb_9 : Rule := ⟨.basis, "对在历史文化名城保护工作中做出突出贡献的单位和个人，市、县级人民政府", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_336cf44b95eb_9 (e : Evidence) :
    review check_336cf44b95eb_9 e = .complete ↔ fulfilled check_336cf44b95eb_9 e :=
  complete_iff check_336cf44b95eb_9 e
example : tests check_336cf44b95eb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十条（节选）　市、县级人民政府应当定期组织有关部门和专家对保护规划的实施情况进行检查和评估，
周期办理
-/
def check_336cf44b95eb_20 : Rule := ⟨.period, "市、县级人民政府", "定期", "组织有关部门和专家对保护规划的实施情况进行检查和评估"⟩
theorem rule_336cf44b95eb_20 (e : Evidence) :
    review check_336cf44b95eb_20 e = .complete ↔ fulfilled check_336cf44b95eb_20 e :=
  complete_iff check_336cf44b95eb_20 e
example : tests check_336cf44b95eb_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第十三条（节选）　井盐历史文化资源保护名录公布之日起一年内，市、县级文化行政主管部门应当会同规划、住建主管部门对井盐历史文化资源逐一划定必要的保护范围，
会同办理
-/
def check_15d61d2c412f_13 : Rule := ⟨.joint, "井盐历史文化资源保护名录公布之日起一年内，市、县级文化行政主管部门", "会同规划、住建主管部门", "对井盐历史文化资源逐一划定必要的保护范围"⟩
theorem rule_15d61d2c412f_13 (e : Evidence) :
    review check_15d61d2c412f_13 e = .complete ↔ fulfilled check_15d61d2c412f_13 e :=
  complete_iff check_15d61d2c412f_13 e
example : tests check_15d61d2c412f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第十七条（节选）　县级文化行政主管部门应当每年开展巡查登记，
逐年办理
-/
def check_15d61d2c412f_17 : Rule := ⟨.period, "县级文化行政主管部门", "每年", "开展巡查登记"⟩
theorem rule_15d61d2c412f_17 (e : Evidence) :
    review check_15d61d2c412f_17 e = .complete ↔ fulfilled check_15d61d2c412f_17 e :=
  complete_iff check_15d61d2c412f_17 e
example : tests check_15d61d2c412f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第五十九条（节选）　地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在自贡市人民代表大会常务委员会公报、自贡人大网以及自贡日报上刊载。
及时办理
-/
def check_ae10cae5e257_59 : Rule := ⟨.time, "地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在自贡市人民代表大会常务委员会公报、自贡人大网以及自贡日报上刊载"⟩
theorem rule_ae10cae5e257_59 (e : Evidence) :
    review check_ae10cae5e257_59 e = .complete ↔ fulfilled check_ae10cae5e257_59 e :=
  complete_iff check_ae10cae5e257_59 e
example : tests check_ae10cae5e257_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第二十四条（节选）　市、县（区）人民政府应当定期向同级人民代表大会常务委员会报告优化营商环境工作。
周期办理
-/
def check_998a481e4706_24 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_998a481e4706_24 (e : Evidence) :
    review check_998a481e4706_24 e = .complete ↔ fulfilled check_998a481e4706_24 e :=
  complete_iff check_998a481e4706_24 e
example : tests check_998a481e4706_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十九条（节选）　施工单位完成施工任务后，应当及时拆除施工现场临时设施，
及时办理
-/
def check_873902405857_19 : Rule := ⟨.time, "施工单位完成施工任务后，", "及时", "拆除施工现场临时设施"⟩
theorem rule_873902405857_19 (e : Evidence) :
    review check_873902405857_19 e = .complete ↔ fulfilled check_873902405857_19 e :=
  complete_iff check_873902405857_19 e
example : tests check_873902405857_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第二十条（节选）　围挡或者围墙应当及时维护、更新，
及时办理
-/
def check_873902405857_20 : Rule := ⟨.time, "围挡或者围墙", "及时", "维护、更新"⟩
theorem rule_873902405857_20 (e : Evidence) :
    review check_873902405857_20 e = .complete ↔ fulfilled check_873902405857_20 e :=
  complete_iff check_873902405857_20 e
example : tests check_873902405857_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十四条（节选）　施工单位在施工过程中发现可能发生危险废物污染环境时，应当及时报告施工现场所在地住房城乡建设主管部门和生态环境主管部门，
及时办理
-/
def check_873902405857_44 : Rule := ⟨.time, "施工单位在施工过程中发现可能发生危险废物污染环境时，", "及时", "报告施工现场所在地住房城乡建设主管部门和生态环境主管部门"⟩
theorem rule_873902405857_44 (e : Evidence) :
    review check_873902405857_44 e = .complete ↔ fulfilled check_873902405857_44 e :=
  complete_iff check_873902405857_44 e
example : tests check_873902405857_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第十六条（节选）　市人民政府应当定期组织举办自贡灯会，
周期办理
-/
def check_0c4a4018ba94_16 : Rule := ⟨.period, "市人民政府", "定期", "组织举办自贡灯会"⟩
theorem rule_0c4a4018ba94_16 (e : Evidence) :
    review check_0c4a4018ba94_16 e = .complete ↔ fulfilled check_0c4a4018ba94_16 e :=
  complete_iff check_0c4a4018ba94_16 e
example : tests check_0c4a4018ba94_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第七条（节选）　市、县人民政府城市管理和综合执法主管部门应当会同同级自然资源、住房城乡建设、公安等有关部门编制市、县户外广告设置规划。
会同办理
-/
def check_fc82d0858a7d_7 : Rule := ⟨.joint, "市、县人民政府城市管理和综合执法主管部门", "会同同级自然资源、住房城乡建设、公安等有关部门", "编制市、县户外广告设置规划"⟩
theorem rule_fc82d0858a7d_7 (e : Evidence) :
    review check_fc82d0858a7d_7 e = .complete ↔ fulfilled check_fc82d0858a7d_7 e :=
  complete_iff check_fc82d0858a7d_7 e
example : tests check_fc82d0858a7d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第七条（节选）　接到举报的部门应当及时调查处理。
及时办理
-/
def check_a80637c54d00_7 : Rule := ⟨.time, "接到举报的部门", "及时", "调查处理"⟩
theorem rule_a80637c54d00_7 (e : Evidence) :
    review check_a80637c54d00_7 e = .complete ↔ fulfilled check_a80637c54d00_7 e :=
  complete_iff check_a80637c54d00_7 e
example : tests check_a80637c54d00_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第十三条（节选）　集中式饮用水水源地发生变化，市、区县人民政府应当及时提出划定或者调整方案，
及时办理
-/
def check_82603b88909e_13 : Rule := ⟨.time, "集中式饮用水水源地发生变化，市、区县人民政府", "及时", "提出划定或者调整方案"⟩
theorem rule_82603b88909e_13 (e : Evidence) :
    review check_82603b88909e_13 e = .complete ↔ fulfilled check_82603b88909e_13 e :=
  complete_iff check_82603b88909e_13 e
example : tests check_82603b88909e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
