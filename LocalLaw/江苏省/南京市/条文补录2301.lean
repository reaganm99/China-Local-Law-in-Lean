import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十二条（节选）　保护规划草案应当依法公示，并征求有关部门、专家和公众的意见。
并列行为核对
-/
def check_9c6f3c48c5e0_22 : Rule := ⟨"保护规划草案", "依法公示", .none, "征求有关部门、专家和公众的意见"⟩
theorem rule_9c6f3c48c5e0_22 (e : Evidence) :
    review check_9c6f3c48c5e0_22 e = .met ↔ fulfilled check_9c6f3c48c5e0_22 e :=
  met_iff check_9c6f3c48c5e0_22 e
example : tests check_9c6f3c48c5e0_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明并提供有关资料。
并列行为核对
-/
def check_7790d977aa8b_29 : Rule := ⟨"列入会议议程的议案，提案人", "向会议提出关于议案的说明", .none, "提供有关资料"⟩
theorem rule_7790d977aa8b_29 (e : Evidence) :
    review check_7790d977aa8b_29 e = .met ↔ fulfilled check_7790d977aa8b_29 e :=
  met_iff check_7790d977aa8b_29 e
example : tests check_7790d977aa8b_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十五条（节选）　国有及国有控股企业股东会（股东大会）应当建立健全与企业功能和管理者选用方式相适应的薪酬等制度，并规范管理者履职待遇和业务支出。
并列行为核对
-/
def check_7eb19cb50f17_15 : Rule := ⟨"国有及国有控股企业股东会（股东大会）", "建立健全与企业功能和管理者选用方式相适应的薪酬等制度", .none, "规范管理者履职待遇和业务支出"⟩
theorem rule_7eb19cb50f17_15 (e : Evidence) :
    review check_7eb19cb50f17_15 e = .met ↔ fulfilled check_7eb19cb50f17_15 e :=
  met_iff check_7eb19cb50f17_15 e
example : tests check_7eb19cb50f17_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十八条（节选）　管理中心应当督促受委托银行和担保机构及时办理委托合同约定的业务，并定期检查、考核。
并列时效核对
-/
def check_3bb4f3e4859a_38 : Rule := ⟨"管理中心", "督促受委托银行和担保机构及时办理委托合同约定的业务", .timing "定期", "检查、考核"⟩
theorem rule_3bb4f3e4859a_38 (e : Evidence) :
    review check_3bb4f3e4859a_38 e = .met ↔ fulfilled check_3bb4f3e4859a_38 e :=
  met_iff check_3bb4f3e4859a_38 e
example : tests check_3bb4f3e4859a_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文节选
第七条（节选）　经营高危险性体育项目，还应当依法向区、江北新区体育行政部门申请取得许可，并依法投保体育意外伤害保险和场所责任保险。
并列依据核对
-/
def check_74cb355ed501_7 : Rule := ⟨"经营高危险性体育项目，还", "依法向区、江北新区体育行政部门申请取得许可", .legalBasis "依法", "投保体育意外伤害保险和场所责任保险"⟩
theorem rule_74cb355ed501_7 (e : Evidence) :
    review check_74cb355ed501_7 e = .met ↔ fulfilled check_74cb355ed501_7 e :=
  met_iff check_74cb355ed501_7 e
example : tests check_74cb355ed501_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十二条（节选）　发生供水设施爆管、漏水、损坏等紧急事故的，供水单位应当在抢修的同时，及时通知用户，尽快恢复正常供水，并按照本市管线管理的规定报告供节水行政主管部门和相关行政主管部门。
并列行为核对
-/
def check_489c86034bc0_42 : Rule := ⟨"发生供水设施爆管、漏水、损坏等紧急事故的，供水单位", "在抢修的同时，及时通知用户，尽快恢复正常供水", .none, "按照本市管线管理的规定报告供节水行政主管部门和相关行政主管部门"⟩
theorem rule_489c86034bc0_42 (e : Evidence) :
    review check_489c86034bc0_42 e = .met ↔ fulfilled check_489c86034bc0_42 e :=
  met_iff check_489c86034bc0_42 e
example : tests check_489c86034bc0_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十四条（节选）　公路路政管理人员执行公务时，应当向当事人出示执法身份证件，并按照国家规定统一着装，
并列行为核对
-/
def check_62b28c224f87_34 : Rule := ⟨"公路路政管理人员执行公务时，", "向当事人出示执法身份证件", .none, "按照国家规定统一着装"⟩
theorem rule_62b28c224f87_34 (e : Evidence) :
    review check_62b28c224f87_34 e = .met ↔ fulfilled check_62b28c224f87_34 e :=
  met_iff check_62b28c224f87_34 e
example : tests check_62b28c224f87_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十六条（节选）　受委托的第三方应当运用科学、系统、规范的评估方法，对委托事项进行专项研究和综合评估，并提交评估报告。
并列行为核对
-/
def check_6e31a4b6b7a9_66 : Rule := ⟨"受委托的第三方", "运用科学、系统、规范的评估方法，对委托事项进行专项研究和综合评估", .none, "提交评估报告"⟩
theorem rule_6e31a4b6b7a9_66 (e : Evidence) :
    review check_6e31a4b6b7a9_66 e = .met ↔ fulfilled check_6e31a4b6b7a9_66 e :=
  met_iff check_6e31a4b6b7a9_66 e
example : tests check_6e31a4b6b7a9_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十条（节选）　南朝陵墓石刻保护规划应当依法编制，依照法定程序批准后公布实施，并报请备案。
并列行为核对
-/
def check_d871679cdd1c_10 : Rule := ⟨"南朝陵墓石刻保护规划", "依法编制，依照法定程序批准后公布实施", .none, "报请备案"⟩
theorem rule_d871679cdd1c_10 (e : Evidence) :
    review check_d871679cdd1c_10 e = .met ↔ fulfilled check_d871679cdd1c_10 e :=
  met_iff check_d871679cdd1c_10 e
example : tests check_d871679cdd1c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十五条（节选）　产生、收集、贮存、利用、处置工业固体废物的单位长期停产、非正常关闭的，应当在停产、关闭前对工业固体废物贮存、处置的设施、场所采取污染防治措施，并对未处置的工业固体废物妥善处置，
并列行为核对
-/
def check_121b064c85d5_25 : Rule := ⟨"产生、收集、贮存、利用、处置工业固体废物的单位长期停产、非正常关闭的，", "在停产、关闭前对工业固体废物贮存、处置的设施、场所采取污染防治措施", .none, "对未处置的工业固体废物妥善处置"⟩
theorem rule_121b064c85d5_25 (e : Evidence) :
    review check_121b064c85d5_25 e = .met ↔ fulfilled check_121b064c85d5_25 e :=
  met_iff check_121b064c85d5_25 e
example : tests check_121b064c85d5_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十条（节选）　建设项目施工、地质勘查等需要临时使用土地的，应当向规划和自然资源行政主管部门提出临时建设用地规划许可申请，规划和自然资源行政主管部门一并办理临时用地审批手续，
并列行为核对
-/
def check_569a40208a01_40 : Rule := ⟨"建设项目施工、地质勘查等需要临时使用土地的，", "向规划和自然资源行政主管部门提出临时建设用地规划许可申请，规划和自然资源行政主管部门一", .none, "办理临时用地审批手续"⟩
theorem rule_569a40208a01_40 (e : Evidence) :
    review check_569a40208a01_40 e = .met ↔ fulfilled check_569a40208a01_40 e :=
  met_iff check_569a40208a01_40 e
example : tests check_569a40208a01_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十七条（节选）　开展考古调查、勘探、发掘工作，应当由具备相应资质的考古发掘单位按照国家、省、市有关规定及时进行，并接受文物行政主管部门的监督检查。
并列行为核对
-/
def check_e5fb432bb24b_17 : Rule := ⟨"开展考古调查、勘探、发掘工作，", "由具备相应资质的考古发掘单位按照国家、省、市有关规定及时进行", .none, "接受文物行政主管部门的监督检查"⟩
theorem rule_e5fb432bb24b_17 (e : Evidence) :
    review check_e5fb432bb24b_17 e = .met ↔ fulfilled check_e5fb432bb24b_17 e :=
  met_iff check_e5fb432bb24b_17 e
example : tests check_e5fb432bb24b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十六条（节选）　对发现的地下不可移动文物，区文物行政主管部门应当组织登记、公布，并按照国家有关规定申报文物保护单位。
并列行为核对
-/
def check_e5fb432bb24b_26 : Rule := ⟨"对发现的地下不可移动文物，区文物行政主管部门", "组织登记、公布", .none, "按照国家有关规定申报文物保护单位"⟩
theorem rule_e5fb432bb24b_26 (e : Evidence) :
    review check_e5fb432bb24b_26 e = .met ↔ fulfilled check_e5fb432bb24b_26 e :=
  met_iff check_e5fb432bb24b_26 e
example : tests check_e5fb432bb24b_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十八条（节选）　社区居民委员会、村民委员会受理申请后，应当在申请人居住地将申请人名单及家庭收入等情况公示五日，并对申请人的家庭收入、财产状况和实际生活水平进行调查核实，
并列行为核对
-/
def check_70a9780dd790_18 : Rule := ⟨"社区居民委员会、村民委员会受理申请后，", "在申请人居住地将申请人名单及家庭收入等情况公示五日", .none, "对申请人的家庭收入、财产状况和实际生活水平进行调查核实"⟩
theorem rule_70a9780dd790_18 (e : Evidence) :
    review check_70a9780dd790_18 e = .met ↔ fulfilled check_70a9780dd790_18 e :=
  met_iff check_70a9780dd790_18 e
example : tests check_70a9780dd790_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第七十八条（节选）　人民检察院提出的检察建议，城市管理相关部门应当认真研究、及时处理，并将处理结果抄送人民检察院。
并列行为核对
-/
def check_d8a6dd6de064_78 : Rule := ⟨"人民检察院提出的检察建议，城市管理相关部门", "认真研究、及时处理", .none, "将处理结果抄送人民检察院"⟩
theorem rule_d8a6dd6de064_78 (e : Evidence) :
    review check_d8a6dd6de064_78 e = .met ↔ fulfilled check_d8a6dd6de064_78 e :=
  met_iff check_d8a6dd6de064_78 e
example : tests check_d8a6dd6de064_78 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十条（节选）　用地单位应当按照绿化行政主管部门的意见，落实对树木的处置、保护措施，并接受绿化行政主管部门的监督。
并列行为核对
-/
def check_6b6011b9f5ed_30 : Rule := ⟨"用地单位", "按照绿化行政主管部门的意见，落实对树木的处置、保护措施", .none, "接受绿化行政主管部门的监督"⟩
theorem rule_6b6011b9f5ed_30 (e : Evidence) :
    review check_6b6011b9f5ed_30 e = .met ↔ fulfilled check_6b6011b9f5ed_30 e :=
  met_iff check_6b6011b9f5ed_30 e
example : tests check_6b6011b9f5ed_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第二十六条（节选）　城市建成区内的公路，应当依照城市道路的标准由交通部门和城建部门进行改造，并移交城市道路设施行政主管部门维护管理。
并列行为核对
-/
def check_bb4c8abab332_26 : Rule := ⟨"城市建成区内的公路，", "依照城市道路的标准由交通部门和城建部门进行改造", .none, "移交城市道路设施行政主管部门维护管理"⟩
theorem rule_bb4c8abab332_26 (e : Evidence) :
    review check_bb4c8abab332_26 e = .met ↔ fulfilled check_bb4c8abab332_26 e :=
  met_iff check_bb4c8abab332_26 e
example : tests check_bb4c8abab332_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十条（节选）　风景名胜区详细规划应当确定基础设施、旅游设施、文化设施、公共服务设施等建设项目的布局与规划，并明确建设用地和规划设计条件。
并列行为核对
-/
def check_76c6519fcf02_10 : Rule := ⟨"风景名胜区详细规划", "确定基础设施、旅游设施、文化设施、公共服务设施等建设项目的布局与规划", .none, "明确建设用地和规划设计条件"⟩
theorem rule_76c6519fcf02_10 (e : Evidence) :
    review check_76c6519fcf02_10 e = .met ↔ fulfilled check_76c6519fcf02_10 e :=
  met_iff check_76c6519fcf02_10 e
example : tests check_76c6519fcf02_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二十四条（节选）　房屋使用安全责任人应当委托具有相应资质等级的设计单位出具解危技术措施方案，委托施工单位按照方案施工，并按照设计单位确定的后续使用年限使用；
并列行为核对
-/
def check_6d2f56e34b06_24 : Rule := ⟨"房屋使用安全责任人", "委托具有相应资质等级的设计单位出具解危技术措施方案，委托施工单位按照方案施工", .none, "按照设计单位确定的后续使用年限使用"⟩
theorem rule_6d2f56e34b06_24 (e : Evidence) :
    review check_6d2f56e34b06_24 e = .met ↔ fulfilled check_6d2f56e34b06_24 e :=
  met_iff check_6d2f56e34b06_24 e
example : tests check_6d2f56e34b06_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十一条（节选）　技术交易的让与方应当是所提供技术的合法拥有者，并保证其所提供技术的真实性；
并列行为核对
-/
def check_6746d94ace10_11 : Rule := ⟨"技术交易的让与方", "是所提供技术的合法拥有者", .none, "保证其所提供技术的真实性"⟩
theorem rule_6746d94ace10_11 (e : Evidence) :
    review check_6746d94ace10_11 e = .met ↔ fulfilled check_6746d94ace10_11 e :=
  met_iff check_6746d94ace10_11 e
example : tests check_6746d94ace10_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第六条（节选）　受理部门收到推荐荣誉市民的申报后，应当进行审查，征询有关单位的意见并提出初审意见，
并列行为核对
-/
def check_09e123a1c40b_6 : Rule := ⟨"受理部门收到推荐荣誉市民的申报后，", "进行审查，征询有关单位的意见", .none, "提出初审意见"⟩
theorem rule_09e123a1c40b_6 (e : Evidence) :
    review check_09e123a1c40b_6 e = .met ↔ fulfilled check_09e123a1c40b_6 e :=
  met_iff check_09e123a1c40b_6 e
example : tests check_09e123a1c40b_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十八条（节选）　新建、改建住宅的阳台（平台）应当单独设置污水管道，并纳入统一的污水收集系统。
并列行为核对
-/
def check_6c0d80ebec7c_18 : Rule := ⟨"新建、改建住宅的阳台（平台）", "单独设置污水管道", .none, "纳入统一的污水收集系统"⟩
theorem rule_6c0d80ebec7c_18 (e : Evidence) :
    review check_6c0d80ebec7c_18 e = .met ↔ fulfilled check_6c0d80ebec7c_18 e :=
  met_iff check_6c0d80ebec7c_18 e
example : tests check_6c0d80ebec7c_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十九条（节选）　行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当依法将不文明行为处罚信息纳入市公共信用信息归集和服务平台，并依法实施联合惩戒。
并列依据核对
-/
def check_df0d94c62513_29 : Rule := ⟨"行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等", "依法将不文明行为处罚信息纳入市公共信用信息归集和服务平台", .legalBasis "依法", "实施联合惩戒"⟩
theorem rule_df0d94c62513_29 (e : Evidence) :
    review check_df0d94c62513_29 e = .met ↔ fulfilled check_df0d94c62513_29 e :=
  met_iff check_df0d94c62513_29 e
example : tests check_df0d94c62513_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十九条（节选）　从事南京风光一日游业务的旅行社，应当在旅游车明显位置悬挂南京风光游标志牌、旅游价目表和游客须知，并按照核定的旅游线路、时间和价格安排游览。
并列行为核对
-/
def check_8467310cf4b0_19 : Rule := ⟨"从事南京风光一日游业务的旅行社，", "在旅游车明显位置悬挂南京风光游标志牌、旅游价目表和游客须知", .none, "按照核定的旅游线路、时间和价格安排游览"⟩
theorem rule_8467310cf4b0_19 (e : Evidence) :
    review check_8467310cf4b0_19 e = .met ↔ fulfilled check_8467310cf4b0_19 e :=
  met_iff check_8467310cf4b0_19 e
example : tests check_8467310cf4b0_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十二条（节选）　人民法院应当根据案件审理查明的事实，及时向未尽到未成年人教育、管理、救助、帮助职责的有关单位提出司法建议，并将建议报送未成年人保护委员会办公室。
并列行为核对
-/
def check_5e2eff7eb2ce_42 : Rule := ⟨"人民法院", "根据案件审理查明的事实，及时向未尽到未成年人教育、管理、救助、帮助职责的有关单位提出司法建议", .none, "将建议报送未成年人保护委员会办公室"⟩
theorem rule_5e2eff7eb2ce_42 (e : Evidence) :
    review check_5e2eff7eb2ce_42 e = .met ↔ fulfilled check_5e2eff7eb2ce_42 e :=
  met_iff check_5e2eff7eb2ce_42 e
example : tests check_5e2eff7eb2ce_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第十二条（节选）　城市规划区域内的工程项目的建设单位，应当向城市建设档案机构进行档案登记，并按照城市建设档案归档的要求及时向城市建设档案机构移交准确、完整的工程建设档案。
并列行为核对
-/
def check_9e9aaedc9ae2_12 : Rule := ⟨"城市规划区域内的工程项目的建设单位，", "向城市建设档案机构进行档案登记", .none, "按照城市建设档案归档的要求及时向城市建设档案机构移交准确、完整的工程建设档案"⟩
theorem rule_9e9aaedc9ae2_12 (e : Evidence) :
    review check_9e9aaedc9ae2_12 e = .met ↔ fulfilled check_9e9aaedc9ae2_12 e :=
  met_iff check_9e9aaedc9ae2_12 e
example : tests check_9e9aaedc9ae2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十条（节选）　民用航空器、客运列车、客运船舶、公共汽车、城市轨道交通车辆等公共交通建设和运营单位应当按照有关规定配置、完善无障碍设施，并规范无障碍标识设置。
并列行为核对
-/
def check_b6dd69a2af10_50 : Rule := ⟨"民用航空器、客运列车、客运船舶、公共汽车、城市轨道交通车辆等公共交通建设和运营单位", "按照有关规定配置、完善无障碍设施", .none, "规范无障碍标识设置"⟩
theorem rule_b6dd69a2af10_50 (e : Evidence) :
    review check_b6dd69a2af10_50 e = .met ↔ fulfilled check_b6dd69a2af10_50 e :=
  met_iff check_b6dd69a2af10_50 e
example : tests check_b6dd69a2af10_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十五条（节选）　病险水库除险加固前，市、区人民政府和江北新区管理机构、水库主管单位和水库管理单位应当控制运用并采取有效措施，
并列行为核对
-/
def check_92795730f937_15 : Rule := ⟨"病险水库除险加固前，市、区人民政府和江北新区管理机构、水库主管单位和水库管理单位", "控制运用", .none, "采取有效措施"⟩
theorem rule_92795730f937_15 (e : Evidence) :
    review check_92795730f937_15 e = .met ↔ fulfilled check_92795730f937_15 e :=
  met_iff check_92795730f937_15 e
example : tests check_92795730f937_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第十条（节选）　燃气工程项目应当依法进行安全评价，并配备相应的安全设施。
并列行为核对
-/
def check_13a148e8e314_10 : Rule := ⟨"燃气工程项目", "依法进行安全评价", .none, "配备相应的安全设施"⟩
theorem rule_13a148e8e314_10 (e : Evidence) :
    review check_13a148e8e314_10 e = .met ↔ fulfilled check_13a148e8e314_10 e :=
  met_iff check_13a148e8e314_10 e
example : tests check_13a148e8e314_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十二条（节选）　因公共利益确需新建高层建筑的，市规划行政主管部门应当进行景观视线影响分析，事先公示征求意见，并报经市人民政府批准。
并列行为核对
-/
def check_9cf3b30dee67_12 : Rule := ⟨"因公共利益确需新建高层建筑的，市规划行政主管部门", "进行景观视线影响分析，事先公示征求意见", .none, "报经市人民政府批准"⟩
theorem rule_9cf3b30dee67_12 (e : Evidence) :
    review check_9cf3b30dee67_12 e = .met ↔ fulfilled check_9cf3b30dee67_12 e :=
  met_iff check_9cf3b30dee67_12 e
example : tests check_9cf3b30dee67_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十五条（节选）　新建住宅项目，建设单位应当在销售场所公示该项目配套生活垃圾收集、储存设施的位置、功能等内容，并在房屋买卖合同中明示。
并列行为核对
-/
def check_ed9d801dc2e4_15 : Rule := ⟨"新建住宅项目，建设单位", "在销售场所公示该项目配套生活垃圾收集、储存设施的位置、功能等内容", .none, "在房屋买卖合同中明示"⟩
theorem rule_ed9d801dc2e4_15 (e : Evidence) :
    review check_ed9d801dc2e4_15 e = .met ↔ fulfilled check_ed9d801dc2e4_15 e :=
  met_iff check_ed9d801dc2e4_15 e
example : tests check_ed9d801dc2e4_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第十八条（节选）　编制、修订红色文化资源保护利用专项规划，应当经过专家委员会论证并征求社会公众的意见。
并列行为核对
-/
def check_95c5d8b0a110_18 : Rule := ⟨"编制、修订红色文化资源保护利用专项规划，", "经过专家委员会论证", .none, "征求社会公众的意见"⟩
theorem rule_95c5d8b0a110_18 (e : Evidence) :
    review check_95c5d8b0a110_18 e = .met ↔ fulfilled check_95c5d8b0a110_18 e :=
  met_iff check_95c5d8b0a110_18 e
example : tests check_95c5d8b0a110_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十八条（节选）　驾驶车辆在道路上行驶，应当服从交通警察的指挥，并配合检查、调查，
并列行为核对
-/
def check_e3b6f3942ad4_38 : Rule := ⟨"驾驶车辆在道路上行驶，", "服从交通警察的指挥", .none, "配合检查、调查"⟩
theorem rule_e3b6f3942ad4_38 (e : Evidence) :
    review check_e3b6f3942ad4_38 e = .met ↔ fulfilled check_e3b6f3942ad4_38 e :=
  met_iff check_e3b6f3942ad4_38 e
example : tests check_e3b6f3942ad4_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十六条（节选）　防洪护岸、河道治理、供水、航道整治、国家重要基础设施等涉及公共安全、公众利益的建设项目，确需在长江岸线保护区、保留区范围内实施的，建设单位应当严格按照法律法规要求履行相关手续并采取有效保护措施，
并列行为核对
-/
def check_44474dc3f795_16 : Rule := ⟨"防洪护岸、河道治理、供水、航道整治、国家重要基础设施等涉及公共安全、公众利益的建设项目，确需在长江岸线保护区、保留区范围内实施的，建设单位", "严格按照法律法规要求履行相关手续", .none, "采取有效保护措施"⟩
theorem rule_44474dc3f795_16 (e : Evidence) :
    review check_44474dc3f795_16 e = .met ↔ fulfilled check_44474dc3f795_16 e :=
  met_iff check_44474dc3f795_16 e
example : tests check_44474dc3f795_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十五条（节选）　长江桥梁隧道建设工程交工验收前，建设单位应当委托具备相应资质的单位根据长江桥梁隧道的设计文件和施工组织情况等，完成长江桥梁隧道养护手册的编写，并报市交通运输行政主管部门备案。
并列行为核对
-/
def check_0bd80b8b2bd0_15 : Rule := ⟨"长江桥梁隧道建设工程交工验收前，建设单位", "委托具备相应资质的单位根据长江桥梁隧道的设计文件和施工组织情况等，完成长江桥梁隧道养护手册的编写", .none, "报市交通运输行政主管部门备案"⟩
theorem rule_0bd80b8b2bd0_15 (e : Evidence) :
    review check_0bd80b8b2bd0_15 e = .met ↔ fulfilled check_0bd80b8b2bd0_15 e :=
  met_iff check_0bd80b8b2bd0_15 e
example : tests check_0bd80b8b2bd0_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十六条（节选）　在特殊情况下，根据社会公共利益的需要，必须进行征收的，依照法律程序实行征收，并给予相应补偿。
并列行为核对
-/
def check_d2c817345546_26 : Rule := ⟨"在特殊情况下，根据社会公共利益的需要，", "进行征收的，依照法律程序实行征收", .none, "给予相应补偿"⟩
theorem rule_d2c817345546_26 (e : Evidence) :
    review check_d2c817345546_26 e = .met ↔ fulfilled check_d2c817345546_26 e :=
  met_iff check_d2c817345546_26 e
example : tests check_d2c817345546_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
