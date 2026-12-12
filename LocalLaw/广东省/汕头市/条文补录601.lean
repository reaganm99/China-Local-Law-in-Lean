import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第九条（节选）　市管理专利工作的部门委托区（县）管理专利工作的部门处理专利侵权纠纷的，应当明确委托权限，并向社会公布；
条件下的两项义务
-/
def check_6ee21cddb671_9 : Branch := ⟨.dd, "市管理专利工作的部门委托区（县）管理专利工作的部门处理专利侵权纠纷的", "", "明确委托权限", "向社会公布"⟩
theorem rule_6ee21cddb671_9 (e) :
    evaluate check_6ee21cddb671_9 e = .opposed ↔ Violated check_6ee21cddb671_9 e :=
  conflict_iff _ _
example : tests check_6ee21cddb671_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十三条（节选）　当事人就专利权受到侵犯向人民法院起诉并被受理的，管理专利工作的部门应当终止处理。
分句条件义务
-/
def check_6ee21cddb671_13 : Branch := ⟨.d, "当事人就专利权受到侵犯向人民法院起诉并被受理的", "管理专利工作的部门", "终止处理", ""⟩
theorem rule_6ee21cddb671_13 (e) :
    evaluate check_6ee21cddb671_13 e = .opposed ↔ Violated check_6ee21cddb671_13 e :=
  conflict_iff _ _
example : tests check_6ee21cddb671_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十四条（节选）　管理专利工作的部门经审理认定当事人的行为不构成侵犯专利权的，应当作出不侵权认定；
分句条件义务
-/
def check_6ee21cddb671_14 : Branch := ⟨.d, "管理专利工作的部门经审理认定当事人的行为不构成侵犯专利权的", "", "作出不侵权认定", ""⟩
theorem rule_6ee21cddb671_14 (e) :
    evaluate check_6ee21cddb671_14 e = .opposed ↔ Violated check_6ee21cddb671_14 e :=
  conflict_iff _ _
example : tests check_6ee21cddb671_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第十六条（节选）　广告主未提供的，不得设计、制作、发布广告。
分句条件禁止
-/
def check_6ee21cddb671_16 : Branch := ⟨.b, "广告主未提供的", "", "设计、制作、发布广告", ""⟩
theorem rule_6ee21cddb671_16 (e) :
    evaluate check_6ee21cddb671_16 e = .opposed ↔ Violated check_6ee21cddb671_16 e :=
  conflict_iff _ _
example : tests check_6ee21cddb671_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十四条（节选）　推荐、认定、考核和复查工业龙头企业、技术创新中心以及其他反映创新能力荣誉称号的，应当把是否拥有自主专利、是否制定并实施专利保护制度作为主要条件之一；
分句条件义务
-/
def check_6ee21cddb671_24 : Branch := ⟨.d, "推荐、认定、考核和复查工业龙头企业、技术创新中心以及其他反映创新能力荣誉称号的", "", "把是否拥有自主专利、是否制定并实施专利保护制度作为主要条件之一", ""⟩
theorem rule_6ee21cddb671_24 (e) :
    evaluate check_6ee21cddb671_24 e = .opposed ↔ Violated check_6ee21cddb671_24 e :=
  conflict_iff _ _
example : tests check_6ee21cddb671_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十二条（节选）　听证会开始前，听证机构工作人员应当查明陈述人是否到会，并宣布听证会规则和会场纪律。
条件下的两项义务
-/
def check_273e78f1c4f8_22 : Branch := ⟨.dd, "听证会开始前", "听证机构工作人员", "查明陈述人是否到会", "宣布听证会规则和会场纪律"⟩
theorem rule_273e78f1c4f8_22 (e) :
    evaluate check_273e78f1c4f8_22 e = .opposed ↔ Violated check_273e78f1c4f8_22 e :=
  conflict_iff _ _
example : tests check_273e78f1c4f8_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十条（节选）　常务委员会听取和审议专项工作报告前，专门委员会、常务委员会工作机构应当将各方面对该项工作的意见汇总，交由市人民政府、市监察委员会、市中级人民法院、市人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_bc010170df86_30 : Branch := ⟨.d, "常务委员会听取和审议专项工作报告前", "专门委员会、常务委员会工作机构", "将各方面对该项工作的意见汇总，交由市人民政府、市监察委员会、市中级人民法院、市人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_bc010170df86_30 (e) :
    evaluate check_bc010170df86_30 e = .opposed ↔ Violated check_bc010170df86_30 e :=
  conflict_iff _ _
example : tests check_bc010170df86_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十条（节选）　质询案以口头答复的，应当由受质询机关负责人到会答复；
分句条件义务
-/
def check_bc010170df86_40 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关负责人到会答复", ""⟩
theorem rule_bc010170df86_40 (e) :
    evaluate check_bc010170df86_40 e = .opposed ↔ Violated check_bc010170df86_40 e :=
  conflict_iff _ _
example : tests check_bc010170df86_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十四条（节选）　警车、消防车、工程抢险车、救护车等机动车辆夜间在市区执行紧急任务时，应当使用回转式标志灯具，不得使用警报器。
条件下的义务与禁止
-/
def check_5c10fbd45c80_14 : Branch := ⟨.db, "警车、消防车、工程抢险车、救护车等机动车辆夜间在市区执行紧急任务时", "", "使用回转式标志灯具", "使用警报器"⟩
theorem rule_5c10fbd45c80_14 (e) :
    evaluate check_5c10fbd45c80_14 e = .opposed ↔ Violated check_5c10fbd45c80_14 e :=
  conflict_iff _ _
example : tests check_5c10fbd45c80_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十八条（节选）　居民使用家用电器、机械设备、娱乐器材或者进行娱乐及其他活动时，应当控制音量和采取有效措施降低噪声，不得对相邻各方造成噪声污染。
条件下的义务与禁止
-/
def check_5c10fbd45c80_18 : Branch := ⟨.db, "居民使用家用电器、机械设备、娱乐器材或者进行娱乐及其他活动时", "", "控制音量和采取有效措施降低噪声", "对相邻各方造成噪声污染"⟩
theorem rule_5c10fbd45c80_18 (e) :
    evaluate check_5c10fbd45c80_18 e = .opposed ↔ Violated check_5c10fbd45c80_18 e :=
  conflict_iff _ _
example : tests check_5c10fbd45c80_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第七条（节选）　制定重大决策涉及供水工作的，应当听取供水行业协会的意见。
分句条件义务
-/
def check_1483ca679844_7 : Branch := ⟨.d, "制定重大决策涉及供水工作的", "", "听取供水行业协会的意见", ""⟩
theorem rule_1483ca679844_7 (e) :
    evaluate check_1483ca679844_7 e = .opposed ↔ Violated check_1483ca679844_7 e :=
  conflict_iff _ _
example : tests check_1483ca679844_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十一条（节选）　城市供水设施竣工验收时，建设单位应当组织城市供水行政主管部门和相关单位参加验收；
分句条件义务
-/
def check_1483ca679844_11 : Branch := ⟨.d, "城市供水设施竣工验收时", "建设单位", "组织城市供水行政主管部门和相关单位参加验收", ""⟩
theorem rule_1483ca679844_11 (e) :
    evaluate check_1483ca679844_11 e = .opposed ↔ Violated check_1483ca679844_11 e :=
  conflict_iff _ _
example : tests check_1483ca679844_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第二十条（节选）　施工单位在施工中造成公共供水设施损坏的，应当立即通知供水企业修复，并承担修复费用和赔偿损失。
条件下的两项义务
-/
def check_1483ca679844_20 : Branch := ⟨.dd, "施工单位在施工中造成公共供水设施损坏的", "", "立即通知供水企业修复", "承担修复费用和赔偿损失"⟩
theorem rule_1483ca679844_20 (e) :
    evaluate check_1483ca679844_20 e = .opposed ↔ Violated check_1483ca679844_20 e :=
  conflict_iff _ _
example : tests check_1483ca679844_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第二十九条（节选）　确需停业、歇业的，应当经县级以上人民政府批准，并对用户的用水需求采取妥善处理措施。
条件下的两项义务
-/
def check_1483ca679844_29 : Branch := ⟨.dd, "确需停业、歇业的", "", "经县级以上人民政府批准", "对用户的用水需求采取妥善处理措施"⟩
theorem rule_1483ca679844_29 (e) :
    evaluate check_1483ca679844_29 e = .opposed ↔ Violated check_1483ca679844_29 e :=
  conflict_iff _ _
example : tests check_1483ca679844_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十一条（节选）　因发生自然灾害或者紧急事故等原因不能提前通知的，应当在抢修的同时通知受影响的用户，并报告城市供水行政主管部门。
条件下的两项义务
-/
def check_1483ca679844_31 : Branch := ⟨.dd, "因发生自然灾害或者紧急事故等原因不能提前通知的", "", "在抢修的同时通知受影响的用户", "报告城市供水行政主管部门"⟩
theorem rule_1483ca679844_31 (e) :
    evaluate check_1483ca679844_31 e = .opposed ↔ Violated check_1483ca679844_31 e :=
  conflict_iff _ _
example : tests check_1483ca679844_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四十四条（节选）　物业服务企业接受委托代收水费的，不得向业主收取额外费用。
分句条件禁止
-/
def check_1483ca679844_44 : Branch := ⟨.b, "物业服务企业接受委托代收水费的", "", "向业主收取额外费用", ""⟩
theorem rule_1483ca679844_44 (e) :
    evaluate check_1483ca679844_44 e = .opposed ↔ Violated check_1483ca679844_44 e :=
  conflict_iff _ _
example : tests check_1483ca679844_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第六十条（节选）　实行临时接管时，应当对供水企业的财产进行保护，并建立相应的财务管理制度。
条件下的两项义务
-/
def check_1483ca679844_60 : Branch := ⟨.dd, "实行临时接管时", "", "对供水企业的财产进行保护", "建立相应的财务管理制度"⟩
theorem rule_1483ca679844_60 (e) :
    evaluate check_1483ca679844_60 e = .opposed ↔ Violated check_1483ca679844_60 e :=
  conflict_iff _ _
example : tests check_1483ca679844_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第七条（节选）　任何单位和个人应当尊重环卫工人的劳动，不得妨碍、阻挠环卫工人履行职责。
义务与禁止
-/
def check_e05c9160648f_7 : Branch := ⟨.db, "", "任何单位和个人", "尊重环卫工人的劳动", "妨碍、阻挠环卫工人履行职责"⟩
theorem rule_e05c9160648f_7 (e) :
    evaluate check_e05c9160648f_7 e = .opposed ↔ Violated check_e05c9160648f_7 e :=
  conflict_iff _ _
example : tests check_e05c9160648f_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十三条（节选）　捐赠工程项目的，各级人民政府及其职能部门应当给予支持和优惠。
分句条件义务
-/
def check_807c81afc841_13 : Branch := ⟨.d, "捐赠工程项目的", "各级人民政府及其职能部门", "给予支持和优惠", ""⟩
theorem rule_807c81afc841_13 (e) :
    evaluate check_807c81afc841_13 e = .opposed ↔ Violated check_807c81afc841_13 e :=
  conflict_iff _ _
example : tests check_807c81afc841_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第八条（节选）　不许可的，应当书面向申请人说明理由。
分句条件义务
-/
def check_cd6c3d1270a5_8 : Branch := ⟨.d, "不许可的", "", "书面向申请人说明理由", ""⟩
theorem rule_cd6c3d1270a5_8 (e) :
    evaluate check_cd6c3d1270a5_8 e = .opposed ↔ Violated check_cd6c3d1270a5_8 e :=
  conflict_iff _ _
example : tests check_cd6c3d1270a5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第九条（节选）　市政设施管理行政主管部门、城市管理行政执法部门或者其他行政管理部门的工作人员实施执法检查或者行政处罚时，应当有两人以上同时进行，并向当事人出示执法证件。
条件下的两项义务
-/
def check_cd6c3d1270a5_9 : Branch := ⟨.dd, "市政设施管理行政主管部门、城市管理行政执法部门或者其他行政管理部门的工作人员实施执法检查或者行政处罚时", "", "有两人以上同时进行", "向当事人出示执法证件"⟩
theorem rule_cd6c3d1270a5_9 (e) :
    evaluate check_cd6c3d1270a5_9 e = .opposed ↔ Violated check_cd6c3d1270a5_9 e :=
  conflict_iff _ _
example : tests check_cd6c3d1270a5_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十三条（节选）　出现破损、移位或者丢失时，有关产权人或者使用管理人应当及时修复、正位或者补缺。
分句条件义务
-/
def check_cd6c3d1270a5_13 : Branch := ⟨.d, "出现破损、移位或者丢失时", "有关产权人或者使用管理人", "及时修复、正位或者补缺", ""⟩
theorem rule_cd6c3d1270a5_13 (e) :
    evaluate check_cd6c3d1270a5_13 e = .opposed ↔ Violated check_cd6c3d1270a5_13 e :=
  conflict_iff _ _
example : tests check_cd6c3d1270a5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十四条（节选）　验收不合格或者未经竣工验收合格备案的，不得交付使用。
分句条件禁止
-/
def check_cd6c3d1270a5_14 : Branch := ⟨.b, "验收不合格或者未经竣工验收合格备案的", "", "交付使用", ""⟩
theorem rule_cd6c3d1270a5_14 (e) :
    evaluate check_cd6c3d1270a5_14 e = .opposed ↔ Violated check_cd6c3d1270a5_14 e :=
  conflict_iff _ _
example : tests check_cd6c3d1270a5_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十条（节选）　丧事承办人擅自将遗体运出院外的，医疗卫生机构应当及时劝阻并报告民政部门。
分句条件义务
-/
def check_f739e30f605d_10 : Branch := ⟨.d, "丧事承办人擅自将遗体运出院外的", "医疗卫生机构", "及时劝阻并报告民政部门", ""⟩
theorem rule_f739e30f605d_10 (e) :
    evaluate check_f739e30f605d_10 e = .opposed ↔ Violated check_f739e30f605d_10 e :=
  conflict_iff _ _
example : tests check_f739e30f605d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十二条（节选）　确需调整的，应当征求电力行政主管部门意见，并依法办理规划调整手续；
条件下的两项义务
-/
def check_efe8b96558f0_12 : Branch := ⟨.dd, "确需调整的", "", "征求电力行政主管部门意见", "依法办理规划调整手续"⟩
theorem rule_efe8b96558f0_12 (e) :
    evaluate check_efe8b96558f0_12 e = .opposed ↔ Violated check_efe8b96558f0_12 e :=
  conflict_iff _ _
example : tests check_efe8b96558f0_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十三条（节选）　因电力设施建设需要占用林地、砍伐树木的，电力设施建设单位应当依法办理相应手续，并与相关权利人达成补偿协议。
条件下的两项义务
-/
def check_efe8b96558f0_23 : Branch := ⟨.dd, "因电力设施建设需要占用林地、砍伐树木的", "电力设施建设单位", "依法办理相应手续", "与相关权利人达成补偿协议"⟩
theorem rule_efe8b96558f0_23 (e) :
    evaluate check_efe8b96558f0_23 e = .opposed ↔ Violated check_efe8b96558f0_23 e :=
  conflict_iff _ _
example : tests check_efe8b96558f0_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第四十七条（节选）　海上作业者从事海上作业前，应当了解作业海区海底电缆管道的铺设情况；
分句条件义务
-/
def check_efe8b96558f0_47 : Branch := ⟨.d, "海上作业者从事海上作业前", "", "了解作业海区海底电缆管道的铺设情况", ""⟩
theorem rule_efe8b96558f0_47 (e) :
    evaluate check_efe8b96558f0_47 e = .opposed ↔ Violated check_efe8b96558f0_47 e :=
  conflict_iff _ _
example : tests check_efe8b96558f0_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十三条（节选）　造成其他单位损失或者公民人身财产损失的，责任人应当依法承担民事赔偿责任。
分句条件义务
-/
def check_efe8b96558f0_53 : Branch := ⟨.d, "造成其他单位损失或者公民人身财产损失的", "责任人", "依法承担民事赔偿责任", ""⟩
theorem rule_efe8b96558f0_53 (e) :
    evaluate check_efe8b96558f0_53 e = .opposed ↔ Violated check_efe8b96558f0_53 e :=
  conflict_iff _ _
example : tests check_efe8b96558f0_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5
原文节选
第五条（节选）　对不听劝阻的，应当向公安部门报告。
分句条件义务
-/
def check_e5b85123e41a_5 : Branch := ⟨.d, "对不听劝阻的", "", "向公安部门报告", ""⟩
theorem rule_e5b85123e41a_5 (e) :
    evaluate check_e5b85123e41a_5 e = .opposed ↔ Violated check_e5b85123e41a_5 e :=
  conflict_iff _ _
example : tests check_e5b85123e41a_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十四条（节选）　未按年度立法计划规定的时间提出法规案的，应当向常务委员会或者主任会议书面报告，说明情况和原因。
分句条件义务
-/
def check_93fd6904b1ab_14 : Branch := ⟨.d, "未按年度立法计划规定的时间提出法规案的", "", "向常务委员会或者主任会议书面报告，说明情况和原因", ""⟩
theorem rule_93fd6904b1ab_14 (e) :
    evaluate check_93fd6904b1ab_14 e = .opposed ↔ Violated check_93fd6904b1ab_14 e :=
  conflict_iff _ _
example : tests check_93fd6904b1ab_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十一条（节选）　未依法领取污水排入排水管网许可证的，不得直接向生活污水管网与处理系统排放工业废水；
分句条件禁止
-/
def check_1a86ba00de2b_21 : Branch := ⟨.b, "未依法领取污水排入排水管网许可证的", "", "直接向生活污水管网与处理系统排放工业废水", ""⟩
theorem rule_1a86ba00de2b_21 (e) :
    evaluate check_1a86ba00de2b_21 e = .opposed ↔ Violated check_1a86ba00de2b_21 e :=
  conflict_iff _ _
example : tests check_1a86ba00de2b_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第九条（节选）　行政执法机关设立行政执法队伍的，应当依法报请市人民政府审批并予以公告；
分句条件义务
-/
def check_b08768e9fe3f_9 : Branch := ⟨.d, "行政执法机关设立行政执法队伍的", "", "依法报请市人民政府审批并予以公告", ""⟩
theorem rule_b08768e9fe3f_9 (e) :
    evaluate check_b08768e9fe3f_9 e = .opposed ↔ Violated check_b08768e9fe3f_9 e :=
  conflict_iff _ _
example : tests check_b08768e9fe3f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第十九条（节选）　雷电灾害发生后，气象主管机构应当立即组织防雷专业技术人员开展雷电灾害调查，并及时作出鉴定报告。
条件下的两项义务
-/
def check_07793d49dbc8_19 : Branch := ⟨.dd, "雷电灾害发生后", "气象主管机构", "立即组织防雷专业技术人员开展雷电灾害调查", "及时作出鉴定报告"⟩
theorem rule_07793d49dbc8_19 (e) :
    evaluate check_07793d49dbc8_19 e = .opposed ↔ Violated check_07793d49dbc8_19 e :=
  conflict_iff _ _
example : tests check_07793d49dbc8_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十八条（节选）　侵占、私分或者挪用青年志愿服务事业经费或者青年志愿服务专项基金的，应当依法承担相应的法律责任；
分句条件义务
-/
def check_5c67d4ab7ea2_38 : Branch := ⟨.d, "侵占、私分或者挪用青年志愿服务事业经费或者青年志愿服务专项基金的", "", "依法承担相应的法律责任", ""⟩
theorem rule_5c67d4ab7ea2_38 (e) :
    evaluate check_5c67d4ab7ea2_38 e = .opposed ↔ Violated check_5c67d4ab7ea2_38 e :=
  conflict_iff _ _
example : tests check_5c67d4ab7ea2_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
