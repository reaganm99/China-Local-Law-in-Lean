import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第二十四条（节选）　在工程供水能够满足需要的范围内，不得新建地下水取水工程和新增地下水取水指标，封闭可替代的地下水取水工程，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_16a55e2d1ea0_24 : Rule :=
  ⟨"在工程供水能够满足需要的范围内，不得新建地下水取水工程和新增地下水取水指标，封闭可替代的地下水取水工程，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_16a55e2d1ea0_24 (e : Evidence) :
    review check_16a55e2d1ea0_24 e = branch check_16a55e2d1ea0_24 ↔ matched check_16a55e2d1ea0_24 e :=
  branch_iff check_16a55e2d1ea0_24 e
example : tests check_16a55e2d1ea0_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十一条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_53e4e1419acc_11 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_53e4e1419acc_11 (e : Evidence) :
    review check_53e4e1419acc_11 e = branch check_53e4e1419acc_11 ↔ matched check_53e4e1419acc_11 e :=
  branch_iff check_53e4e1419acc_11 e
example : tests check_53e4e1419acc_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十条（节选）　职工代表大会每年至少召开一次会议，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_4b53a8c74d37_10 : Rule :=
  ⟨"职工代表大会每年至少召开一次会议，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_4b53a8c74d37_10 (e : Evidence) :
    review check_4b53a8c74d37_10 e = branch check_4b53a8c74d37_10 ↔ matched check_4b53a8c74d37_10 e :=
  branch_iff check_4b53a8c74d37_10 e
example : tests check_4b53a8c74d37_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十六条（节选）　行政执法机关应当在部门门户网站公开行政处罚裁量基准和处罚结果信息，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_40647c718fb4_36 : Rule :=
  ⟨"行政执法机关应当在部门门户网站公开行政处罚裁量基准和处罚结果信息，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_40647c718fb4_36 (e : Evidence) :
    review check_40647c718fb4_36 e = branch check_40647c718fb4_36 ↔ matched check_40647c718fb4_36 e :=
  branch_iff check_40647c718fb4_36 e
example : tests check_40647c718fb4_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十八条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制中小企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向中小企业收费或者变相收费。
另有规定例外核对
-/
def check_4a38d5e67beb_38 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制中小企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向中小企业收费或者变相收费", .law, [.regulation], false⟩
theorem rule_4a38d5e67beb_38 (e : Evidence) :
    review check_4a38d5e67beb_38 e = branch check_4a38d5e67beb_38 ↔ matched check_4a38d5e67beb_38 e :=
  branch_iff check_4a38d5e67beb_38 e
example : tests check_4a38d5e67beb_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有处理规定的，从其规定；
另有规定援引核对
-/
def check_bd4bf52e716e_50 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_bd4bf52e716e_50 (e : Evidence) :
    review check_bd4bf52e716e_50 e = branch check_bd4bf52e716e_50 ↔ matched check_bd4bf52e716e_50 e :=
  branch_iff check_bd4bf52e716e_50 e
example : tests check_bd4bf52e716e_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第十四条（节选）　除国家另有规定外，政府有关部门的业务系统应当与大数据资源平台有效对接，并按照本部门公共数据资源目录向平台汇聚数据。
另有规定例外核对
-/
def check_7cf02a14d973_14 : Rule :=
  ⟨"除", "国家另有规定", "外，政府有关部门的业务系统应当与大数据资源平台有效对接，并按照本部门公共数据资源目录向平台汇聚数据", .state, [], false⟩
theorem rule_7cf02a14d973_14 (e : Evidence) :
    review check_7cf02a14d973_14 e = branch check_7cf02a14d973_14 ↔ matched check_7cf02a14d973_14 e :=
  branch_iff check_7cf02a14d973_14 e
example : tests check_7cf02a14d973_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十七条（节选）　除国家另有规定外，免收税务登记等手续费。
另有规定例外核对
-/
def check_7ce4974ab7a9_27 : Rule :=
  ⟨"除", "国家另有规定", "外，免收税务登记等手续费", .state, [], false⟩
theorem rule_7ce4974ab7a9_27 (e : Evidence) :
    review check_7ce4974ab7a9_27 e = branch check_7ce4974ab7a9_27 ↔ matched check_7ce4974ab7a9_27 e :=
  branch_iff check_7ce4974ab7a9_27 e
example : tests check_7ce4974ab7a9_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十二条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_c28e43681fd5_12 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_c28e43681fd5_12 (e : Evidence) :
    review check_c28e43681fd5_12 e = branch check_c28e43681fd5_12 ↔ matched check_c28e43681fd5_12 e :=
  branch_iff check_c28e43681fd5_12 e
example : tests check_c28e43681fd5_12 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二条（节选）　国家法律、法规另有规定的除外。
另有规定例外核对
-/
def check_6624395082bc_2 : Rule :=
  ⟨"", "国家法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6624395082bc_2 (e : Evidence) :
    review check_6624395082bc_2 e = branch check_6624395082bc_2 ↔ matched check_6624395082bc_2 e :=
  branch_iff check_6624395082bc_2 e
example : tests check_6624395082bc_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十条（节选）　除法律、法规另有规定外，任何单位或者个人不得强制中介组织及其从业人员入会、摊派会费、强行服务。
另有规定例外核对
-/
def check_08781e342b86_20 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位或者个人不得强制中介组织及其从业人员入会、摊派会费、强行服务", .law, [.regulation], false⟩
theorem rule_08781e342b86_20 (e : Evidence) :
    review check_08781e342b86_20 e = branch check_08781e342b86_20 ↔ matched check_08781e342b86_20 e :=
  branch_iff check_08781e342b86_20 e
example : tests check_08781e342b86_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第四条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_7edd109c8392_4 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_7edd109c8392_4 (e : Evidence) :
    review check_7edd109c8392_4 e = branch check_7edd109c8392_4 ↔ matched check_7edd109c8392_4 e :=
  branch_iff check_7edd109c8392_4 e
example : tests check_7edd109c8392_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第三十三条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_bb2b6795256d_33 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_bb2b6795256d_33 (e : Evidence) :
    review check_bb2b6795256d_33 e = branch check_bb2b6795256d_33 ↔ matched check_bb2b6795256d_33 e :=
  branch_iff check_bb2b6795256d_33 e
example : tests check_bb2b6795256d_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第八条（节选）　国家法律、法规对有关本条例所称涉案物品估价另有规定的，从其规定。
另有规定援引核对
-/
def check_a171c15d6162_8 : Rule :=
  ⟨"", "国家法律、法规对有关本条例所称涉案物品估价另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a171c15d6162_8 (e : Evidence) :
    review check_a171c15d6162_8 e = branch check_a171c15d6162_8 ↔ matched check_a171c15d6162_8 e :=
  branch_iff check_a171c15d6162_8 e
example : tests check_a171c15d6162_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十二条（节选）　法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_6eb7027b236e_32 : Rule :=
  ⟨"", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_6eb7027b236e_32 (e : Evidence) :
    review check_6eb7027b236e_32 e = branch check_6eb7027b236e_32 ↔ matched check_6eb7027b236e_32 e :=
  branch_iff check_6eb7027b236e_32 e
example : tests check_6eb7027b236e_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五十五条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_6eb7027b236e_55 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6eb7027b236e_55 (e : Evidence) :
    review check_6eb7027b236e_55 e = branch check_6eb7027b236e_55 ↔ matched check_6eb7027b236e_55 e :=
  branch_iff check_6eb7027b236e_55 e
example : tests check_6eb7027b236e_55 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第八条（节选）　除国家另有规定外，实行备案管理的矿山建设项目按照属地原则备案。
另有规定例外核对
-/
def check_df5549b40c7b_8 : Rule :=
  ⟨"除", "国家另有规定", "外，实行备案管理的矿山建设项目按照属地原则备案", .state, [], false⟩
theorem rule_df5549b40c7b_8 (e : Evidence) :
    review check_df5549b40c7b_8 e = branch check_df5549b40c7b_8 ↔ matched check_df5549b40c7b_8 e :=
  branch_iff check_df5549b40c7b_8 e
example : tests check_df5549b40c7b_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十四条（节选）　通过成果转化依法登记的科技企业，可以设置特殊股权结构，在公司章程中约定表决权差异安排和一定时期固定股权比例，在普通股份之外，设置拥有大于普通股份表决权数量的特别表决权股份，法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_7cb127f765c1_24 : Rule :=
  ⟨"通过成果转化依法登记的科技企业，可以设置特殊股权结构，在公司章程中约定表决权差异安排和一定时期固定股权比例，在普通股份之外，设置拥有大于普通股份表决权数量的特别表决权股份，", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_7cb127f765c1_24 (e : Evidence) :
    review check_7cb127f765c1_24 e = branch check_7cb127f765c1_24 ↔ matched check_7cb127f765c1_24 e :=
  branch_iff check_7cb127f765c1_24 e
example : tests check_7cb127f765c1_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_bed2fa4b6c06_46 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_bed2fa4b6c06_46 (e : Evidence) :
    review check_bed2fa4b6c06_46 e = branch check_bed2fa4b6c06_46 ↔ matched check_bed2fa4b6c06_46 e :=
  branch_iff check_bed2fa4b6c06_46 e
example : tests check_bed2fa4b6c06_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二十六条（节选）　中介服务机构执业人员不得以同一执业资格在多个同类行业中介服务机构任职，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_01a393f85d34_26 : Rule :=
  ⟨"中介服务机构执业人员不得以同一执业资格在多个同类行业中介服务机构任职，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_01a393f85d34_26 (e : Evidence) :
    review check_01a393f85d34_26 e = branch check_01a393f85d34_26 ↔ matched check_01a393f85d34_26 e :=
  branch_iff check_01a393f85d34_26 e
example : tests check_01a393f85d34_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第三十九条（节选）　行政审批部门、行业主管部门、市场监督管理部门和有关职能部门及其所属工作人员，行业协会、中介服务机构及其从业人员违反本条例规定，法律、行政法规已有处理规定的，从其规定；
另有规定援引核对
-/
def check_01a393f85d34_39 : Rule :=
  ⟨"行政审批部门、行业主管部门、市场监督管理部门和有关职能部门及其所属工作人员，行业协会、中介服务机构及其从业人员违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_01a393f85d34_39 (e : Evidence) :
    review check_01a393f85d34_39 e = branch check_01a393f85d34_39 ↔ matched check_01a393f85d34_39 e :=
  branch_iff check_01a393f85d34_39 e
example : tests check_01a393f85d34_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十条（节选）　但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3c0159d4cd24_10 : Rule :=
  ⟨"但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3c0159d4cd24_10 (e : Evidence) :
    review check_3c0159d4cd24_10 e = branch check_3c0159d4cd24_10 ↔ matched check_3c0159d4cd24_10 e :=
  branch_iff check_3c0159d4cd24_10 e
example : tests check_3c0159d4cd24_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第三十三条（节选）　本条例未规定处罚的行为，法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_84b33b841b09_33 : Rule :=
  ⟨"本条例未规定处罚的行为，", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_84b33b841b09_33 (e : Evidence) :
    review check_84b33b841b09_33 e = branch check_84b33b841b09_33 ↔ matched check_84b33b841b09_33 e :=
  branch_iff check_84b33b841b09_33 e
example : tests check_84b33b841b09_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
