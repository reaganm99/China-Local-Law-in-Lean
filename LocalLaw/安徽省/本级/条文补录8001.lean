import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十一条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_7582db11e014_11 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_7582db11e014_11 (e : Evidence) :
    review check_7582db11e014_11 e = branch check_7582db11e014_11 ↔ matched check_7582db11e014_11 e :=
  branch_iff check_7582db11e014_11 e
example : tests check_7582db11e014_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十八条（节选）　以划拨方式取得的土地使用权抵押的房地产进行处分时，应当从处分所得的价款中缴纳相当于应当缴纳的土地使用权出让金款额后，抵押权人方可优先受偿，法律、法规另有规定的依照其规定。
另有规定援引核对
-/
def check_3134aba95732_28 : Rule :=
  ⟨"以划拨方式取得的土地使用权抵押的房地产进行处分时，应当从处分所得的价款中缴纳相当于应当缴纳的土地使用权出让金款额后，抵押权人方可优先受偿，", "法律、法规另有规定", "的依照其规定", .law, [.regulation], true⟩
theorem rule_3134aba95732_28 (e : Evidence) :
    review check_3134aba95732_28 e = branch check_3134aba95732_28 ↔ matched check_3134aba95732_28 e :=
  branch_iff check_3134aba95732_28 e
example : tests check_3134aba95732_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第五十三条（节选）　违反本办法规定的行为，法律、法规已有处理规定的，依照其规定执行。
另有规定援引核对
-/
def check_e178674ad6ff_53 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有处理规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_e178674ad6ff_53 (e : Evidence) :
    review check_e178674ad6ff_53 e = branch check_e178674ad6ff_53 ↔ matched check_e178674ad6ff_53 e :=
  branch_iff check_e178674ad6ff_53 e
example : tests check_e178674ad6ff_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第十二条（节选）　除国家另有规定外，新招聘的专业技术人员应当具有大专以上的有关专业学历。
另有规定例外核对
-/
def check_071f394fdd6b_12 : Rule :=
  ⟨"除", "国家另有规定", "外，新招聘的专业技术人员应当具有大专以上的有关专业学历", .state, [], false⟩
theorem rule_071f394fdd6b_12 (e : Evidence) :
    review check_071f394fdd6b_12 e = branch check_071f394fdd6b_12 ↔ matched check_071f394fdd6b_12 e :=
  branch_iff check_071f394fdd6b_12 e
example : tests check_071f394fdd6b_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第二十一条（节选）　除国家另有规定外，各级国家农业技术推广机构应当认真履行公益性职责，向农业劳动者和农业生产经营组织推广农业技术，实行无偿服务。
另有规定例外核对
-/
def check_071f394fdd6b_21 : Rule :=
  ⟨"除", "国家另有规定", "外，各级国家农业技术推广机构应当认真履行公益性职责，向农业劳动者和农业生产经营组织推广农业技术，实行无偿服务", .state, [], false⟩
theorem rule_071f394fdd6b_21 (e : Evidence) :
    review check_071f394fdd6b_21 e = branch check_071f394fdd6b_21 ↔ matched check_071f394fdd6b_21 e :=
  branch_iff check_071f394fdd6b_21 e
example : tests check_071f394fdd6b_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第六条（节选）　集体所有和国家所有依法由农民集体使用的林地实行承包经营的，承包方享有林地承包经营权和承包林地上的林木所有权，合同另有约定的从其约定。
另有约定援引核对
-/
def check_772ad1cc7705_6 : Rule :=
  ⟨"集体所有和国家所有依法由农民集体使用的林地实行承包经营的，承包方享有林地承包经营权和承包林地上的林木所有权，", "合同另有约定", "的从其约定", .agreement, [], true⟩
theorem rule_772ad1cc7705_6 (e : Evidence) :
    review check_772ad1cc7705_6 e = branch check_772ad1cc7705_6 ↔ matched check_772ad1cc7705_6 e :=
  branch_iff check_772ad1cc7705_6 e
example : tests check_772ad1cc7705_6 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十五条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_3156a40e9e32_55 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_3156a40e9e32_55 (e : Evidence) :
    review check_3156a40e9e32_55 e = branch check_3156a40e9e32_55 ↔ matched check_3156a40e9e32_55 e :=
  branch_iff check_3156a40e9e32_55 e
example : tests check_3156a40e9e32_55 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十六条（节选）　违反本办法规定，有关法律、法规已有行政处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_8d566647e2ed_36 : Rule :=
  ⟨"违反本办法规定，", "有关法律、法规已有行政处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_8d566647e2ed_36 (e : Evidence) :
    review check_8d566647e2ed_36 e = branch check_8d566647e2ed_36 ↔ matched check_8d566647e2ed_36 e :=
  branch_iff check_8d566647e2ed_36 e
example : tests check_8d566647e2ed_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十二条（节选）　供用电双方按照法律、法规等相关规定，各自承担其产权范围内电力设施的运行维护管理责任，双方另有约定的，按照其约定。
另有约定援引核对
-/
def check_b06286f3bb1d_52 : Rule :=
  ⟨"供用电双方按照法律、法规等相关规定，各自承担其产权范围内电力设施的运行维护管理责任，", "双方另有约定", "的，按照其约定", .agreement, [], true⟩
theorem rule_b06286f3bb1d_52 (e : Evidence) :
    review check_b06286f3bb1d_52 e = branch check_b06286f3bb1d_52 ↔ matched check_b06286f3bb1d_52 e :=
  branch_iff check_b06286f3bb1d_52 e
example : tests check_b06286f3bb1d_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十九条（节选）　禁止食用国家和省重点保护的水生野生动物，但国家和省另有规定的除外。
另有规定例外核对
-/
def check_ef072dd92fd9_29 : Rule :=
  ⟨"禁止食用国家和省重点保护的水生野生动物，但", "国家和省另有规定", "的除外", .stateProvince, [], false⟩
theorem rule_ef072dd92fd9_29 (e : Evidence) :
    review check_ef072dd92fd9_29 e = branch check_ef072dd92fd9_29 ↔ matched check_ef072dd92fd9_29 e :=
  branch_iff check_ef072dd92fd9_29 e
example : tests check_ef072dd92fd9_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第五十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e15fc4cfeab0_52 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e15fc4cfeab0_52 (e : Evidence) :
    review check_e15fc4cfeab0_52 e = branch check_e15fc4cfeab0_52 ↔ matched check_e15fc4cfeab0_52 e :=
  branch_iff check_e15fc4cfeab0_52 e
example : tests check_e15fc4cfeab0_52 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第二条（节选）　法律、行政法规对开发区的管理、规划建设等活动另有规定的，适用其规定。
另有规定援引核对
-/
def check_f9a55d8ca21e_2 : Rule :=
  ⟨"", "法律、行政法规对开发区的管理、规划建设等活动另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_f9a55d8ca21e_2 (e : Evidence) :
    review check_f9a55d8ca21e_2 e = branch check_f9a55d8ca21e_2 ↔ matched check_f9a55d8ca21e_2 e :=
  branch_iff check_f9a55d8ca21e_2 e
example : tests check_f9a55d8ca21e_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第九条（节选）　社会保障卡可以作为办理公共服务、政务服务以及住宿登记等事项的有效身份凭证，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8762c8b02065_9 : Rule :=
  ⟨"社会保障卡可以作为办理公共服务、政务服务以及住宿登记等事项的有效身份凭证，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8762c8b02065_9 (e : Evidence) :
    review check_8762c8b02065_9 e = branch check_8762c8b02065_9 ↔ matched check_8762c8b02065_9 e :=
  branch_iff check_8762c8b02065_9 e
example : tests check_8762c8b02065_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规另有处理规定的，从其规定。
另有规定援引核对
-/
def check_96c7bb66ac1e_31 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规另有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_96c7bb66ac1e_31 (e : Evidence) :
    review check_96c7bb66ac1e_31 e = branch check_96c7bb66ac1e_31 ↔ matched check_96c7bb66ac1e_31 e :=
  branch_iff check_96c7bb66ac1e_31 e
example : tests check_96c7bb66ac1e_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第二十五条（节选）　其中省管水工程管理范围内采砂活动的审批，由省人民政府水行政主管部门设置的水工程管理单位负责，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_8c4a1da34f05_25 : Rule :=
  ⟨"其中省管水工程管理范围内采砂活动的审批，由省人民政府水行政主管部门设置的水工程管理单位负责，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_8c4a1da34f05_25 (e : Evidence) :
    review check_8c4a1da34f05_25 e = branch check_8c4a1da34f05_25 ↔ matched check_8c4a1da34f05_25 e :=
  branch_iff check_8c4a1da34f05_25 e
example : tests check_8c4a1da34f05_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十九条（节选）　火灾事故的调查处理，国家另有规定的，按照其规定执行。
另有规定援引核对
-/
def check_797aea3f5e44_59 : Rule :=
  ⟨"火灾事故的调查处理，", "国家另有规定", "的，按照其规定执行", .state, [], true⟩
theorem rule_797aea3f5e44_59 (e : Evidence) :
    review check_797aea3f5e44_59 e = branch check_797aea3f5e44_59 ↔ matched check_797aea3f5e44_59 e :=
  branch_iff check_797aea3f5e44_59 e
example : tests check_797aea3f5e44_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十四条（节选）　但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_49216ee8e179_24 : Rule :=
  ⟨"但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_49216ee8e179_24 (e : Evidence) :
    review check_49216ee8e179_24 e = branch check_49216ee8e179_24 ↔ matched check_49216ee8e179_24 e :=
  branch_iff check_49216ee8e179_24 e
example : tests check_49216ee8e179_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十一条（节选）　除法律、行政法规另有规定外，从事行政执法工作的人员应当参加统一的行政执法资格考试；
另有规定例外核对
-/
def check_8caffbd33df9_11 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，从事行政执法工作的人员应当参加统一的行政执法资格考试", .law, [.administrative], false⟩
theorem rule_8caffbd33df9_11 (e : Evidence) :
    review check_8caffbd33df9_11 e = branch check_8caffbd33df9_11 ↔ matched check_8caffbd33df9_11 e :=
  branch_iff check_8caffbd33df9_11 e
example : tests check_8caffbd33df9_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十一条（节选）　具备岸电使用条件的船舶靠泊具备岸电供应条件的码头、装卸站、水上服务区等，应当使用岸电，但国家另有规定的除外。
另有规定例外核对
-/
def check_a0207cd7bf41_31 : Rule :=
  ⟨"具备岸电使用条件的船舶靠泊具备岸电供应条件的码头、装卸站、水上服务区等，应当使用岸电，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_a0207cd7bf41_31 (e : Evidence) :
    review check_a0207cd7bf41_31 e = branch check_a0207cd7bf41_31 ↔ matched check_a0207cd7bf41_31 e :=
  branch_iff check_a0207cd7bf41_31 e
example : tests check_a0207cd7bf41_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
