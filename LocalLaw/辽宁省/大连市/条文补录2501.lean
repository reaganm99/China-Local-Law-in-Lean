import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十四条（节选）　国有土地使用权出让、国有土地租赁等应当依照国家有关规定纳入市公共资源交易平台统一交易。
行动与明示依据核对
-/
def check_45c98f39f27d_14 : Rule := ⟨"国有土地使用权出让、国有土地租赁等", .reference, "依照国家有关规定", "纳入市公共资源交易平台统一交易"⟩
theorem rule_45c98f39f27d_14 (e : Evidence) :
    review check_45c98f39f27d_14 e = .met ↔ fulfilled check_45c98f39f27d_14 e :=
  met_iff check_45c98f39f27d_14 e
example : tests check_45c98f39f27d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十五条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_212099df0f53_25 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_212099df0f53_25 (e : Evidence) :
    review check_212099df0f53_25 e = .met ↔ fulfilled check_212099df0f53_25 e :=
  met_iff check_212099df0f53_25 e
example : tests check_212099df0f53_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十条（节选）　公积金管理中心应当依法接受审计部门和财政部门的监督。
行动合法性核对
-/
def check_13fe8609b061_20 : Rule := ⟨"公积金管理中心", .lawful, "依法", "接受审计部门和财政部门的监督"⟩
theorem rule_13fe8609b061_20 (e : Evidence) :
    review check_13fe8609b061_20 e = .met ↔ fulfilled check_13fe8609b061_20 e :=
  met_iff check_13fe8609b061_20 e
example : tests check_13fe8609b061_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第二十五条（节选）　对新建居民住宅应当按照水表出户、一户一台水表的要求进行设计和施工。
行动与明示依据核对
-/
def check_eebe28fada6e_25 : Rule := ⟨"对新建居民住宅", .reference, "按照水表出户、一户一台水表的要求", "进行设计和施工"⟩
theorem rule_eebe28fada6e_25 (e : Evidence) :
    review check_eebe28fada6e_25 e = .met ↔ fulfilled check_eebe28fada6e_25 e :=
  met_iff check_eebe28fada6e_25 e
example : tests check_eebe28fada6e_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十九条（节选）　供热单位对用热设施进行更新、改造、维修、养护，应当按照规范进行设计，
行动与明示依据核对
-/
def check_374104cb7bb5_29 : Rule := ⟨"供热单位对用热设施进行更新、改造、维修、养护，", .reference, "按照规范", "进行设计"⟩
theorem rule_374104cb7bb5_29 (e : Evidence) :
    review check_374104cb7bb5_29 e = .met ↔ fulfilled check_374104cb7bb5_29 e :=
  met_iff check_374104cb7bb5_29 e
example : tests check_374104cb7bb5_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第七条（节选）　选举委员会应当依法做好华侨选民登记工作。
行动合法性核对
-/
def check_54ae7fbd9045_7 : Rule := ⟨"选举委员会", .lawful, "依法", "做好华侨选民登记工作"⟩
theorem rule_54ae7fbd9045_7 (e : Evidence) :
    review check_54ae7fbd9045_7 e = .met ↔ fulfilled check_54ae7fbd9045_7 e :=
  met_iff check_54ae7fbd9045_7 e
example : tests check_54ae7fbd9045_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十八条（节选）　用人单位和华侨应当按照规定缴存、提取、使用和转移住房公积金。
行动与明示依据核对
-/
def check_54ae7fbd9045_18 : Rule := ⟨"用人单位和华侨", .reference, "按照规定", "缴存、提取、使用和转移住房公积金"⟩
theorem rule_54ae7fbd9045_18 (e : Evidence) :
    review check_54ae7fbd9045_18 e = .met ↔ fulfilled check_54ae7fbd9045_18 e :=
  met_iff check_54ae7fbd9045_18 e
example : tests check_54ae7fbd9045_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第二十条（节选）　华侨购买房屋适用本市居民同等政策，不动产登记机构应当依法登记发证。
行动合法性核对
-/
def check_54ae7fbd9045_20 : Rule := ⟨"华侨购买房屋适用本市居民同等政策，不动产登记机构", .lawful, "依法", "登记发证"⟩
theorem rule_54ae7fbd9045_20 (e : Evidence) :
    review check_54ae7fbd9045_20 e = .met ↔ fulfilled check_54ae7fbd9045_20 e :=
  met_iff check_54ae7fbd9045_20 e
example : tests check_54ae7fbd9045_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十六条（节选）　按照规定需要进行选址论证的建设项目，应当根据相关要求进行选址论证，
行动与明示依据核对
-/
def check_a10de80f26eb_46 : Rule := ⟨"按照规定需要进行选址论证的建设项目，", .reference, "根据相关要求", "进行选址论证"⟩
theorem rule_a10de80f26eb_46 (e : Evidence) :
    review check_a10de80f26eb_46 e = .met ↔ fulfilled check_a10de80f26eb_46 e :=
  met_iff check_a10de80f26eb_46 e
example : tests check_a10de80f26eb_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处、居民委员会应当依法对设立业主大会、选举业主委员会进行组织、指导和协助。
行动合法性核对
-/
def check_39094a5725f9_28 : Rule := ⟨"乡镇人民政府、街道办事处、居民委员会", .lawful, "依法", "对设立业主大会、选举业主委员会进行组织、指导和协助"⟩
theorem rule_39094a5725f9_28 (e : Evidence) :
    review check_39094a5725f9_28 e = .met ↔ fulfilled check_39094a5725f9_28 e :=
  met_iff check_39094a5725f9_28 e
example : tests check_39094a5725f9_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第五条（节选）　技术交易当事人应当按照自愿平等、互利有偿、诚实信用和协商一致的原则进行技术交易。
行动与明示依据核对
-/
def check_24e467591258_5 : Rule := ⟨"技术交易当事人", .reference, "按照自愿平等、互利有偿、诚实信用和协商一致的原则", "进行技术交易"⟩
theorem rule_24e467591258_5 (e : Evidence) :
    review check_24e467591258_5 e = .met ↔ fulfilled check_24e467591258_5 e :=
  met_iff check_24e467591258_5 e
example : tests check_24e467591258_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第二十九条（节选）　报纸、广播、电视、网络等媒体应当积极宣传文明行为规范，
办理程度核对
-/
def check_32261f92ae51_29 : Rule := ⟨"报纸、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_32261f92ae51_29 (e : Evidence) :
    review check_32261f92ae51_29 e = .met ↔ fulfilled check_32261f92ae51_29 e :=
  met_iff check_32261f92ae51_29 e
example : tests check_32261f92ae51_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三条（节选）　本市旅游业发展应当有效保护旅游资源和生态环境，
办理程度核对
-/
def check_fbac4d2b03b2_3 : Rule := ⟨"本市旅游业发展", .quality, "有效", "保护旅游资源和生态环境"⟩
theorem rule_fbac4d2b03b2_3 (e : Evidence) :
    review check_fbac4d2b03b2_3 e = .met ↔ fulfilled check_fbac4d2b03b2_3 e :=
  met_iff check_fbac4d2b03b2_3 e
example : tests check_fbac4d2b03b2_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第十一条（节选）　对自然资源和文物等人文资源进行旅游利用，必须严格遵守有关法律、法规的规定。
办理程度核对
-/
def check_fbac4d2b03b2_11 : Rule := ⟨"对自然资源和文物等人文资源进行旅游利用，", .quality, "严格", "遵守有关法律、法规的规定"⟩
theorem rule_fbac4d2b03b2_11 (e : Evidence) :
    review check_fbac4d2b03b2_11 e = .met ↔ fulfilled check_fbac4d2b03b2_11 e :=
  met_iff check_fbac4d2b03b2_11 e
example : tests check_fbac4d2b03b2_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十八条（节选）　实施小城镇建设、异地扶贫搬迁等，应当优先安排贫困残疾人。
行动优先性核对
-/
def check_074fdcd7c4ad_18 : Rule := ⟨"实施小城镇建设、异地扶贫搬迁等，", .priority, "优先", "安排贫困残疾人"⟩
theorem rule_074fdcd7c4ad_18 (e : Evidence) :
    review check_074fdcd7c4ad_18 e = .met ↔ fulfilled check_074fdcd7c4ad_18 e :=
  met_iff check_074fdcd7c4ad_18 e
example : tests check_074fdcd7c4ad_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第二十条（节选）　市及区（市）县、乡（镇）、街道和残疾人比较集中的企业事业单位，应当逐步建立和改造残疾人活动场所。
办理程度核对
-/
def check_074fdcd7c4ad_20 : Rule := ⟨"市及区（市）县、乡（镇）、街道和残疾人比较集中的企业事业单位，", .quality, "逐步", "建立和改造残疾人活动场所"⟩
theorem rule_074fdcd7c4ad_20 (e : Evidence) :
    review check_074fdcd7c4ad_20 e = .met ↔ fulfilled check_074fdcd7c4ad_20 e :=
  met_iff check_074fdcd7c4ad_20 e
example : tests check_074fdcd7c4ad_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第二十八条（节选）　城市保障性住房应当优先安排符合条件的残疾人家庭，
行动优先性核对
-/
def check_074fdcd7c4ad_28 : Rule := ⟨"城市保障性住房", .priority, "优先", "安排符合条件的残疾人家庭"⟩
theorem rule_074fdcd7c4ad_28 (e : Evidence) :
    review check_074fdcd7c4ad_28 e = .met ↔ fulfilled check_074fdcd7c4ad_28 e :=
  met_iff check_074fdcd7c4ad_28 e
example : tests check_074fdcd7c4ad_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十八条（节选）　海洋功能区划确定用于养殖的海域，应当优先安排当地农村集体经济组织的成员用于发展养殖生产。
行动优先性核对
-/
def check_b0d9c219fc9c_18 : Rule := ⟨"海洋功能区划确定用于养殖的海域，", .priority, "优先", "安排当地农村集体经济组织的成员用于发展养殖生产"⟩
theorem rule_b0d9c219fc9c_18 (e : Evidence) :
    review check_b0d9c219fc9c_18 e = .met ↔ fulfilled check_b0d9c219fc9c_18 e :=
  met_iff check_b0d9c219fc9c_18 e
example : tests check_b0d9c219fc9c_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第十一条（节选）　物业服务用房应当按照国家和省有关规定配置和管理。
行动与明示依据核对
-/
def check_588eaf6617b7_11 : Rule := ⟨"物业服务用房", .reference, "按照国家和省有关规定", "配置和管理"⟩
theorem rule_588eaf6617b7_11 (e : Evidence) :
    review check_588eaf6617b7_11 e = .met ↔ fulfilled check_588eaf6617b7_11 e :=
  met_iff check_588eaf6617b7_11 e
example : tests check_588eaf6617b7_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第九条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_4f9a76a581cd_9 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_4f9a76a581cd_9 (e : Evidence) :
    review check_4f9a76a581cd_9 e = .met ↔ fulfilled check_4f9a76a581cd_9 e :=
  met_iff check_4f9a76a581cd_9 e
example : tests check_4f9a76a581cd_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十六条（节选）　行政机关以及法律法规授权的具有管理公共事务职能的组织对列入严重失信主体名单的法人和非法人组织，在记录该单位严重失信信息时，应当依据法律、法规以及国家有关规定将该严重失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的相关失信行为记入其个人信用档案，
行动与明示依据核对
-/
def check_d15e3820234d_36 : Rule := ⟨"行政机关以及法律法规授权的具有管理公共事务职能的组织对列入严重失信主体名单的法人和非法人组织，在记录该单位严重失信信息时，", .reference, "依据法律、法规以及国家有关规定", "将该严重失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人的相关失信行为记入其个人信用档案"⟩
theorem rule_d15e3820234d_36 (e : Evidence) :
    review check_d15e3820234d_36 e = .met ↔ fulfilled check_d15e3820234d_36 e :=
  met_iff check_d15e3820234d_36 e
example : tests check_d15e3820234d_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十二条（节选）　市及区（市）县人民政府住房和城乡建设、市及县（市）自然资源等主管部门应当依法优化工程建设项目审批流程，
行动合法性核对
-/
def check_7ac28435bc4a_12 : Rule := ⟨"市及区（市）县人民政府住房和城乡建设、市及县（市）自然资源等主管部门", .lawful, "依法", "优化工程建设项目审批流程"⟩
theorem rule_7ac28435bc4a_12 (e : Evidence) :
    review check_7ac28435bc4a_12 e = .met ↔ fulfilled check_7ac28435bc4a_12 e :=
  met_iff check_7ac28435bc4a_12 e
example : tests check_7ac28435bc4a_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第二十五条（节选）　市及区（市）县人民政府应当按照各自职责统筹安排各类创新创业支持资金，
行动与明示依据核对
-/
def check_7ac28435bc4a_25 : Rule := ⟨"市及区（市）县人民政府", .reference, "按照各自职责", "统筹安排各类创新创业支持资金"⟩
theorem rule_7ac28435bc4a_25 (e : Evidence) :
    review check_7ac28435bc4a_25 e = .met ↔ fulfilled check_7ac28435bc4a_25 e :=
  met_iff check_7ac28435bc4a_25 e
example : tests check_7ac28435bc4a_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三十一条（节选）　市、区（市）县人民政府及其有关部门、新闻媒体应当积极宣传与经营主体服务相关的政策措施和成效，
办理程度核对
-/
def check_7ac28435bc4a_31 : Rule := ⟨"市、区（市）县人民政府及其有关部门、新闻媒体", .quality, "积极", "宣传与经营主体服务相关的政策措施和成效"⟩
theorem rule_7ac28435bc4a_31 (e : Evidence) :
    review check_7ac28435bc4a_31 e = .met ↔ fulfilled check_7ac28435bc4a_31 e :=
  met_iff check_7ac28435bc4a_31 e
example : tests check_7ac28435bc4a_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第二十条（节选）　地震应急避难场所应当按照国家有关规定维护和管理。
行动与明示依据核对
-/
def check_ed5be2a05b62_20 : Rule := ⟨"地震应急避难场所", .reference, "按照国家有关规定", "维护和管理"⟩
theorem rule_ed5be2a05b62_20 (e : Evidence) :
    review check_ed5be2a05b62_20 e = .met ↔ fulfilled check_ed5be2a05b62_20 e :=
  met_iff check_ed5be2a05b62_20 e
example : tests check_ed5be2a05b62_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十九条（节选）　经营游乐业务的单位和个人应当按有关规定对游艺娱乐设施进行管理和维护，
行动与明示依据核对
-/
def check_5dda7c4c56ac_19 : Rule := ⟨"经营游乐业务的单位和个人", .reference, "按有关规定", "对游艺娱乐设施进行管理和维护"⟩
theorem rule_5dda7c4c56ac_19 (e : Evidence) :
    review check_5dda7c4c56ac_19 e = .met ↔ fulfilled check_5dda7c4c56ac_19 e :=
  met_iff check_5dda7c4c56ac_19 e
example : tests check_5dda7c4c56ac_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十条（节选）　从事经营活动的单位和个人，应当按规定办理有关证、照，
行动与明示依据核对
-/
def check_5dda7c4c56ac_20 : Rule := ⟨"从事经营活动的单位和个人，", .reference, "按规定", "办理有关证、照"⟩
theorem rule_5dda7c4c56ac_20 (e : Evidence) :
    review check_5dda7c4c56ac_20 e = .met ↔ fulfilled check_5dda7c4c56ac_20 e :=
  met_iff check_5dda7c4c56ac_20 e
example : tests check_5dda7c4c56ac_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
