import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0f5246af47fb_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0f5246af47fb_2 (e : Evidence) :
    review check_0f5246af47fb_2 e = branch check_0f5246af47fb_2 ↔ matched check_0f5246af47fb_2 e :=
  branch_iff check_0f5246af47fb_2 e
example : tests check_0f5246af47fb_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0f5246af47fb_12 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0f5246af47fb_12 (e : Evidence) :
    review check_0f5246af47fb_12 e = branch check_0f5246af47fb_12 ↔ matched check_0f5246af47fb_12 e :=
  branch_iff check_0f5246af47fb_12 e
example : tests check_0f5246af47fb_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十九条（节选）　有关法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_3160e2171dd0_19 : Rule :=
  ⟨"", "有关法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3160e2171dd0_19 (e : Evidence) :
    review check_3160e2171dd0_19 e = branch check_3160e2171dd0_19 ↔ matched check_3160e2171dd0_19 e :=
  branch_iff check_3160e2171dd0_19 e
example : tests check_3160e2171dd0_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十九条（节选）　有关法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_3160e2171dd0_29 : Rule :=
  ⟨"", "有关法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3160e2171dd0_29 (e : Evidence) :
    review check_3160e2171dd0_29 e = branch check_3160e2171dd0_29 ↔ matched check_3160e2171dd0_29 e :=
  branch_iff check_3160e2171dd0_29 e
example : tests check_3160e2171dd0_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十条（节选）　任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_dbcf27b4b922_10 : Rule :=
  ⟨"任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向市场主体收费或者变相收费，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_dbcf27b4b922_10 (e : Evidence) :
    review check_dbcf27b4b922_10 e = branch check_dbcf27b4b922_10 ↔ matched check_dbcf27b4b922_10 e :=
  branch_iff check_dbcf27b4b922_10 e
example : tests check_dbcf27b4b922_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十七条（节选）　已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展有关评估评价，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_dbcf27b4b922_27 : Rule :=
  ⟨"已经实施区域评估的，有关部门在审批工程建设项目时，不得要求市场主体重复开展有关评估评价，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_dbcf27b4b922_27 (e : Evidence) :
    review check_dbcf27b4b922_27 e = branch check_dbcf27b4b922_27 ↔ matched check_dbcf27b4b922_27 e :=
  branch_iff check_dbcf27b4b922_27 e
example : tests check_dbcf27b4b922_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十九条（节选）　行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_dbcf27b4b922_29 : Rule :=
  ⟨"行政机关所属事业单位、主管的社会组织及其举办的企业不得开展与本机关所负责行政审批相关的中介服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_dbcf27b4b922_29 (e : Evidence) :
    review check_dbcf27b4b922_29 e = branch check_dbcf27b4b922_29 ↔ matched check_dbcf27b4b922_29 e :=
  branch_iff check_dbcf27b4b922_29 e
example : tests check_dbcf27b4b922_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第二条（节选）　国家另有规定的从其规定。
另有规定援引核对
-/
def check_1a799242c1e6_2 : Rule :=
  ⟨"", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_1a799242c1e6_2 (e : Evidence) :
    review check_1a799242c1e6_2 e = branch check_1a799242c1e6_2 ↔ matched check_1a799242c1e6_2 e :=
  branch_iff check_1a799242c1e6_2 e
example : tests check_1a799242c1e6_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第二十三条（节选）　未经省司法行政部门登记并编入司法鉴定机构和司法鉴定人名册，任何组织和个人不得从事本条例规定的司法鉴定业务，法律、法规、规章另有规定的除外。
另有规定例外核对
-/
def check_1e78d0a27883_23 : Rule :=
  ⟨"未经省司法行政部门登记并编入司法鉴定机构和司法鉴定人名册，任何组织和个人不得从事本条例规定的司法鉴定业务，", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_1e78d0a27883_23 (e : Evidence) :
    review check_1e78d0a27883_23 e = branch check_1e78d0a27883_23 ↔ matched check_1e78d0a27883_23 e :=
  branch_iff check_1e78d0a27883_23 e
example : tests check_1e78d0a27883_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第八十二条（节选）　法律、行政法规对固体废物污染环境违法行为已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_88f520676101_82 : Rule :=
  ⟨"", "法律、行政法规对固体废物污染环境违法行为已有法律责任规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_88f520676101_82 (e : Evidence) :
    review check_88f520676101_82 e = branch check_88f520676101_82 ↔ matched check_88f520676101_82 e :=
  branch_iff check_88f520676101_82 e
example : tests check_88f520676101_82 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十一条（节选）　国家机关工作人员在会议、接受媒体采访、面向公众发表言论等公务活动中应当使用普通话，法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_9425964b76fa_11 : Rule :=
  ⟨"国家机关工作人员在会议、接受媒体采访、面向公众发表言论等公务活动中应当使用普通话，", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_9425964b76fa_11 (e : Evidence) :
    review check_9425964b76fa_11 e = branch check_9425964b76fa_11 ↔ matched check_9425964b76fa_11 e :=
  branch_iff check_9425964b76fa_11 e
example : tests check_9425964b76fa_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第十九条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_338b9f9fd12f_19 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_338b9f9fd12f_19 (e : Evidence) :
    review check_338b9f9fd12f_19 e = branch check_338b9f9fd12f_19 ↔ matched check_338b9f9fd12f_19 e :=
  branch_iff check_338b9f9fd12f_19 e
example : tests check_338b9f9fd12f_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十四条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_d0a85bb772f3_14 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_d0a85bb772f3_14 (e : Evidence) :
    review check_d0a85bb772f3_14 e = branch check_d0a85bb772f3_14 ↔ matched check_d0a85bb772f3_14 e :=
  branch_iff check_d0a85bb772f3_14 e
example : tests check_d0a85bb772f3_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_573adf6dec53_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_573adf6dec53_2 (e : Evidence) :
    review check_573adf6dec53_2 e = branch check_573adf6dec53_2 ↔ matched check_573adf6dec53_2 e :=
  branch_iff check_573adf6dec53_2 e
example : tests check_573adf6dec53_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十四条（节选）　国家机关和事业单位等公共机构、国有独资和国有资本控股企业所属建筑物，或者国有资本投资为主的公共设施，其所有人、管理人或者使用人应当为公用电信设施建设无偿提供必要的场地和便利，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8c89f888c171_14 : Rule :=
  ⟨"国家机关和事业单位等公共机构、国有独资和国有资本控股企业所属建筑物，或者国有资本投资为主的公共设施，其所有人、管理人或者使用人应当为公用电信设施建设无偿提供必要的场地和便利，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8c89f888c171_14 (e : Evidence) :
    review check_8c89f888c171_14 e = branch check_8c89f888c171_14 ↔ matched check_8c89f888c171_14 e :=
  branch_iff check_8c89f888c171_14 e
example : tests check_8c89f888c171_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二条（节选）　法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_107e7062defb_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_107e7062defb_2 (e : Evidence) :
    review check_107e7062defb_2 e = branch check_107e7062defb_2 ↔ matched check_107e7062defb_2 e :=
  branch_iff check_107e7062defb_2 e
example : tests check_107e7062defb_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十九条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_646339c1cae0_19 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_646339c1cae0_19 (e : Evidence) :
    review check_646339c1cae0_19 e = branch check_646339c1cae0_19 ↔ matched check_646339c1cae0_19 e :=
  branch_iff check_646339c1cae0_19 e
example : tests check_646339c1cae0_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三十四条（节选）　除法律、行政法规另有规定外，禁止任何单位和个人未经本人同意采集使用自然人信用信息。
另有规定例外核对
-/
def check_646339c1cae0_34 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，禁止任何单位和个人未经本人同意采集使用自然人信用信息", .law, [.administrative], false⟩
theorem rule_646339c1cae0_34 (e : Evidence) :
    review check_646339c1cae0_34 e = branch check_646339c1cae0_34 ↔ matched check_646339c1cae0_34 e :=
  branch_iff check_646339c1cae0_34 e
example : tests check_646339c1cae0_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_e18947a3f914_53 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的,从其规定", .law, [.administrative], true⟩
theorem rule_e18947a3f914_53 (e : Evidence) :
    review check_e18947a3f914_53 e = branch check_e18947a3f914_53 ↔ matched check_e18947a3f914_53 e :=
  branch_iff check_e18947a3f914_53 e
example : tests check_e18947a3f914_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第六条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_c082dad216e7_6 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_c082dad216e7_6 (e : Evidence) :
    review check_c082dad216e7_6 e = branch check_c082dad216e7_6 ↔ matched check_c082dad216e7_6 e :=
  branch_iff check_c082dad216e7_6 e
example : tests check_c082dad216e7_6 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十二条（节选）　执法中需要对国家重点保护野生植物和省重点保护野生植物及其制品种类、名称、数量等进行认定的，有关执法部门可以委托第三方专业机构或者两个以上专家出具意见，国家另有规定的从其规定。
另有规定援引核对
-/
def check_e51433ff7a1e_22 : Rule :=
  ⟨"执法中需要对国家重点保护野生植物和省重点保护野生植物及其制品种类、名称、数量等进行认定的，有关执法部门可以委托第三方专业机构或者两个以上专家出具意见，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_e51433ff7a1e_22 (e : Evidence) :
    review check_e51433ff7a1e_22 e = branch check_e51433ff7a1e_22 ↔ matched check_e51433ff7a1e_22 e :=
  branch_iff check_e51433ff7a1e_22 e
example : tests check_e51433ff7a1e_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十四条（节选）　执法中需要对陆生野生动物及其制品种类、名称、数量或者禁止使用的猎捕工具等进行认定的，有关执法部门可以委托第三方专业机构或者具有相关资质的专家出具意见，国家另有规定的，从其规定。
另有规定援引核对
-/
def check_70c04c95a4c5_24 : Rule :=
  ⟨"执法中需要对陆生野生动物及其制品种类、名称、数量或者禁止使用的猎捕工具等进行认定的，有关执法部门可以委托第三方专业机构或者具有相关资质的专家出具意见，", "国家另有规定", "的，从其规定", .state, [], true⟩
theorem rule_70c04c95a4c5_24 (e : Evidence) :
    review check_70c04c95a4c5_24 e = branch check_70c04c95a4c5_24 ↔ matched check_70c04c95a4c5_24 e :=
  branch_iff check_70c04c95a4c5_24 e
example : tests check_70c04c95a4c5_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
