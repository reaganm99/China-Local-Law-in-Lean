import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第七条（节选）　市人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_0e16491dc8bb_7 : Rule := ⟨"市人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_0e16491dc8bb_7 (x : Record) :
    review check_0e16491dc8bb_7 x = .missing ↔ gap check_0e16491dc8bb_7 x :=
  missing_iff check_0e16491dc8bb_7 x
example : tests check_0e16491dc8bb_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第三十四条（节选）　市、区（县）人民政府应当制定供热应急预案，建立相应的组织指挥系统和应急保障资金、物资设备保障体系。
并列两项任务
-/
def check_6b3f4aedbbce_34 : Rule := ⟨"市、区（县）人民政府", "制定供热应急预案", "建立相应的组织指挥系统和应急保障资金、物资设备保障体系", []⟩
theorem rule_6b3f4aedbbce_34 (x : Record) :
    review check_6b3f4aedbbce_34 x = .missing ↔ gap check_6b3f4aedbbce_34 x :=
  missing_iff check_6b3f4aedbbce_34 x
example : tests check_6b3f4aedbbce_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十一条（节选）　市、区（县）人民政府应当组织有关部门建立城市体检评估制度，完善城市体检评估指标体系，定期开展城市体检评估工作。
并列三项任务
-/
def check_cf8fad24ff9a_11 : Rule := ⟨"市、区（县）人民政府", "组织有关部门建立城市体检评估制度", "完善城市体检评估指标体系", ["定期开展城市体检评估工作"]⟩
theorem rule_cf8fad24ff9a_11 (x : Record) :
    review check_cf8fad24ff9a_11 x = .missing ↔ gap check_cf8fad24ff9a_11 x :=
  missing_iff check_cf8fad24ff9a_11 x
example : tests check_cf8fad24ff9a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十一条（节选）　市、区（县）人民政府应当建立覆盖城乡、互联共享的智慧养老服务平台，推广智慧养老服务，提高老年人运用智能技术能力，帮助老年人融入智慧社会。
并列四项任务
-/
def check_794d13e6434f_21 : Rule := ⟨"市、区（县）人民政府", "建立覆盖城乡、互联共享的智慧养老服务平台", "推广智慧养老服务", ["提高老年人运用智能技术能力", "帮助老年人融入智慧社会"]⟩
theorem rule_794d13e6434f_21 (x : Record) :
    review check_794d13e6434f_21 x = .missing ↔ gap check_794d13e6434f_21 x :=
  missing_iff check_794d13e6434f_21 x
example : tests check_794d13e6434f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十九条（节选）　市、区（县）人民政府应当建立居家养老服务考核评价体系，加强对本行政区域居家养老服务工作的管理和监督。
并列两项任务
-/
def check_794d13e6434f_29 : Rule := ⟨"市、区（县）人民政府", "建立居家养老服务考核评价体系", "加强对本行政区域居家养老服务工作的管理和监督", []⟩
theorem rule_794d13e6434f_29 (x : Record) :
    review check_794d13e6434f_29 x = .missing ↔ gap check_794d13e6434f_29 x :=
  missing_iff check_794d13e6434f_29 x
example : tests check_794d13e6434f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第八条（节选）　市、区（县）人民政府应当组织有关部门开展戈壁生态环境保护宣传教育活动，提高全社会戈壁生态环境保护意识。
并列两项任务
-/
def check_5fe796f193c5_8 : Rule := ⟨"市、区（县）人民政府", "组织有关部门开展戈壁生态环境保护宣传教育活动", "提高全社会戈壁生态环境保护意识", []⟩
theorem rule_5fe796f193c5_8 (x : Record) :
    review check_5fe796f193c5_8 x = .missing ↔ gap check_5fe796f193c5_8 x :=
  missing_iff check_5fe796f193c5_8 x
example : tests check_5fe796f193c5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十一条（节选）　市、区（县）人民政府应当组织有关部门编制戈壁生态环境保护规划，明确戈壁生态环境保护和修复的范围、目标任务和保障措施等。
并列两项任务
-/
def check_5fe796f193c5_11 : Rule := ⟨"市、区（县）人民政府", "组织有关部门编制戈壁生态环境保护规划", "明确戈壁生态环境保护和修复的范围、目标任务和保障措施等", []⟩
theorem rule_5fe796f193c5_11 (x : Record) :
    review check_5fe796f193c5_11 x = .missing ↔ gap check_5fe796f193c5_11 x :=
  missing_iff check_5fe796f193c5_11 x
example : tests check_5fe796f193c5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十三条（节选）　市、区（县）人民政府应当编制哈密东天山生态恢复与保护规划，明确具体措施、目标，并组织实施。
并列三项任务
-/
def check_e74a124d20f1_13 : Rule := ⟨"市、区（县）人民政府", "编制哈密东天山生态恢复与保护规划", "明确具体措施、目标", ["并组织实施"]⟩
theorem rule_e74a124d20f1_13 (x : Record) :
    review check_e74a124d20f1_13 x = .missing ↔ gap check_e74a124d20f1_13 x :=
  missing_iff check_e74a124d20f1_13 x
example : tests check_e74a124d20f1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十七条（节选）　市、区（县）人民政府应当组织有关行政部门编制河道（湖泊）岸线管理利用规划，划定河湖管理保护范围，保护河湖水域岸线生态功能。
并列三项任务
-/
def check_e74a124d20f1_17 : Rule := ⟨"市、区（县）人民政府", "组织有关行政部门编制河道（湖泊）岸线管理利用规划", "划定河湖管理保护范围", ["保护河湖水域岸线生态功能"]⟩
theorem rule_e74a124d20f1_17 (x : Record) :
    review check_e74a124d20f1_17 x = .missing ↔ gap check_e74a124d20f1_17 x :=
  missing_iff check_e74a124d20f1_17 x
example : tests check_e74a124d20f1_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第十六条（节选）　市、区（县）交通运输、电力、通信等部门和单位应当加强百里风区公路沿线基础设施的防护加固，制定专项防护方案，提高基础设施抗灾能力。
并列三项任务
-/
def check_e9ba955037ec_16 : Rule := ⟨"市、区（县）交通运输、电力、通信等部门和单位", "加强百里风区公路沿线基础设施的防护加固", "制定专项防护方案", ["提高基础设施抗灾能力"]⟩
theorem rule_e9ba955037ec_16 (x : Record) :
    review check_e9ba955037ec_16 x = .missing ↔ gap check_e9ba955037ec_16 x :=
  missing_iff check_e9ba955037ec_16 x
example : tests check_e9ba955037ec_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十三条（节选）　市、区（县）人民政府及有关政务服务部门应当建立免申即享政策清单，推动惠企政策、惠民政策、人才政策、招商政策、金融服务政策等免申即享。
并列两项任务
-/
def check_b0f68332bc60_23 : Rule := ⟨"市、区（县）人民政府及有关政务服务部门", "建立免申即享政策清单", "推动惠企政策、惠民政策、人才政策、招商政策、金融服务政策等免申即享", []⟩
theorem rule_b0f68332bc60_23 (x : Record) :
    review check_b0f68332bc60_23 x = .missing ↔ gap check_b0f68332bc60_23 x :=
  missing_iff check_b0f68332bc60_23 x
example : tests check_b0f68332bc60_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十七条（节选）　市、区（县）人民政府及有关政务服务部门应当加强社会信用体系建设，推动信用服务实体经济发展，优化信用基础设施建设，加强信用信息整合共享，拓展信用信息和报告应用。
并列五项任务
-/
def check_b0f68332bc60_27 : Rule := ⟨"市、区（县）人民政府及有关政务服务部门", "加强社会信用体系建设", "推动信用服务实体经济发展", ["优化信用基础设施建设", "加强信用信息整合共享", "拓展信用信息和报告应用"]⟩
theorem rule_b0f68332bc60_27 (x : Record) :
    review check_b0f68332bc60_27 x = .missing ↔ gap check_b0f68332bc60_27 x :=
  missing_iff check_b0f68332bc60_27 x
example : tests check_b0f68332bc60_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十二条（节选）　市、伊州区人民政府应当组织相关部门建立生态补水协调机制，保障湿地公园生态用水需求。
并列两项任务
-/
def check_593cb5228a2f_12 : Rule := ⟨"市、伊州区人民政府", "组织相关部门建立生态补水协调机制", "保障湿地公园生态用水需求", []⟩
theorem rule_593cb5228a2f_12 (x : Record) :
    review check_593cb5228a2f_12 x = .missing ↔ gap check_593cb5228a2f_12 x :=
  missing_iff check_593cb5228a2f_12 x
example : tests check_593cb5228a2f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
