import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第二十九条（节选）　公共服务单位应当及时对评议意见回应、办理。
及时办理
-/
def check_22bdd2e2cd33_29 : Rule := ⟨.time, "公共服务单位", "及时", "对评议意见回应、办理"⟩
theorem rule_22bdd2e2cd33_29 (e : Evidence) :
    review check_22bdd2e2cd33_29 e = .complete ↔ fulfilled check_22bdd2e2cd33_29 e :=
  complete_iff check_22bdd2e2cd33_29 e
example : tests check_22bdd2e2cd33_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第十二条（节选）　市、县（区、市）人民政府自然资源主管部门应当及时将依法变更后的规划条件进行公示。
及时办理
-/
def check_45e070625b82_12 : Rule := ⟨.time, "市、县（区、市）人民政府自然资源主管部门", "及时", "将依法变更后的规划条件进行公示"⟩
theorem rule_45e070625b82_12 (e : Evidence) :
    review check_45e070625b82_12 e = .complete ↔ fulfilled check_45e070625b82_12 e :=
  complete_iff check_45e070625b82_12 e
example : tests check_45e070625b82_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十九条（节选）　从事生活垃圾处理的企业应当按照有关规定对生活垃圾进行资源化利用和无害化处理。
依指定依据办理
-/
def check_45e070625b82_29 : Rule := ⟨.basis, "从事生活垃圾处理的企业", "按照有关规定", "对生活垃圾进行资源化利用和无害化处理"⟩
theorem rule_45e070625b82_29 (e : Evidence) :
    review check_45e070625b82_29 e = .complete ↔ fulfilled check_45e070625b82_29 e :=
  complete_iff check_45e070625b82_29 e
example : tests check_45e070625b82_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第十一条（节选）　巡查时应当如实记录巡查情况、填写巡查记录表，
如实提供
-/
def check_cff69a0b8181_11 : Rule := ⟨.truthful, "巡查时", "如实", "记录巡查情况、填写巡查记录表"⟩
theorem rule_cff69a0b8181_11 (e : Evidence) :
    review check_cff69a0b8181_11 e = .complete ↔ fulfilled check_cff69a0b8181_11 e :=
  complete_iff check_cff69a0b8181_11 e
example : tests check_cff69a0b8181_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第十六条（节选）　县级以上河长制湖长制工作机构应当定期召开河长制湖长制责任单位联席会议，
周期办理
-/
def check_cff69a0b8181_16 : Rule := ⟨.period, "县级以上河长制湖长制工作机构", "定期", "召开河长制湖长制责任单位联席会议"⟩
theorem rule_cff69a0b8181_16 (e : Evidence) :
    review check_cff69a0b8181_16 e = .complete ↔ fulfilled check_cff69a0b8181_16 e :=
  complete_iff check_cff69a0b8181_16 e
example : tests check_cff69a0b8181_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十条（节选）　市、县（区、市）人民政府文化和旅游主管部门应当会同农业农村、自然资源、生态环境、住房和城乡建设、林业和草原、水行政等部门对本行政区域内的文化旅游资源进行普查、登记和评估，
会同办理
-/
def check_1e7beb315855_10 : Rule := ⟨.joint, "市、县（区、市）人民政府文化和旅游主管部门", "会同农业农村、自然资源、生态环境、住房和城乡建设、林业和草原、水行政等部门", "对本行政区域内的文化旅游资源进行普查、登记和评估"⟩
theorem rule_1e7beb315855_10 (e : Evidence) :
    review check_1e7beb315855_10 e = .complete ↔ fulfilled check_1e7beb315855_10 e :=
  complete_iff check_1e7beb315855_10 e
example : tests check_1e7beb315855_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十九条（节选）　文化旅游经营者应当依照有关规定配备安全设施，
依指定依据办理
-/
def check_1e7beb315855_29 : Rule := ⟨.basis, "文化旅游经营者", "依照有关规定", "配备安全设施"⟩
theorem rule_1e7beb315855_29 (e : Evidence) :
    review check_1e7beb315855_29 e = .complete ↔ fulfilled check_1e7beb315855_29 e :=
  complete_iff check_1e7beb315855_29 e
example : tests check_1e7beb315855_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十条（节选）　市、县（区、市）人民政府文化和旅游主管部门应当会同有关部门建立文化旅游志愿服务体系，
会同办理
-/
def check_1e7beb315855_30 : Rule := ⟨.joint, "市、县（区、市）人民政府文化和旅游主管部门", "会同有关部门", "建立文化旅游志愿服务体系"⟩
theorem rule_1e7beb315855_30 (e : Evidence) :
    review check_1e7beb315855_30 e = .complete ↔ fulfilled check_1e7beb315855_30 e :=
  complete_iff check_1e7beb315855_30 e
example : tests check_1e7beb315855_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十六条（节选）　旅游景区（点）应当按照国家有关规定对现役军人、老年人、残疾人、学生等特定对象减免门票。
依指定依据办理
-/
def check_1e7beb315855_36 : Rule := ⟨.basis, "旅游景区（点）", "按照国家有关规定", "对现役军人、老年人、残疾人、学生等特定对象减免门票"⟩
theorem rule_1e7beb315855_36 (e : Evidence) :
    review check_1e7beb315855_36 e = .complete ↔ fulfilled check_1e7beb315855_36 e :=
  complete_iff check_1e7beb315855_36 e
example : tests check_1e7beb315855_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十九条（节选）　机场、车站、商场等公共场所经营管理单位应当按照有关规定配备爱心座椅、轮椅、母婴室、公共卫生间等便民设施，
依指定依据办理
-/
def check_7e072be06668_19 : Rule := ⟨.basis, "机场、车站、商场等公共场所经营管理单位", "按照有关规定", "配备爱心座椅、轮椅、母婴室、公共卫生间等便民设施"⟩
theorem rule_7e072be06668_19 (e : Evidence) :
    review check_7e072be06668_19 e = .complete ↔ fulfilled check_7e072be06668_19 e :=
  complete_iff check_7e072be06668_19 e
example : tests check_7e072be06668_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第十一条（节选）　因沙棘林保护需要，给相关权利人的合法权益造成损失的，应当按照国家和自治区有关规定给予补偿。
依指定依据办理
-/
def check_3a5d26d120e7_11 : Rule := ⟨.basis, "因沙棘林保护需要，给相关权利人的合法权益造成损失的，", "按照国家和自治区有关规定", "给予补偿"⟩
theorem rule_3a5d26d120e7_11 (e : Evidence) :
    review check_3a5d26d120e7_11 e = .complete ↔ fulfilled check_3a5d26d120e7_11 e :=
  complete_iff check_3a5d26d120e7_11 e
example : tests check_3a5d26d120e7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当书面提出报告，
书面方式
-/
def check_c9885e79679d_24 : Rule := ⟨.written, "列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "书面", "提出报告"⟩
theorem rule_c9885e79679d_24 (e : Evidence) :
    review check_c9885e79679d_24 e = .complete ↔ fulfilled check_c9885e79679d_24 e :=
  complete_iff check_c9885e79679d_24 e
example : tests check_c9885e79679d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十二条（节选）　市、县（区）文化（文物）主管部门应当会同退役军人事务、旅游等主管部门开展红色文化资源的调查，
会同办理
-/
def check_5b6f965d9a34_12 : Rule := ⟨.joint, "市、县（区）文化（文物）主管部门", "会同退役军人事务、旅游等主管部门", "开展红色文化资源的调查"⟩
theorem rule_5b6f965d9a34_12 (e : Evidence) :
    review check_5b6f965d9a34_12 e = .complete ↔ fulfilled check_5b6f965d9a34_12 e :=
  complete_iff check_5b6f965d9a34_12 e
example : tests check_5b6f965d9a34_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十六条（节选）　市、县（区）人民政府应当及时将调整后的保护名录向社会公布。
及时办理
-/
def check_5b6f965d9a34_16 : Rule := ⟨.time, "市、县（区）人民政府", "及时", "将调整后的保护名录向社会公布"⟩
theorem rule_5b6f965d9a34_16 (e : Evidence) :
    review check_5b6f965d9a34_16 e = .complete ↔ fulfilled check_5b6f965d9a34_16 e :=
  complete_iff check_5b6f965d9a34_16 e
example : tests check_5b6f965d9a34_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十九条（节选）　在工程建设、农牧业生产或者其他作业中，单位或者个人发现红色文化资源，应当立即停止建设或者生产活动，
立即办理
-/
def check_5b6f965d9a34_19 : Rule := ⟨.time, "在工程建设、农牧业生产或者其他作业中，单位或者个人发现红色文化资源，", "立即", "停止建设或者生产活动"⟩
theorem rule_5b6f965d9a34_19 (e : Evidence) :
    review check_5b6f965d9a34_19 e = .complete ↔ fulfilled check_5b6f965d9a34_19 e :=
  complete_iff check_5b6f965d9a34_19 e
example : tests check_5b6f965d9a34_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十六条（节选）　市、县（区）人民政府文化（文物）主管部门应当会同有关主管部门统筹红色文化资源保护利用的研究、宣传、教育和践行等方面内容，
会同办理
-/
def check_5b6f965d9a34_26 : Rule := ⟨.joint, "市、县（区）人民政府文化（文物）主管部门", "会同有关主管部门", "统筹红色文化资源保护利用的研究、宣传、教育和践行等方面内容"⟩
theorem rule_5b6f965d9a34_26 (e : Evidence) :
    review check_5b6f965d9a34_26 e = .complete ↔ fulfilled check_5b6f965d9a34_26 e :=
  complete_iff check_5b6f965d9a34_26 e
example : tests check_5b6f965d9a34_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十八条（节选）　市、县（区）组织、宣传、党史、文化（文物）、退役军人事务等主管部门应当及时搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述历史、回忆录，
及时办理
-/
def check_5b6f965d9a34_28 : Rule := ⟨.time, "市、县（区）组织、宣传、党史、文化（文物）、退役军人事务等主管部门", "及时", "搜集老党员、老干部、老支前、老战士、老模范等革命前辈和模范人物的口述历史、回忆录"⟩
theorem rule_5b6f965d9a34_28 (e : Evidence) :
    review check_5b6f965d9a34_28 e = .complete ↔ fulfilled check_5b6f965d9a34_28 e :=
  complete_iff check_5b6f965d9a34_28 e
example : tests check_5b6f965d9a34_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十七条（节选）　船舶造成污染事故的，应当及时采取补救措施，
及时办理
-/
def check_0a781e34c219_17 : Rule := ⟨.time, "船舶造成污染事故的，", "及时", "采取补救措施"⟩
theorem rule_0a781e34c219_17 (e : Evidence) :
    review check_0a781e34c219_17 e = .complete ↔ fulfilled check_0a781e34c219_17 e :=
  complete_iff check_0a781e34c219_17 e
example : tests check_0a781e34c219_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
