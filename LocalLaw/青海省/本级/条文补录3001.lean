import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十一条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_9b97a36c3f65_21 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_9b97a36c3f65_21 (e : Evidence) :
    review check_9b97a36c3f65_21 e = .unmet ↔ deficient check_9b97a36c3f65_21 e :=
  gap_iff check_9b97a36c3f65_21 e
example : tests check_9b97a36c3f65_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第七条（节选）　省人民代表大会会议召开前，省人大财经委和省人民政府财政部门应当编写《政府预算解读》及预算知识方面的参考资料，
文书及材料核对
-/
def check_534bc7be58d3_7 : Rule := ⟨"省人民代表大会会议召开前，省人大财经委和省人民政府财政部门", .submit, none, "编写", "《政府预算解读》及预算知识方面的参考资料", []⟩
theorem rule_534bc7be58d3_7 (e : Evidence) :
    review check_534bc7be58d3_7 e = .unmet ↔ deficient check_534bc7be58d3_7 e :=
  gap_iff check_534bc7be58d3_7 e
example : tests check_534bc7be58d3_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十条（节选）　常务委员会会议批准地方性法规和自治条例、单行条例，应当作出批准决议。
文书及材料核对
-/
def check_e847b4816944_60 : Rule := ⟨"常务委员会会议批准地方性法规和自治条例、单行条例，", .submit, none, "作出", "批准决议", []⟩
theorem rule_e847b4816944_60 (e : Evidence) :
    review check_e847b4816944_60 e = .unmet ↔ deficient check_e847b4816944_60 e :=
  gap_iff check_e847b4816944_60 e
example : tests check_e847b4816944_60 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十二条（节选）　向常务委员会提出议案，应当同时提出议案文本和说明。
文书及材料核对
-/
def check_e2000a668a9f_22 : Rule := ⟨"向常务委员会提出议案，", .submit, some "同时", "提出", "议案文本和说明", []⟩
theorem rule_e2000a668a9f_22 (e : Evidence) :
    review check_e2000a668a9f_22 e = .unmet ↔ deficient check_e2000a668a9f_22 e :=
  gap_iff check_e2000a668a9f_22 e
example : tests check_e2000a668a9f_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十二条（节选）　质询案必须写明质询的对象、问题和内容。
明示记载内容核对
-/
def check_e2000a668a9f_42 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、问题和内容", []⟩
theorem rule_e2000a668a9f_42 (e : Evidence) :
    review check_e2000a668a9f_42 e = .unmet ↔ deficient check_e2000a668a9f_42 e :=
  gap_iff check_e2000a668a9f_42 e
example : tests check_e2000a668a9f_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十五条（节选）　向省人民代表大会提出的议案，应当写明案由、案据和方案，
明示记载内容核对
-/
def check_b84ce2eb02a2_25 : Rule := ⟨"向省人民代表大会提出的议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_b84ce2eb02a2_25 (e : Evidence) :
    review check_b84ce2eb02a2_25 e = .unmet ↔ deficient check_b84ce2eb02a2_25 e :=
  gap_iff check_b84ce2eb02a2_25 e
example : tests check_b84ce2eb02a2_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十七条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_b84ce2eb02a2_47 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_b84ce2eb02a2_47 (e : Evidence) :
    review check_b84ce2eb02a2_47 e = .unmet ↔ deficient check_b84ce2eb02a2_47 e :=
  gap_iff check_b84ce2eb02a2_47 e
example : tests check_b84ce2eb02a2_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十二条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_b84ce2eb02a2_52 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_b84ce2eb02a2_52 (e : Evidence) :
    review check_b84ce2eb02a2_52 e = .unmet ↔ deficient check_b84ce2eb02a2_52 e :=
  gap_iff check_b84ce2eb02a2_52 e
example : tests check_b84ce2eb02a2_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十五条（节选）　房地产转让，应当签订书面转让合同，
签署事项核对
-/
def check_fbe7b8f32a14_15 : Rule := ⟨"房地产转让，", .sign, none, "签订", "书面转让合同", []⟩
theorem rule_fbe7b8f32a14_15 (e : Evidence) :
    review check_fbe7b8f32a14_15 e = .unmet ↔ deficient check_fbe7b8f32a14_15 e :=
  gap_iff check_fbe7b8f32a14_15 e
example : tests check_fbe7b8f32a14_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十八条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_3f133be2ef77_58 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_3f133be2ef77_58 (e : Evidence) :
    review check_3f133be2ef77_58 e = .unmet ↔ deficient check_3f133be2ef77_58 e :=
  gap_iff check_3f133be2ef77_58 e
example : tests check_3f133be2ef77_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十九条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_3f133be2ef77_59 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_3f133be2ef77_59 (e : Evidence) :
    review check_3f133be2ef77_59 e = .unmet ↔ deficient check_3f133be2ef77_59 e :=
  gap_iff check_3f133be2ef77_59 e
example : tests check_3f133be2ef77_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十九条（节选）　质询案应当写明质询对象、质询的问题和内容，
明示记载内容核对
-/
def check_29cdf146ee94_39 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_29cdf146ee94_39 (e : Evidence) :
    review check_29cdf146ee94_39 e = .unmet ↔ deficient check_29cdf146ee94_39 e :=
  gap_iff check_29cdf146ee94_39 e
example : tests check_29cdf146ee94_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十三条（节选）　在受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的，应当说明理由，
说明与告知内容核对
-/
def check_29cdf146ee94_43 : Rule := ⟨"在受质询机关答复前，提出质询案的常务委员会组成人员书面要求撤回质询案的，", .explain, none, "说明", "理由", []⟩
theorem rule_29cdf146ee94_43 (e : Evidence) :
    review check_29cdf146ee94_43 e = .unmet ↔ deficient check_29cdf146ee94_43 e :=
  gap_iff check_29cdf146ee94_43 e
example : tests check_29cdf146ee94_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第十五条（节选）　经婚前医学检查，发现患有医学上认为不宜生育的严重遗传性疾病的，医疗保健机构应当提出不宜生育的医学意见。
文书及材料核对
-/
def check_6fb228e6e27c_15 : Rule := ⟨"经婚前医学检查，发现患有医学上认为不宜生育的严重遗传性疾病的，医疗保健机构", .submit, none, "提出", "不宜生育的医学意见", []⟩
theorem rule_6fb228e6e27c_15 (e : Evidence) :
    review check_6fb228e6e27c_15 e = .unmet ↔ deficient check_6fb228e6e27c_15 e :=
  gap_iff check_6fb228e6e27c_15 e
example : tests check_6fb228e6e27c_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十三条（节选）　新建、改建、扩建取水工程申请取水许可的，应当同时提交建设项目取用水资源论证报告书，
文书及材料核对
-/
def check_df3cae04d503_33 : Rule := ⟨"新建、改建、扩建取水工程申请取水许可的，", .submit, some "同时", "提交", "建设项目取用水资源论证报告书", []⟩
theorem rule_df3cae04d503_33 (e : Evidence) :
    review check_df3cae04d503_33 e = .unmet ↔ deficient check_df3cae04d503_33 e :=
  gap_iff check_df3cae04d503_33 e
example : tests check_df3cae04d503_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第十条（节选）　节能中长期专项规划和年度节能计划，应当包括工业、建筑、交通运输、公共机构等重点用能领域和重点用能单位的用能状况、节能目标、重点环节、实施主体等内容，
明确事项核对
-/
def check_c7cf16e358ea_10 : Rule := ⟨"节能中长期专项规划和年度节能计划，", .specify, none, "包括", "工业、建筑、交通运输、公共机构等重点用能领域和重点用能单位的用能状况、节能目标、重点环节、实施主体等内容", []⟩
theorem rule_c7cf16e358ea_10 (e : Evidence) :
    review check_c7cf16e358ea_10 e = .unmet ↔ deficient check_c7cf16e358ea_10 e :=
  gap_iff check_c7cf16e358ea_10 e
example : tests check_c7cf16e358ea_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十九条（节选）　一河一策、一湖一策方案应当包括河湖管理和保护总体目标、阶段性任务、具体措施等内容。
明确事项核对
-/
def check_64ca5f05315d_19 : Rule := ⟨"一河一策、一湖一策方案", .specify, none, "包括", "河湖管理和保护总体目标、阶段性任务、具体措施等内容", []⟩
theorem rule_64ca5f05315d_19 (e : Evidence) :
    review check_64ca5f05315d_19 e = .unmet ↔ deficient check_64ca5f05315d_19 e :=
  gap_iff check_64ca5f05315d_19 e
example : tests check_64ca5f05315d_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十七条（节选）　户外广告应当标明户外广告登记证号和发布者的名称。
明示记载内容核对
-/
def check_0466b24a3275_17 : Rule := ⟨"户外广告", .record, none, "标明", "户外广告登记证号和发布者的名称", []⟩
theorem rule_0466b24a3275_17 (e : Evidence) :
    review check_0466b24a3275_17 e = .unmet ↔ deficient check_0466b24a3275_17 e :=
  gap_iff check_0466b24a3275_17 e
example : tests check_0466b24a3275_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第二十八条（节选）　机场管理机构与航空运输企业以及其他驻场单位应当签订书面协议，
签署事项核对
-/
def check_a87929740bc3_28 : Rule := ⟨"机场管理机构与航空运输企业以及其他驻场单位", .sign, none, "签订", "书面协议", []⟩
theorem rule_a87929740bc3_28 (e : Evidence) :
    review check_a87929740bc3_28 e = .unmet ↔ deficient check_a87929740bc3_28 e :=
  gap_iff check_a87929740bc3_28 e
example : tests check_a87929740bc3_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第十四条（节选）　气象灾害应急预案应当包括应急预案启动标准和程序、应急组织指挥体系及其职责、预防与预警机制、应急处置措施和保障措施等内容。
明确事项核对
-/
def check_6da46b3c6fbf_14 : Rule := ⟨"气象灾害应急预案", .specify, none, "包括", "应急预案启动标准和程序、应急组织指挥体系及其职责、预防与预警机制、应急处置措施和保障措施等内容", []⟩
theorem rule_6da46b3c6fbf_14 (e : Evidence) :
    review check_6da46b3c6fbf_14 e = .unmet ↔ deficient check_6da46b3c6fbf_14 e :=
  gap_iff check_6da46b3c6fbf_14 e
example : tests check_6da46b3c6fbf_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四十三条（节选）　建设单位与物业买受人签订的商品房买卖合同，应当包含前期物业服务合同约定的内容。
明确事项核对
-/
def check_e5747f0801cf_43 : Rule := ⟨"建设单位与物业买受人签订的商品房买卖合同，", .specify, none, "包含", "前期物业服务合同约定的内容", []⟩
theorem rule_e5747f0801cf_43 (e : Evidence) :
    review check_e5747f0801cf_43 e = .unmet ↔ deficient check_e5747f0801cf_43 e :=
  gap_iff check_e5747f0801cf_43 e
example : tests check_e5747f0801cf_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第八条（节选）　行政许可事项清单应当包括编码、事项名称、实施机关、设定依据和许可条件、程序、期限等主要内容。
明确事项核对
-/
def check_3b67ee5ada2f_8 : Rule := ⟨"行政许可事项清单", .specify, none, "包括", "编码、事项名称、实施机关、设定依据和许可条件、程序、期限等主要内容", []⟩
theorem rule_3b67ee5ada2f_8 (e : Evidence) :
    review check_3b67ee5ada2f_8 e = .unmet ↔ deficient check_3b67ee5ada2f_8 e :=
  gap_iff check_3b67ee5ada2f_8 e
example : tests check_3b67ee5ada2f_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十一条（节选）　属于增加举借政府债务的，预算调整方案报告内容应当包括政府举借债务的必要性和合法性，
明确事项核对
-/
def check_0da8de37db15_31 : Rule := ⟨"属于增加举借政府债务的，预算调整方案报告内容", .specify, none, "包括", "政府举借债务的必要性和合法性", []⟩
theorem rule_0da8de37db15_31 (e : Evidence) :
    review check_0da8de37db15_31 e = .unmet ↔ deficient check_0da8de37db15_31 e :=
  gap_iff check_0da8de37db15_31 e
example : tests check_0da8de37db15_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
