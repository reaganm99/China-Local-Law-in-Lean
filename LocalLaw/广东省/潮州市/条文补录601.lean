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

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十七条（节选）　在凤凰山区域内林地上已种茶的，应当选择适当的伴生树种，并依照有关规定采取水土保持措施。
条件下的两项义务
-/
def check_fcdadaa00a97_17 : Branch := ⟨.dd, "在凤凰山区域内林地上已种茶的", "", "选择适当的伴生树种", "依照有关规定采取水土保持措施"⟩
theorem rule_fcdadaa00a97_17 (e) :
    evaluate check_fcdadaa00a97_17 e = .opposed ↔ Violated check_fcdadaa00a97_17 e :=
  conflict_iff _ _
example : tests check_fcdadaa00a97_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第二十一条（节选）　使用农业投入品时，应当及时回收农药、肥料的包装物和难降解的残留废弃物等。
分句条件义务
-/
def check_fcdadaa00a97_21 : Branch := ⟨.d, "使用农业投入品时", "", "及时回收农药、肥料的包装物和难降解的残留废弃物等", ""⟩
theorem rule_fcdadaa00a97_21 (e) :
    evaluate check_fcdadaa00a97_21 e = .opposed ↔ Violated check_fcdadaa00a97_21 e :=
  conflict_iff _ _
example : tests check_fcdadaa00a97_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十二条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_03071e0ac407_22 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_03071e0ac407_22 (e) :
    evaluate check_03071e0ac407_22 e = .opposed ↔ Violated check_03071e0ac407_22 e :=
  conflict_iff _ _
example : tests check_03071e0ac407_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三十七条（节选）　保护责任人不具备维护修缮能力的，市、县（区）人民政府应当采取措施进行保护。
分句条件义务
-/
def check_c36883064121_37 : Branch := ⟨.d, "保护责任人不具备维护修缮能力的", "市、县（区）人民政府", "采取措施进行保护", ""⟩
theorem rule_c36883064121_37 (e) :
    evaluate check_c36883064121_37 e = .opposed ↔ Violated check_c36883064121_37 e :=
  conflict_iff _ _
example : tests check_c36883064121_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十条（节选）　任何单位和个人应当尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员履行职责。
义务与禁止
-/
def check_33d3ab6c70fc_10 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生工作人员的劳动", "妨碍、阻挠市容和环境卫生工作人员履行职责"⟩
theorem rule_33d3ab6c70fc_10 (e) :
    evaluate check_33d3ab6c70fc_10 e = .opposed ↔ Violated check_33d3ab6c70fc_10 e :=
  conflict_iff _ _
example : tests check_33d3ab6c70fc_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第二十一条（节选）　任何单位和个人不得擅自在城市道路停车泊位设置障碍物，不得擅自施划或者铲除城市道路停车泊位标线。
两项禁止
-/
def check_33d3ab6c70fc_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在城市道路停车泊位设置障碍物", "擅自施划或者铲除城市道路停车泊位标线"⟩
theorem rule_33d3ab6c70fc_21 (e) :
    evaluate check_33d3ab6c70fc_21 e = .opposed ↔ Violated check_33d3ab6c70fc_21 e :=
  conflict_iff _ _
example : tests check_33d3ab6c70fc_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十九条（节选）　单位和个人应当将产生的装修垃圾投放到物业服务人或者村（居）民委员会的指定地点，不得随意倾倒、抛洒、堆放。
义务与禁止
-/
def check_33d3ab6c70fc_39 : Branch := ⟨.db, "", "单位和个人", "将产生的装修垃圾投放到物业服务人或者村（居）民委员会的指定地点", "随意倾倒、抛洒、堆放"⟩
theorem rule_33d3ab6c70fc_39 (e) :
    evaluate check_33d3ab6c70fc_39 e = .opposed ↔ Violated check_33d3ab6c70fc_39 e :=
  conflict_iff _ _
example : tests check_33d3ab6c70fc_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十六条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，且不得影响环境卫生。
条件下的义务与禁止
-/
def check_33d3ab6c70fc_46 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响环境卫生"⟩
theorem rule_33d3ab6c70fc_46 (e) :
    evaluate check_33d3ab6c70fc_46 e = .opposed ↔ Violated check_33d3ab6c70fc_46 e :=
  conflict_iff _ _
example : tests check_33d3ab6c70fc_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十四条（节选）　采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用。
条件下的两项义务
-/
def check_d550d5eb17b2_14 : Branch := ⟨.dd, "采用密闭输送设备作业的", "", "在装料、卸料处配备吸尘、喷淋等防尘设施", "保持防尘设施的正常使用"⟩
theorem rule_d550d5eb17b2_14 (e) :
    evaluate check_d550d5eb17b2_14 e = .opposed ↔ Violated check_d550d5eb17b2_14 e :=
  conflict_iff _ _
example : tests check_d550d5eb17b2_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第二十四条（节选）　生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门接到举报的，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_d550d5eb17b2_24 : Branch := ⟨.d, "生态环境主管部门和其他负有扬尘污染防治监督管理职责的部门接到举报的", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_d550d5eb17b2_24 (e) :
    evaluate check_d550d5eb17b2_24 e = .opposed ↔ Violated check_d550d5eb17b2_24 e :=
  conflict_iff _ _
example : tests check_d550d5eb17b2_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十七条（节选）　歪曲、贬损红色文化资源或者传播红色文化资源不良信息的，红色文化资源的管理机构或者保护责任人应当及时制止。
分句条件义务
-/
def check_c27a8ab3f674_37 : Branch := ⟨.d, "歪曲、贬损红色文化资源或者传播红色文化资源不良信息的", "红色文化资源的管理机构或者保护责任人", "及时制止", ""⟩
theorem rule_c27a8ab3f674_37 (e) :
    evaluate check_c27a8ab3f674_37 e = .opposed ↔ Violated check_c27a8ab3f674_37 e :=
  conflict_iff _ _
example : tests check_c27a8ab3f674_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十八条（节选）　企业事业单位和其他生产经营者在流域内其他区域新建、改建、扩建入河排污口的，应当报经有管辖权的水行政主管部门同意，并依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件。
条件下的两项义务
-/
def check_2c098f55f5e7_18 : Branch := ⟨.dd, "企业事业单位和其他生产经营者在流域内其他区域新建、改建、扩建入河排污口的", "", "报经有管辖权的水行政主管部门同意", "依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件"⟩
theorem rule_2c098f55f5e7_18 (e) :
    evaluate check_2c098f55f5e7_18 e = .opposed ↔ Violated check_2c098f55f5e7_18 e :=
  conflict_iff _ _
example : tests check_2c098f55f5e7_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者在流域内其他区域的江河、水库新建、改建、扩建排污口的，应当报经有管辖权的水行政主管部门同意，并依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件。
条件下的两项义务
-/
def check_e2c06bf84c40_23 : Branch := ⟨.dd, "企业事业单位和其他生产经营者在流域内其他区域的江河、水库新建、改建、扩建排污口的", "", "报经有管辖权的水行政主管部门同意", "依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件"⟩
theorem rule_e2c06bf84c40_23 (e) :
    evaluate check_e2c06bf84c40_23 e = .opposed ↔ Violated check_e2c06bf84c40_23 e :=
  conflict_iff _ _
example : tests check_e2c06bf84c40_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
