import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十四条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e3da6f85d14c_24 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e3da6f85d14c_24 (e : Evidence) :
    review check_e3da6f85d14c_24 e = branch check_e3da6f85d14c_24 ↔ matched check_e3da6f85d14c_24 e :=
  branch_iff check_e3da6f85d14c_24 e
example : tests check_e3da6f85d14c_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三十条（节选）　除法律、法规另有规定外，市场主体有权自主决定加入或者退出行业协会商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_7d5f79c19065_30 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市场主体有权自主决定加入或者退出行业协会商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_7d5f79c19065_30 (e : Evidence) :
    review check_7d5f79c19065_30 e = branch check_7d5f79c19065_30 ↔ matched check_7d5f79c19065_30 e :=
  branch_iff check_7d5f79c19065_30 e
example : tests check_7d5f79c19065_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三十七条（节选）　除法律、法规另有规定外，同级和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行。
另有规定例外核对
-/
def check_7d5f79c19065_37 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同级和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行", .law, [.regulation], false⟩
theorem rule_7d5f79c19065_37 (e : Evidence) :
    review check_7d5f79c19065_37 e = branch check_7d5f79c19065_37 ↔ matched check_7d5f79c19065_37 e :=
  branch_iff check_7d5f79c19065_37 e
example : tests check_7d5f79c19065_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三条（节选）　本条例所称保健用品，是指列入保健用品类别目录，具有调节人体机能、增进健康和有益养生保健等特定保健功效的外用产品，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_96f5d98f296a_3 : Rule :=
  ⟨"本条例所称保健用品，是指列入保健用品类别目录，具有调节人体机能、增进健康和有益养生保健等特定保健功效的外用产品，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_96f5d98f296a_3 (e : Evidence) :
    review check_96f5d98f296a_3 e = branch check_96f5d98f296a_3 ↔ matched check_96f5d98f296a_3 e :=
  branch_iff check_96f5d98f296a_3 e
example : tests check_96f5d98f296a_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的从其规定。
另有规定援引核对
-/
def check_ac112346eb59_37 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_ac112346eb59_37 (e : Evidence) :
    review check_ac112346eb59_37 e = branch check_ac112346eb59_37 ↔ matched check_ac112346eb59_37 e :=
  branch_iff check_ac112346eb59_37 e
example : tests check_ac112346eb59_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_550fe6edd2e0_30 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_550fe6edd2e0_30 (e : Evidence) :
    review check_550fe6edd2e0_30 e = branch check_550fe6edd2e0_30 ↔ matched check_550fe6edd2e0_30 e :=
  branch_iff check_550fe6edd2e0_30 e
example : tests check_550fe6edd2e0_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十八条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_81c10b79a073_28 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_81c10b79a073_28 (e : Evidence) :
    review check_81c10b79a073_28 e = branch check_81c10b79a073_28 ↔ matched check_81c10b79a073_28 e :=
  branch_iff check_81c10b79a073_28 e
example : tests check_81c10b79a073_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_a97f9804cb12_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_a97f9804cb12_2 (e : Evidence) :
    review check_a97f9804cb12_2 e = branch check_a97f9804cb12_2 ↔ matched check_a97f9804cb12_2 e :=
  branch_iff check_a97f9804cb12_2 e
example : tests check_a97f9804cb12_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第六十六条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_a97f9804cb12_66 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a97f9804cb12_66 (e : Evidence) :
    review check_a97f9804cb12_66 e = branch check_a97f9804cb12_66 ↔ matched check_a97f9804cb12_66 e :=
  branch_iff check_a97f9804cb12_66 e
example : tests check_a97f9804cb12_66 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十一条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_30bb1f1dd100_21 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_30bb1f1dd100_21 (e : Evidence) :
    review check_30bb1f1dd100_21 e = branch check_30bb1f1dd100_21 ↔ matched check_30bb1f1dd100_21 e :=
  branch_iff check_30bb1f1dd100_21 e
example : tests check_30bb1f1dd100_21 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十二条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_5824505e4a11_52 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_5824505e4a11_52 (e : Evidence) :
    review check_5824505e4a11_52 e = branch check_5824505e4a11_52 ↔ matched check_5824505e4a11_52 e :=
  branch_iff check_5824505e4a11_52 e
example : tests check_5824505e4a11_52 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十二条（节选）　法律、法规另有规定的按照其规定执行。
另有规定援引核对
-/
def check_8aee92e0b832_22 : Rule :=
  ⟨"", "法律、法规另有规定", "的按照其规定执行", .law, [.regulation], true⟩
theorem rule_8aee92e0b832_22 (e : Evidence) :
    review check_8aee92e0b832_22 e = branch check_8aee92e0b832_22 ↔ matched check_8aee92e0b832_22 e :=
  branch_iff check_8aee92e0b832_22 e
example : tests check_8aee92e0b832_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第五十一条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_16098ed68b90_51 : Rule :=
  ⟨"违反本办法规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_16098ed68b90_51 (e : Evidence) :
    review check_16098ed68b90_51 e = branch check_16098ed68b90_51 ↔ matched check_16098ed68b90_51 e :=
  branch_iff check_16098ed68b90_51 e
example : tests check_16098ed68b90_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十六条（节选）　在自然保护地和禁猎（渔）区、禁猎（渔）期内，禁止猎捕以及其他妨碍野生动物生息繁衍的活动，法律法规另有规定的除外。
另有规定例外核对
-/
def check_0c9f6a7a60d7_16 : Rule :=
  ⟨"在自然保护地和禁猎（渔）区、禁猎（渔）期内，禁止猎捕以及其他妨碍野生动物生息繁衍的活动，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0c9f6a7a60d7_16 (e : Evidence) :
    review check_0c9f6a7a60d7_16 e = branch check_0c9f6a7a60d7_16 ↔ matched check_0c9f6a7a60d7_16 e :=
  branch_iff check_0c9f6a7a60d7_16 e
example : tests check_0c9f6a7a60d7_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十一条（节选）　从事国家重点保护野生动物人工繁育活动的单位或个人，应当向所在地县级野生动物保护主管部门提出申请，逐级报省野生动物保护主管部门批准，取得人工繁育许可证，但国务院对批准机关另有规定的除外。
另有规定例外核对
-/
def check_0c9f6a7a60d7_21 : Rule :=
  ⟨"从事国家重点保护野生动物人工繁育活动的单位或个人，应当向所在地县级野生动物保护主管部门提出申请，逐级报省野生动物保护主管部门批准，取得人工繁育许可证，但", "国务院对批准机关另有规定", "的除外", .stateCouncil, [], false⟩
theorem rule_0c9f6a7a60d7_21 (e : Evidence) :
    review check_0c9f6a7a60d7_21 e = branch check_0c9f6a7a60d7_21 ↔ matched check_0c9f6a7a60d7_21 e :=
  branch_iff check_0c9f6a7a60d7_21 e
example : tests check_0c9f6a7a60d7_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十条（节选）　除法律另有规定外，不得从事诉讼代理或者辩护业务。
另有规定例外核对
-/
def check_90dd1051502b_10 : Rule :=
  ⟨"除", "法律另有规定", "外，不得从事诉讼代理或者辩护业务", .law, [], false⟩
theorem rule_90dd1051502b_10 (e : Evidence) :
    review check_90dd1051502b_10 e = branch check_90dd1051502b_10 ↔ matched check_90dd1051502b_10 e :=
  branch_iff check_90dd1051502b_10 e
example : tests check_90dd1051502b_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十九条（节选）　律师助理持律师事务所证明和律师执业证书或者申请律师执业人员实习证书，可以随同辩护律师会见，参与会见的律师助理人数为一人，法律法规另有规定的除外。
另有规定例外核对
-/
def check_90dd1051502b_39 : Rule :=
  ⟨"律师助理持律师事务所证明和律师执业证书或者申请律师执业人员实习证书，可以随同辩护律师会见，参与会见的律师助理人数为一人，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_90dd1051502b_39 (e : Evidence) :
    review check_90dd1051502b_39 e = branch check_90dd1051502b_39 ↔ matched check_90dd1051502b_39 e :=
  branch_iff check_90dd1051502b_39 e
example : tests check_90dd1051502b_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十九条（节选）　非国有单位的档案归该单位所有，国家另有规定的除外。
另有规定例外核对
-/
def check_39788490fa08_19 : Rule :=
  ⟨"非国有单位的档案归该单位所有，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_39788490fa08_19 (e : Evidence) :
    review check_39788490fa08_19 e = branch check_39788490fa08_19 ↔ matched check_39788490fa08_19 e :=
  branch_iff check_39788490fa08_19 e
example : tests check_39788490fa08_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十九条（节选）　其中经济、科学、技术、文化等类型档案，应当即时向社会开放，国家另有规定的除外。
另有规定例外核对
-/
def check_39788490fa08_29 : Rule :=
  ⟨"其中经济、科学、技术、文化等类型档案，应当即时向社会开放，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_39788490fa08_29 (e : Evidence) :
    review check_39788490fa08_29 e = branch check_39788490fa08_29 ↔ matched check_39788490fa08_29 e :=
  branch_iff check_39788490fa08_29 e
example : tests check_39788490fa08_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十九条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_d5a3e04a9e1a_39 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_d5a3e04a9e1a_39 (e : Evidence) :
    review check_d5a3e04a9e1a_39 e = branch check_d5a3e04a9e1a_39 ↔ matched check_d5a3e04a9e1a_39 e :=
  branch_iff check_d5a3e04a9e1a_39 e
example : tests check_d5a3e04a9e1a_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二条（节选）　本条例适用于本省行政区域内的法律援助工作，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_2567c2f6331b_2 : Rule :=
  ⟨"本条例适用于本省行政区域内的法律援助工作，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_2567c2f6331b_2 (e : Evidence) :
    review check_2567c2f6331b_2 e = branch check_2567c2f6331b_2 ↔ matched check_2567c2f6331b_2 e :=
  branch_iff check_2567c2f6331b_2 e
example : tests check_2567c2f6331b_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十七条（节选）　法律另有规定的，依照其规定。
另有规定援引核对
-/
def check_79513a30ca8f_77 : Rule :=
  ⟨"", "法律另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_79513a30ca8f_77 (e : Evidence) :
    review check_79513a30ca8f_77 e = branch check_79513a30ca8f_77 ↔ matched check_79513a30ca8f_77 e :=
  branch_iff check_79513a30ca8f_77 e
example : tests check_79513a30ca8f_77 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
