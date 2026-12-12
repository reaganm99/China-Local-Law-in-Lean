import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十一条（节选）　行政执法机关应当定期梳理公布涉企依法不予行政处罚事项目录和涉企行政指导目录。
周期办理
-/
def check_9fe79acee7f5_31 : Rule := ⟨.period, "行政执法机关", "定期", "梳理公布涉企依法不予行政处罚事项目录和涉企行政指导目录"⟩
theorem rule_9fe79acee7f5_31 (e : Evidence) :
    review check_9fe79acee7f5_31 e = .complete ↔ fulfilled check_9fe79acee7f5_31 e :=
  complete_iff check_9fe79acee7f5_31 e
example : tests check_9fe79acee7f5_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第二十四条（节选）　公共文化体育设施以及相关服务项目，应当按照有关规定对儿童实行免费或者其他优惠。
依指定依据办理
-/
def check_004aaa24975e_24 : Rule := ⟨.basis, "公共文化体育设施以及相关服务项目，", "按照有关规定", "对儿童实行免费或者其他优惠"⟩
theorem rule_004aaa24975e_24 (e : Evidence) :
    review check_004aaa24975e_24 e = .complete ↔ fulfilled check_004aaa24975e_24 e :=
  complete_iff check_004aaa24975e_24 e
example : tests check_004aaa24975e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十八条（节选）　教育行政部门应当会同本级体育、财政等部门制定并公布本辖区学校体育健身设施向公众开放的具体实施规定。
会同办理
-/
def check_3a8e44e9d056_18 : Rule := ⟨.joint, "教育行政部门", "会同本级体育、财政等部门", "制定并公布本辖区学校体育健身设施向公众开放的具体实施规定"⟩
theorem rule_3a8e44e9d056_18 (e : Evidence) :
    review check_3a8e44e9d056_18 e = .complete ↔ fulfilled check_3a8e44e9d056_18 e :=
  complete_iff check_3a8e44e9d056_18 e
example : tests check_3a8e44e9d056_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十条（节选）　公共图书馆、城市书房等全民阅读设施的管理单位应当定期补充、更新阅读资源,组织开展优秀读物推荐、阅读能力辅导、读书交流分享、图书展览和共享等阅读推广活动。
周期办理
-/
def check_880459fb8959_20 : Rule := ⟨.period, "公共图书馆、城市书房等全民阅读设施的管理单位", "定期", "补充、更新阅读资源,组织开展优秀读物推荐、阅读能力辅导、读书交流分享、图书展览和共享等阅读推广活动"⟩
theorem rule_880459fb8959_20 (e : Evidence) :
    review check_880459fb8959_20 e = .complete ↔ fulfilled check_880459fb8959_20 e :=
  complete_iff check_880459fb8959_20 e
example : tests check_880459fb8959_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第二十二条（节选）　市、县(市、区)新闻出版主管部门应当会同有关单位建立阅读推广人信息库,并为阅读推广人提供相关知识和技能培训。
会同办理
-/
def check_880459fb8959_22 : Rule := ⟨.joint, "市、县(市、区)新闻出版主管部门", "会同有关单位", "建立阅读推广人信息库,并为阅读推广人提供相关知识和技能培训"⟩
theorem rule_880459fb8959_22 (e : Evidence) :
    review check_880459fb8959_22 e = .complete ↔ fulfilled check_880459fb8959_22 e :=
  complete_iff check_880459fb8959_22 e
example : tests check_880459fb8959_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十五条（节选）　犬只因其他原因死亡的，养犬人应当及时自行对犬只进行无害化处理，
及时办理
-/
def check_997e8192ec38_25 : Rule := ⟨.time, "犬只因其他原因死亡的，养犬人", "及时", "自行对犬只进行无害化处理"⟩
theorem rule_997e8192ec38_25 (e : Evidence) :
    review check_997e8192ec38_25 e = .complete ↔ fulfilled check_997e8192ec38_25 e :=
  complete_iff check_997e8192ec38_25 e
example : tests check_997e8192ec38_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文节选
第七条（节选）　住宅有发生安全事故现实危险的，市、县（市、区）住房城乡建设主管部门应当立即告知住宅使用安全责任人，
立即办理
-/
def check_23340c0303dc_7 : Rule := ⟨.time, "住宅有发生安全事故现实危险的，市、县（市、区）住房城乡建设主管部门", "立即", "告知住宅使用安全责任人"⟩
theorem rule_23340c0303dc_7 (e : Evidence) :
    review check_23340c0303dc_7 e = .complete ↔ fulfilled check_23340c0303dc_7 e :=
  complete_iff check_23340c0303dc_7 e
example : tests check_23340c0303dc_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十二条（节选）　直接与家政服务消费者建立家政服务关系的家政服务人员，应当及时在家政服务管理平台上录入个人身份信息、健康状况、从业经历、服务技能等信息。
及时办理
-/
def check_a77f55251856_12 : Rule := ⟨.time, "直接与家政服务消费者建立家政服务关系的家政服务人员，", "及时", "在家政服务管理平台上录入个人身份信息、健康状况、从业经历、服务技能等信息"⟩
theorem rule_a77f55251856_12 (e : Evidence) :
    review check_a77f55251856_12 e = .complete ↔ fulfilled check_a77f55251856_12 e :=
  complete_iff check_a77f55251856_12 e
example : tests check_a77f55251856_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十条（节选）　市民政部门应当会同有关部门建立为老志愿服务激励制度。
会同办理
-/
def check_bbae76bc49ab_10 : Rule := ⟨.joint, "市民政部门", "会同有关部门", "建立为老志愿服务激励制度"⟩
theorem rule_bbae76bc49ab_10 (e : Evidence) :
    review check_bbae76bc49ab_10 e = .complete ↔ fulfilled check_bbae76bc49ab_10 e :=
  complete_iff check_bbae76bc49ab_10 e
example : tests check_bbae76bc49ab_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第二十九条（节选）　主要街道和重要景观区域内的建（构）筑物和公共设施应当按照市、县（市）人民政府的规定设置景观灯光设施。
依指定依据办理
-/
def check_82ed56df4de1_29 : Rule := ⟨.basis, "主要街道和重要景观区域内的建（构）筑物和公共设施", "按照市、县（市）人民政府的规定", "设置景观灯光设施"⟩
theorem rule_82ed56df4de1_29 (e : Evidence) :
    review check_82ed56df4de1_29 e = .complete ↔ fulfilled check_82ed56df4de1_29 e :=
  complete_iff check_82ed56df4de1_29 e
example : tests check_82ed56df4de1_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十二条（节选）　市、县（市、区）气象主管机构应当会同自然资源和规划、生态环境等部门开展城市通风廊道研究。
会同办理
-/
def check_a4f1dc7cdb2e_12 : Rule := ⟨.joint, "市、县（市、区）气象主管机构", "会同自然资源和规划、生态环境等部门", "开展城市通风廊道研究"⟩
theorem rule_a4f1dc7cdb2e_12 (e : Evidence) :
    review check_a4f1dc7cdb2e_12 e = .complete ↔ fulfilled check_a4f1dc7cdb2e_12 e :=
  complete_iff check_a4f1dc7cdb2e_12 e
example : tests check_a4f1dc7cdb2e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第十一条（节选）　市、永嘉县文化主管部门应当会同人力资源和社会保障部门完善人才引进和激励机制，
会同办理
-/
def check_322ca1b35b72_11 : Rule := ⟨.joint, "市、永嘉县文化主管部门", "会同人力资源和社会保障部门", "完善人才引进和激励机制"⟩
theorem rule_322ca1b35b72_11 (e : Evidence) :
    review check_322ca1b35b72_11 e = .complete ↔ fulfilled check_322ca1b35b72_11 e :=
  complete_iff check_322ca1b35b72_11 e
example : tests check_322ca1b35b72_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十八条（节选）　市、县（市、区）物业管理主管部门应当会同相关行政部门加强物业服务公共信用管理，
会同办理
-/
def check_a02c5e47175c_48 : Rule := ⟨.joint, "市、县（市、区）物业管理主管部门", "会同相关行政部门", "加强物业服务公共信用管理"⟩
theorem rule_a02c5e47175c_48 (e : Evidence) :
    review check_a02c5e47175c_48 e = .complete ↔ fulfilled check_a02c5e47175c_48 e :=
  complete_iff check_a02c5e47175c_48 e
example : tests check_a02c5e47175c_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十四条（节选）　市、县（市、区）农业农村主管部门应当会同有关部门加强对瓯柑产品加工的技术指导和服务，
会同办理
-/
def check_0c1985eb45d7_24 : Rule := ⟨.joint, "市、县（市、区）农业农村主管部门", "会同有关部门", "加强对瓯柑产品加工的技术指导和服务"⟩
theorem rule_0c1985eb45d7_24 (e : Evidence) :
    review check_0c1985eb45d7_24 e = .complete ↔ fulfilled check_0c1985eb45d7_24 e :=
  complete_iff check_0c1985eb45d7_24 e
example : tests check_0c1985eb45d7_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十七条（节选）　市、县（市、区）市场监督管理部门应当会同有关部门完善和落实瓯柑品牌培育、保护、运用机制，
会同办理
-/
def check_0c1985eb45d7_27 : Rule := ⟨.joint, "市、县（市、区）市场监督管理部门", "会同有关部门", "完善和落实瓯柑品牌培育、保护、运用机制"⟩
theorem rule_0c1985eb45d7_27 (e : Evidence) :
    review check_0c1985eb45d7_27 e = .complete ↔ fulfilled check_0c1985eb45d7_27 e :=
  complete_iff check_0c1985eb45d7_27 e
example : tests check_0c1985eb45d7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第九条（节选）　生态环境服务机构提供建设项目竣工污染防治设施验收服务，应当如实记录生态环境影响评价批准文件落实情况，
如实提供
-/
def check_ab14418ded0d_9 : Rule := ⟨.truthful, "生态环境服务机构提供建设项目竣工污染防治设施验收服务，", "如实", "记录生态环境影响评价批准文件落实情况"⟩
theorem rule_ab14418ded0d_9 (e : Evidence) :
    review check_ab14418ded0d_9 e = .complete ↔ fulfilled check_ab14418ded0d_9 e :=
  complete_iff check_ab14418ded0d_9 e
example : tests check_ab14418ded0d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十六条（节选）　市交通运输主管部门应当定期对轨道交通运营单位服务质量进行评价，
周期办理
-/
def check_c206b574bfef_26 : Rule := ⟨.period, "市交通运输主管部门", "定期", "对轨道交通运营单位服务质量进行评价"⟩
theorem rule_c206b574bfef_26 (e : Evidence) :
    review check_c206b574bfef_26 e = .complete ↔ fulfilled check_c206b574bfef_26 e :=
  complete_iff check_c206b574bfef_26 e
example : tests check_c206b574bfef_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三十八条（节选）　发生突发事件，轨道交通建设单位或者运营单位应当立即启动应急处置方案，
立即办理
-/
def check_c206b574bfef_38 : Rule := ⟨.time, "发生突发事件，轨道交通建设单位或者运营单位", "立即", "启动应急处置方案"⟩
theorem rule_c206b574bfef_38 (e : Evidence) :
    review check_c206b574bfef_38 e = .complete ↔ fulfilled check_c206b574bfef_38 e :=
  complete_iff check_c206b574bfef_38 e
example : tests check_c206b574bfef_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
