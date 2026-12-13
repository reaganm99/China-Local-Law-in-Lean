import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十五条（节选）　除法律法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理行政许可事项的依据。
另有规定例外核对
-/
def check_cf896130120c_35 : Rule :=
  ⟨"除", "法律法规另有规定", "外，电子证照和加盖电子印章的电子材料可以作为办理行政许可事项的依据", .law, [.regulation], false⟩
theorem rule_cf896130120c_35 (e : Evidence) :
    review check_cf896130120c_35 e = branch check_cf896130120c_35 ↔ matched check_cf896130120c_35 e :=
  branch_iff check_cf896130120c_35 e
example : tests check_cf896130120c_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_12d8829bab6e_69 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处罚规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_12d8829bab6e_69 (e : Evidence) :
    review check_12d8829bab6e_69 e = branch check_12d8829bab6e_69 ↔ matched check_12d8829bab6e_69 e :=
  branch_iff check_12d8829bab6e_69 e
example : tests check_12d8829bab6e_69 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十三条（节选）　涉及国土空间利用的基础设施，公共服务设施，以及生态环境保护、生态修复、文物保护、林业和草原等方面的专项规划，由县级以上人民政府有关部门组织编制，报本级人民政府批准，其他法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_ee9f3207d4c1_13 : Rule :=
  ⟨"涉及国土空间利用的基础设施，公共服务设施，以及生态环境保护、生态修复、文物保护、林业和草原等方面的专项规划，由县级以上人民政府有关部门组织编制，报本级人民政府批准，", "其他法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_ee9f3207d4c1_13 (e : Evidence) :
    review check_ee9f3207d4c1_13 e = branch check_ee9f3207d4c1_13 ↔ matched check_ee9f3207d4c1_13 e :=
  branch_iff check_ee9f3207d4c1_13 e
example : tests check_ee9f3207d4c1_13 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五十七条（节选）　未经登记，不发生效力，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_ee9f3207d4c1_57 : Rule :=
  ⟨"未经登记，不发生效力，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_ee9f3207d4c1_57 (e : Evidence) :
    review check_ee9f3207d4c1_57 e = branch check_ee9f3207d4c1_57 ↔ matched check_ee9f3207d4c1_57 e :=
  branch_iff check_ee9f3207d4c1_57 e
example : tests check_ee9f3207d4c1_57 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第六条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8362e02d1fea_6 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8362e02d1fea_6 (e : Evidence) :
    review check_8362e02d1fea_6 e = branch check_8362e02d1fea_6 ↔ matched check_8362e02d1fea_6 e :=
  branch_iff check_8362e02d1fea_6 e
example : tests check_8362e02d1fea_6 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第十七条（节选）　法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_63a381afcc3f_17 : Rule :=
  ⟨"", "法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_63a381afcc3f_17 (e : Evidence) :
    review check_63a381afcc3f_17 e = branch check_63a381afcc3f_17 ↔ matched check_63a381afcc3f_17 e :=
  branch_iff check_63a381afcc3f_17 e
example : tests check_63a381afcc3f_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_64f30e7d3c81_59 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_64f30e7d3c81_59 (e : Evidence) :
    review check_64f30e7d3c81_59 e = branch check_64f30e7d3c81_59 ↔ matched check_64f30e7d3c81_59 e :=
  branch_iff check_64f30e7d3c81_59 e
example : tests check_64f30e7d3c81_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第八条（节选）　一切有利于经济建设、社会发展和科学技术进步的技术都可以进行交易，国家另有规定的除外。
另有规定例外核对
-/
def check_e3ca36c8df5f_8 : Rule :=
  ⟨"一切有利于经济建设、社会发展和科学技术进步的技术都可以进行交易，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_e3ca36c8df5f_8 (e : Evidence) :
    review check_e3ca36c8df5f_8 e = branch check_e3ca36c8df5f_8 ↔ matched check_e3ca36c8df5f_8 e :=
  branch_iff check_e3ca36c8df5f_8 e
example : tests check_e3ca36c8df5f_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第九条（节选）　社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_e02e09e1c7c2_9 : Rule :=
  ⟨"社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_e02e09e1c7c2_9 (e : Evidence) :
    review check_e02e09e1c7c2_9 e = branch check_e02e09e1c7c2_9 ↔ matched check_e02e09e1c7c2_9 e :=
  branch_iff check_e02e09e1c7c2_9 e
example : tests check_e02e09e1c7c2_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十一条（节选）　除法律、行政法规另有规定外，在公共数据共享平台获取的电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。
另有规定例外核对
-/
def check_85c95cf21135_21 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，在公共数据共享平台获取的电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据", .law, [.administrative], false⟩
theorem rule_85c95cf21135_21 (e : Evidence) :
    review check_85c95cf21135_21 e = branch check_85c95cf21135_21 ↔ matched check_85c95cf21135_21 e :=
  branch_iff check_85c95cf21135_21 e
example : tests check_85c95cf21135_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十一条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_78aeaaba71f9_31 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_78aeaaba71f9_31 (e : Evidence) :
    review check_78aeaaba71f9_31 e = branch check_78aeaaba71f9_31 ↔ matched check_78aeaaba71f9_31 e :=
  branch_iff check_78aeaaba71f9_31 e
example : tests check_78aeaaba71f9_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十八条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_f6a8a87281b7_58 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_f6a8a87281b7_58 (e : Evidence) :
    review check_f6a8a87281b7_58 e = branch check_f6a8a87281b7_58 ↔ matched check_f6a8a87281b7_58 e :=
  branch_iff check_f6a8a87281b7_58 e
example : tests check_f6a8a87281b7_58 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十条（节选）　除法律、法规另有规定外，任何单位、组织和个人不得干预民营经济组织加入或者退出行业协会商会等社会组织。
另有规定例外核对
-/
def check_f6a8a87281b7_60 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位、组织和个人不得干预民营经济组织加入或者退出行业协会商会等社会组织", .law, [.regulation], false⟩
theorem rule_f6a8a87281b7_60 (e : Evidence) :
    review check_f6a8a87281b7_60 e = branch check_f6a8a87281b7_60 ↔ matched check_f6a8a87281b7_60 e :=
  branch_iff check_f6a8a87281b7_60 e
example : tests check_f6a8a87281b7_60 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十五条（节选）　除国家另有规定外，水文机构提供的水文资料，任何单位和个人不得擅自转让、转借、出版或者用于其他营利性活动。
另有规定例外核对
-/
def check_27b0267123e0_15 : Rule :=
  ⟨"除", "国家另有规定", "外，水文机构提供的水文资料，任何单位和个人不得擅自转让、转借、出版或者用于其他营利性活动", .state, [], false⟩
theorem rule_27b0267123e0_15 (e : Evidence) :
    review check_27b0267123e0_15 e = branch check_27b0267123e0_15 ↔ matched check_27b0267123e0_15 e :=
  branch_iff check_27b0267123e0_15 e
example : tests check_27b0267123e0_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_6f3c9167d9fc_60 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_6f3c9167d9fc_60 (e : Evidence) :
    review check_6f3c9167d9fc_60 e = branch check_6f3c9167d9fc_60 ↔ matched check_6f3c9167d9fc_60 e :=
  branch_iff check_6f3c9167d9fc_60 e
example : tests check_6f3c9167d9fc_60 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十四条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_5929cc01053f_24 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_5929cc01053f_24 (e : Evidence) :
    review check_5929cc01053f_24 e = branch check_5929cc01053f_24 ↔ matched check_5929cc01053f_24 e :=
  branch_iff check_5929cc01053f_24 e
example : tests check_5929cc01053f_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十六条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_c80fa973b298_16 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_c80fa973b298_16 (e : Evidence) :
    review check_c80fa973b298_16 e = branch check_c80fa973b298_16 ↔ matched check_c80fa973b298_16 e :=
  branch_iff check_c80fa973b298_16 e
example : tests check_c80fa973b298_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
