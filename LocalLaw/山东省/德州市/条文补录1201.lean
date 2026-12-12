import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十四条（节选）　市、县（市、区）人民政府市场监管主管部门应当会同有关部门加强对乐陵金丝小枣地理标志产品的产地范围、名称、质量特色、标准符合性、专用标志使用等方面的日常监管，
会同办理
-/
def check_44f21b9e8bee_34 : Rule := ⟨.joint, "市、县（市、区）人民政府市场监管主管部门", "会同有关部门", "加强对乐陵金丝小枣地理标志产品的产地范围、名称、质量特色、标准符合性、专用标志使用等方面的日常监管"⟩
theorem rule_44f21b9e8bee_34 (e : Evidence) :
    review check_44f21b9e8bee_34 e = .complete ↔ fulfilled check_44f21b9e8bee_34 e :=
  complete_iff check_44f21b9e8bee_34 e
example : tests check_44f21b9e8bee_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十六条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（市、区）人民政府应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，
及时办理
-/
def check_8c5dca763ec2_46 : Rule := ⟨.time, "因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，市、县（市、区）人民政府", "及时", "制定推动经济循环畅通和稳定持续发展的扶持政策"⟩
theorem rule_8c5dca763ec2_46 (e : Evidence) :
    review check_8c5dca763ec2_46 e = .complete ↔ fulfilled check_8c5dca763ec2_46 e :=
  complete_iff check_8c5dca763ec2_46 e
example : tests check_8c5dca763ec2_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十七条（节选）　市供热主管部门应当会同市市场监督管理部门制定供用热合同范本。
会同办理
-/
def check_43aa2e61ea56_17 : Rule := ⟨.joint, "市供热主管部门", "会同市市场监督管理部门", "制定供用热合同范本"⟩
theorem rule_43aa2e61ea56_17 (e : Evidence) :
    review check_43aa2e61ea56_17 e = .complete ↔ fulfilled check_43aa2e61ea56_17 e :=
  complete_iff check_43aa2e61ea56_17 e
example : tests check_43aa2e61ea56_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三十六条（节选）　热用户室内（含储藏室、车库等）供用热设施发生泄漏等紧急情况，对公共安全和其他热用户的利益造成严重影响时，供热企业应当立即采取应急措施。
立即办理
-/
def check_43aa2e61ea56_36 : Rule := ⟨.time, "热用户室内（含储藏室、车库等）供用热设施发生泄漏等紧急情况，对公共安全和其他热用户的利益造成严重影响时，供热企业", "立即", "采取应急措施"⟩
theorem rule_43aa2e61ea56_36 (e : Evidence) :
    review check_43aa2e61ea56_36 e = .complete ↔ fulfilled check_43aa2e61ea56_36 e :=
  complete_iff check_43aa2e61ea56_36 e
example : tests check_43aa2e61ea56_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第十九条（节选）　体育主管部门资助的健身器材，达到报废期的应当按照资产管理有关规定履行报废程序，
依指定依据办理
-/
def check_01a8c92a13f5_19 : Rule := ⟨.basis, "体育主管部门资助的健身器材，达到报废期的", "按照资产管理有关规定", "履行报废程序"⟩
theorem rule_01a8c92a13f5_19 (e : Evidence) :
    review check_01a8c92a13f5_19 e = .complete ↔ fulfilled check_01a8c92a13f5_19 e :=
  complete_iff check_01a8c92a13f5_19 e
example : tests check_01a8c92a13f5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_8d0b85326c95_27 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_8d0b85326c95_27 (e : Evidence) :
    review check_8d0b85326c95_27 e = .complete ↔ fulfilled check_8d0b85326c95_27 e :=
  complete_iff check_8d0b85326c95_27 e
example : tests check_8d0b85326c95_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十二条（节选）　民政部门应当会同公安、市场监管、应急、卫生健康等部门建立跨部门协同监管机制，
会同办理
-/
def check_ea2533851d58_62 : Rule := ⟨.joint, "民政部门", "会同公安、市场监管、应急、卫生健康等部门", "建立跨部门协同监管机制"⟩
theorem rule_ea2533851d58_62 (e : Evidence) :
    review check_ea2533851d58_62 e = .complete ↔ fulfilled check_ea2533851d58_62 e :=
  complete_iff check_ea2533851d58_62 e
example : tests check_ea2533851d58_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十四条（节选）　公告、地方性法规文本以及草案的说明、审议结果报告等应当及时在《德州市人民代表大会常务委员会公报》和德州人大官方网站以及《德州日报》上刊载。
及时办理
-/
def check_36473c9b213a_64 : Rule := ⟨.time, "公告、地方性法规文本以及草案的说明、审议结果报告等", "及时", "在《德州市人民代表大会常务委员会公报》和德州人大官方网站以及《德州日报》上刊载"⟩
theorem rule_36473c9b213a_64 (e : Evidence) :
    review check_36473c9b213a_64 e = .complete ↔ fulfilled check_36473c9b213a_64 e :=
  complete_iff check_36473c9b213a_64 e
example : tests check_36473c9b213a_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十三条（节选）　城乡供水主管部门应当定期对供水单位的运营情况和供水经营协议履行情况进行监测评估，
周期办理
-/
def check_85f4f6db0340_33 : Rule := ⟨.period, "城乡供水主管部门", "定期", "对供水单位的运营情况和供水经营协议履行情况进行监测评估"⟩
theorem rule_85f4f6db0340_33 (e : Evidence) :
    review check_85f4f6db0340_33 e = .complete ↔ fulfilled check_85f4f6db0340_33 e :=
  complete_iff check_85f4f6db0340_33 e
example : tests check_85f4f6db0340_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十九条（节选）　供水设施发生故障或者损坏时，供水单位应当立即组织抢修，
立即办理
-/
def check_85f4f6db0340_39 : Rule := ⟨.time, "供水设施发生故障或者损坏时，供水单位", "立即", "组织抢修"⟩
theorem rule_85f4f6db0340_39 (e : Evidence) :
    review check_85f4f6db0340_39 e = .complete ↔ fulfilled check_85f4f6db0340_39 e :=
  complete_iff check_85f4f6db0340_39 e
example : tests check_85f4f6db0340_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十一条（节选）　市、大运河沿线县（区）住房城乡建设部门应当会同文化和旅游主管部门加强历史建筑、传统村落保护，
会同办理
-/
def check_c277aa3a10cc_21 : Rule := ⟨.joint, "市、大运河沿线县（区）住房城乡建设部门", "会同文化和旅游主管部门", "加强历史建筑、传统村落保护"⟩
theorem rule_c277aa3a10cc_21 (e : Evidence) :
    review check_c277aa3a10cc_21 e = .complete ↔ fulfilled check_c277aa3a10cc_21 e :=
  complete_iff check_c277aa3a10cc_21 e
example : tests check_c277aa3a10cc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十二条（节选）　市、大运河沿线县（区）民政部门应当会同文化和旅游等部门加强对具有大运河文化元素的地名保护，
会同办理
-/
def check_c277aa3a10cc_22 : Rule := ⟨.joint, "市、大运河沿线县（区）民政部门", "会同文化和旅游等部门", "加强对具有大运河文化元素的地名保护"⟩
theorem rule_c277aa3a10cc_22 (e : Evidence) :
    review check_c277aa3a10cc_22 e = .complete ↔ fulfilled check_c277aa3a10cc_22 e :=
  complete_iff check_c277aa3a10cc_22 e
example : tests check_c277aa3a10cc_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十三条（节选）　市、大运河沿线县（区）商务部门应当会同文化和旅游、市场监管部门加强对与大运河相关老字号的认定，
会同办理
-/
def check_c277aa3a10cc_23 : Rule := ⟨.joint, "市、大运河沿线县（区）商务部门", "会同文化和旅游、市场监管部门", "加强对与大运河相关老字号的认定"⟩
theorem rule_c277aa3a10cc_23 (e : Evidence) :
    review check_c277aa3a10cc_23 e = .complete ↔ fulfilled check_c277aa3a10cc_23 e :=
  complete_iff check_c277aa3a10cc_23 e
example : tests check_c277aa3a10cc_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十九条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当会同大数据等有关部门加强大运河文化保护传承利用数字化建设，
会同办理
-/
def check_c277aa3a10cc_29 : Rule := ⟨.joint, "市、大运河沿线县（区）文化和旅游主管部门", "会同大数据等有关部门", "加强大运河文化保护传承利用数字化建设"⟩
theorem rule_c277aa3a10cc_29 (e : Evidence) :
    review check_c277aa3a10cc_29 e = .complete ↔ fulfilled check_c277aa3a10cc_29 e :=
  complete_iff check_c277aa3a10cc_29 e
example : tests check_c277aa3a10cc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第三十一条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当会同有关部门编制大运河文化遗产保护应急预案，
会同办理
-/
def check_c277aa3a10cc_31 : Rule := ⟨.joint, "市、大运河沿线县（区）文化和旅游主管部门", "会同有关部门", "编制大运河文化遗产保护应急预案"⟩
theorem rule_c277aa3a10cc_31 (e : Evidence) :
    review check_c277aa3a10cc_31 e = .complete ↔ fulfilled check_c277aa3a10cc_31 e :=
  complete_iff check_c277aa3a10cc_31 e
example : tests check_c277aa3a10cc_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第三十五条（节选）　重污染天气的预警解除后，市、县（市、区）人民政府应当及时发布公告，
及时办理
-/
def check_0470e0d492b7_35 : Rule := ⟨.time, "重污染天气的预警解除后，市、县（市、区）人民政府", "及时", "发布公告"⟩
theorem rule_0470e0d492b7_35 (e : Evidence) :
    review check_0470e0d492b7_35 e = .complete ↔ fulfilled check_0470e0d492b7_35 e :=
  complete_iff check_0470e0d492b7_35 e
example : tests check_0470e0d492b7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十六条（节选）　建立志愿服务记录、评价、时间储蓄制度，志愿服务组织安排志愿者参与志愿服务活动，应当如实记录相关信息。
如实提供
-/
def check_ca88c5c4a100_26 : Rule := ⟨.truthful, "建立志愿服务记录、评价、时间储蓄制度，志愿服务组织安排志愿者参与志愿服务活动，", "如实", "记录相关信息"⟩
theorem rule_ca88c5c4a100_26 (e : Evidence) :
    review check_ca88c5c4a100_26 e = .complete ↔ fulfilled check_ca88c5c4a100_26 e :=
  complete_iff check_ca88c5c4a100_26 e
example : tests check_ca88c5c4a100_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十九条（节选）　市、县（市、区）生活垃圾分类管理主管部门应当会同有关部门根据国家、省有关规定和要求，
会同办理
-/
def check_5258097beab7_19 : Rule := ⟨.joint, "市、县（市、区）生活垃圾分类管理主管部门", "会同有关部门", "根据国家、省有关规定和要求"⟩
theorem rule_5258097beab7_19 (e : Evidence) :
    review check_5258097beab7_19 e = .complete ↔ fulfilled check_5258097beab7_19 e :=
  complete_iff check_5258097beab7_19 e
example : tests check_5258097beab7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第二十条（节选）　生态环境部门应当会同水行政、农业农村部门加强对农田灌溉用水的水质监测，
会同办理
-/
def check_26e356267ebd_20 : Rule := ⟨.joint, "生态环境部门", "会同水行政、农业农村部门", "加强对农田灌溉用水的水质监测"⟩
theorem rule_26e356267ebd_20 (e : Evidence) :
    review check_26e356267ebd_20 e = .complete ↔ fulfilled check_26e356267ebd_20 e :=
  complete_iff check_26e356267ebd_20 e
example : tests check_26e356267ebd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十九条（节选）　农业农村主管部门应当会同财政等部门按照有关规定开展小麦、玉米等粮食作物完全成本保险和种植收入保险。
会同办理
-/
def check_26e356267ebd_39 : Rule := ⟨.joint, "农业农村主管部门", "会同财政等部门", "按照有关规定开展小麦、玉米等粮食作物完全成本保险和种植收入保险"⟩
theorem rule_26e356267ebd_39 (e : Evidence) :
    review check_26e356267ebd_39 e = .complete ↔ fulfilled check_26e356267ebd_39 e :=
  complete_iff check_26e356267ebd_39 e
example : tests check_26e356267ebd_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
