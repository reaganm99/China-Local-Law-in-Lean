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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十七条（节选）　业主或者物业使用人未签订装饰装修服务协议或者违反有关规定以及装饰装修服务协议的，物业服务企业应当及时劝阻；
分句条件义务
-/
def check_d7f796a17a9e_57 : Branch := ⟨.d, "业主或者物业使用人未签订装饰装修服务协议或者违反有关规定以及装饰装修服务协议的", "物业服务企业", "及时劝阻", ""⟩
theorem rule_d7f796a17a9e_57 (e) :
    evaluate check_d7f796a17a9e_57 e = .opposed ↔ Violated check_d7f796a17a9e_57 e :=
  conflict_iff _ _
example : tests check_d7f796a17a9e_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十条（节选）　业主委员会自行管理的，应当接受居（村）民委员会的监管，不得以任何个人或者其他组织名义开设账户。
条件下的义务与禁止
-/
def check_d7f796a17a9e_60 : Branch := ⟨.db, "业主委员会自行管理的", "", "接受居（村）民委员会的监管", "以任何个人或者其他组织名义开设账户"⟩
theorem rule_d7f796a17a9e_60 (e) :
    evaluate check_d7f796a17a9e_60 e = .opposed ↔ Violated check_d7f796a17a9e_60 e :=
  conflict_iff _ _
example : tests check_d7f796a17a9e_60 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十一条（节选）　房屋未交存住宅专项维修资金或者住宅专项维修资金余额不足的，业主应当按照各自专有部分占建筑物总面积的比例分摊；
分句条件义务
-/
def check_d7f796a17a9e_61 : Branch := ⟨.d, "房屋未交存住宅专项维修资金或者住宅专项维修资金余额不足的", "业主", "按照各自专有部分占建筑物总面积的比例分摊", ""⟩
theorem rule_d7f796a17a9e_61 (e) :
    evaluate check_d7f796a17a9e_61 e = .opposed ↔ Violated check_d7f796a17a9e_61 e :=
  conflict_iff _ _
example : tests check_d7f796a17a9e_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十五条（节选）　发生突发事件时，街道办镇政府应当按照响应等级组织落实市、县级市（区）的应急措施，指导、督促物业服务企业配合居（村）民委员会开展工作。
分句条件义务
-/
def check_d7f796a17a9e_75 : Branch := ⟨.d, "发生突发事件时", "街道办镇政府", "按照响应等级组织落实市、县级市（区）的应急措施，指导、督促物业服务企业配合居（村）民委员会开展工作", ""⟩
theorem rule_d7f796a17a9e_75 (e) :
    evaluate check_d7f796a17a9e_75 e = .opposed ↔ Violated check_d7f796a17a9e_75 e :=
  conflict_iff _ _
example : tests check_d7f796a17a9e_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第八条（节选）　新建居住区或者旧城改造时，应当按照农贸市场规划配套建设农贸市场，并明确农贸市场的用地位置和面积。
条件下的两项义务
-/
def check_2b7ce37ec522_8 : Branch := ⟨.dd, "新建居住区或者旧城改造时", "", "按照农贸市场规划配套建设农贸市场", "明确农贸市场的用地位置和面积"⟩
theorem rule_2b7ce37ec522_8 (e) :
    evaluate check_2b7ce37ec522_8 e = .opposed ↔ Violated check_2b7ce37ec522_8 e :=
  conflict_iff _ _
example : tests check_2b7ce37ec522_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第十条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_a006f5967c82_10 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_a006f5967c82_10 (e) :
    evaluate check_a006f5967c82_10 e = .opposed ↔ Violated check_a006f5967c82_10 e :=
  conflict_iff _ _
example : tests check_a006f5967c82_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第十三条（节选）　南朝陵墓石刻有使用人的，使用人应当科学合理使用，并依法修缮、保养。
条件下的两项义务
-/
def check_c90b427a2c0c_13 : Branch := ⟨.dd, "南朝陵墓石刻有使用人的", "使用人", "科学合理使用", "依法修缮、保养"⟩
theorem rule_c90b427a2c0c_13 (e) :
    evaluate check_c90b427a2c0c_13 e = .opposed ↔ Violated check_c90b427a2c0c_13 e :=
  conflict_iff _ _
example : tests check_c90b427a2c0c_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第十条（节选）　相关部门不得要求网格员办理或者协助办理超出网格事项清单范围的事项，不得改变已确定的办理方式。
两项禁止
-/
def check_93acef6c4369_10 : Branch := ⟨.bb, "", "相关部门", "要求网格员办理或者协助办理超出网格事项清单范围的事项", "改变已确定的办理方式"⟩
theorem rule_93acef6c4369_10 (e) :
    evaluate check_93acef6c4369_10 e = .opposed ↔ Violated check_93acef6c4369_10 e :=
  conflict_iff _ _
example : tests check_93acef6c4369_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十七条（节选）　生态环境部门和其他负有工业固体废物污染环境防治监督管理职责的部门在行政执法过程中发现违法行为涉嫌犯罪的，应当及时向公安机关移送案件，并将相关情况同步通报人民检察院。
条件下的两项义务
-/
def check_422cbb0e73f5_17 : Branch := ⟨.dd, "生态环境部门和其他负有工业固体废物污染环境防治监督管理职责的部门在行政执法过程中发现违法行为涉嫌犯罪的", "", "及时向公安机关移送案件", "将相关情况同步通报人民检察院"⟩
theorem rule_422cbb0e73f5_17 (e) :
    evaluate check_422cbb0e73f5_17 e = .opposed ↔ Violated check_422cbb0e73f5_17 e :=
  conflict_iff _ _
example : tests check_422cbb0e73f5_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十二条（节选）　房屋使用人应当合理使用房屋，不得从事影响房屋安全的活动；
义务与禁止
-/
def check_c5fafa6f8ab2_12 : Branch := ⟨.db, "", "房屋使用人", "合理使用房屋", "从事影响房屋安全的活动"⟩
theorem rule_c5fafa6f8ab2_12 (e) :
    evaluate check_c5fafa6f8ab2_12 e = .opposed ↔ Violated check_c5fafa6f8ab2_12 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十四条（节选）　劝阻、制止无效的，应当及时向县级市（区）住房和城乡建设等部门报告；
分句条件义务
-/
def check_c5fafa6f8ab2_14 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向县级市（区）住房和城乡建设等部门报告", ""⟩
theorem rule_c5fafa6f8ab2_14 (e) :
    evaluate check_c5fafa6f8ab2_14 e = .opposed ↔ Violated check_c5fafa6f8ab2_14 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十六条（节选）　建筑幕墙存在破损、脱落等安全隐患的，房屋安全责任人应当采取相应防护措施；
分句条件义务
-/
def check_c5fafa6f8ab2_16 : Branch := ⟨.d, "建筑幕墙存在破损、脱落等安全隐患的", "房屋安全责任人", "采取相应防护措施", ""⟩
theorem rule_c5fafa6f8ab2_16 (e) :
    evaluate check_c5fafa6f8ab2_16 e = .opposed ↔ Violated check_c5fafa6f8ab2_16 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十三条（节选）　无设计方案的，不得施工。
分句条件禁止
-/
def check_c5fafa6f8ab2_23 : Branch := ⟨.b, "无设计方案的", "", "施工", ""⟩
theorem rule_c5fafa6f8ab2_23 (e) :
    evaluate check_c5fafa6f8ab2_23 e = .opposed ↔ Violated check_c5fafa6f8ab2_23 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十九条（节选）　经鉴定属于危险房屋的，房屋安全鉴定单位应当在作出房屋安全鉴定报告后立即将鉴定报告提交鉴定委托人，并在二十四小时内报送房屋所在地的县级市（区）住房和城乡建设部门。
条件下的两项义务
-/
def check_c5fafa6f8ab2_29 : Branch := ⟨.dd, "经鉴定属于危险房屋的", "房屋安全鉴定单位", "在作出房屋安全鉴定报告后立即将鉴定报告提交鉴定委托人", "在二十四小时内报送房屋所在地的县级市（区）住房和城乡建设部门"⟩
theorem rule_c5fafa6f8ab2_29 (e) :
    evaluate check_c5fafa6f8ab2_29 e = .opposed ↔ Violated check_c5fafa6f8ab2_29 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十四条（节选）　农村自建房屋用于经营活动的，应当符合相关安全要求；
分句条件义务
-/
def check_c5fafa6f8ab2_44 : Branch := ⟨.d, "农村自建房屋用于经营活动的", "", "符合相关安全要求", ""⟩
theorem rule_c5fafa6f8ab2_44 (e) :
    evaluate check_c5fafa6f8ab2_44 e = .opposed ↔ Violated check_c5fafa6f8ab2_44 e :=
  conflict_iff _ _
example : tests check_c5fafa6f8ab2_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第十四条（节选）　不具备绿化条件的，应当采取透水铺装或者遮盖等防尘措施。
分句条件义务
-/
def check_1e7b3b9168d1_14 : Branch := ⟨.d, "不具备绿化条件的", "", "采取透水铺装或者遮盖等防尘措施", ""⟩
theorem rule_1e7b3b9168d1_14 (e) :
    evaluate check_1e7b3b9168d1_14 e = .opposed ↔ Violated check_1e7b3b9168d1_14 e :=
  conflict_iff _ _
example : tests check_1e7b3b9168d1_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7
原文节选
第八条（节选）　由单位内设机构整理归档的，应当于每年6月30日前向单位档案机构或者档案工作人员移交上一年度档案。
分句条件义务
-/
def check_4b1b80d56c97_8 : Branch := ⟨.d, "由单位内设机构整理归档的", "", "于每年6月30日前向单位档案机构或者档案工作人员移交上一年度档案", ""⟩
theorem rule_4b1b80d56c97_8 (e) :
    evaluate check_4b1b80d56c97_8 e = .opposed ↔ Violated check_4b1b80d56c97_8 e :=
  conflict_iff _ _
example : tests check_4b1b80d56c97_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十三条（节选）　利用天然水源作为消防水源的，应当建设取水码头等便于消防车和水泵取水的设施，并设置醒目标志。
条件下的两项义务
-/
def check_5f98bc38da1f_13 : Branch := ⟨.dd, "利用天然水源作为消防水源的", "", "建设取水码头等便于消防车和水泵取水的设施", "设置醒目标志"⟩
theorem rule_5f98bc38da1f_13 (e) :
    evaluate check_5f98bc38da1f_13 e = .opposed ↔ Violated check_5f98bc38da1f_13 e :=
  conflict_iff _ _
example : tests check_5f98bc38da1f_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十五条（节选）　因城乡建设确需拆除或者迁移公共消防设施的，建设单位应当依法办理许可，并报消防救援部门备案。
条件下的两项义务
-/
def check_5f98bc38da1f_15 : Branch := ⟨.dd, "因城乡建设确需拆除或者迁移公共消防设施的", "建设单位", "依法办理许可", "报消防救援部门备案"⟩
theorem rule_5f98bc38da1f_15 (e) :
    evaluate check_5f98bc38da1f_15 e = .opposed ↔ Violated check_5f98bc38da1f_15 e :=
  conflict_iff _ _
example : tests check_5f98bc38da1f_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四十五条（节选）　镇人民政府、街道办事处在消防安全检查中发现火灾隐患或者消防违法行为的，应当督促改正；
分句条件义务
-/
def check_5f98bc38da1f_45 : Branch := ⟨.d, "镇人民政府、街道办事处在消防安全检查中发现火灾隐患或者消防违法行为的", "", "督促改正", ""⟩
theorem rule_5f98bc38da1f_45 (e) :
    evaluate check_5f98bc38da1f_45 e = .opposed ↔ Violated check_5f98bc38da1f_45 e :=
  conflict_iff _ _
example : tests check_5f98bc38da1f_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十九条（节选）　电梯有独立电表的，应当每年公布一次电费使用情况。
分句条件义务
-/
def check_e68a25aa4d11_19 : Branch := ⟨.d, "电梯有独立电表的", "", "每年公布一次电费使用情况", ""⟩
theorem rule_e68a25aa4d11_19 (e) :
    evaluate check_e68a25aa4d11_19 e = .opposed ↔ Violated check_e68a25aa4d11_19 e :=
  conflict_iff _ _
example : tests check_e68a25aa4d11_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第十条（节选）　已经建设的，应当按照三山南山风景区规划，逐步迁出。
分句条件义务
-/
def check_16454eef4f5d_10 : Branch := ⟨.d, "已经建设的", "", "按照三山南山风景区规划，逐步迁出", ""⟩
theorem rule_16454eef4f5d_10 (e) :
    evaluate check_16454eef4f5d_10 e = .opposed ↔ Violated check_16454eef4f5d_10 e :=
  conflict_iff _ _
example : tests check_16454eef4f5d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第十三条（节选）　任何单位和个人不得擅自取用三山南山风景区内的地表水或者地下水，不得占用、围圈、填埋、堵截三山南山风景区水体、水面。
两项禁止
-/
def check_16454eef4f5d_13 : Branch := ⟨.bb, "", "任何单位和个人", "擅自取用三山南山风景区内的地表水或者地下水", "占用、围圈、填埋、堵截三山南山风景区水体、水面"⟩
theorem rule_16454eef4f5d_13 (e) :
    evaluate check_16454eef4f5d_13 e = .opposed ↔ Violated check_16454eef4f5d_13 e :=
  conflict_iff _ _
example : tests check_16454eef4f5d_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十条（节选）　确需修改的，应当按照法定程序报市人民政府批准。
分句条件义务
-/
def check_6e25e1714a0c_10 : Branch := ⟨.d, "确需修改的", "", "按照法定程序报市人民政府批准", ""⟩
theorem rule_6e25e1714a0c_10 (e) :
    evaluate check_6e25e1714a0c_10 e = .opposed ↔ Violated check_6e25e1714a0c_10 e :=
  conflict_iff _ _
example : tests check_6e25e1714a0c_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第二十一条（节选）　开发、利用长江岸线资源的，应当符合市长江岸线保护规划，并依照法律、法规规定办理行政许可等手续。
条件下的两项义务
-/
def check_6e25e1714a0c_21 : Branch := ⟨.dd, "开发、利用长江岸线资源的", "", "符合市长江岸线保护规划", "依照法律、法规规定办理行政许可等手续"⟩
theorem rule_6e25e1714a0c_21 (e) :
    evaluate check_6e25e1714a0c_21 e = .opposed ↔ Violated check_6e25e1714a0c_21 e :=
  conflict_iff _ _
example : tests check_6e25e1714a0c_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
