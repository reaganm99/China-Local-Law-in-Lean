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

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十六条（节选）　涉及多个行政管理部门权限的，应当征求相关部门的意见，并在向常务委员会提出地方性法规案前做好协调工作；
条件下的两项义务
-/
def check_36c6976a8d08_26 : Branch := ⟨.dd, "涉及多个行政管理部门权限的", "", "征求相关部门的意见", "在向常务委员会提出地方性法规案前做好协调工作"⟩
theorem rule_36c6976a8d08_26 (e) :
    evaluate check_36c6976a8d08_26 e = .opposed ↔ Violated check_36c6976a8d08_26 e :=
  conflict_iff _ _
example : tests check_36c6976a8d08_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十三条（节选）　会议期间因故不能继续列席的，应当向大会秘书长请假。
分句条件义务
-/
def check_212099df0f53_23 : Branch := ⟨.d, "会议期间因故不能继续列席的", "", "向大会秘书长请假", ""⟩
theorem rule_212099df0f53_23 (e) :
    evaluate check_212099df0f53_23 e = .opposed ↔ Violated check_212099df0f53_23 e :=
  conflict_iff _ _
example : tests check_212099df0f53_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十一条（节选）　用人单位尚未为职工建立住房公积金账户的，迁出单位应当到公积金管理中心为职工办理住房公积金托管手续。
分句条件义务
-/
def check_13fe8609b061_11 : Branch := ⟨.d, "用人单位尚未为职工建立住房公积金账户的", "迁出单位", "到公积金管理中心为职工办理住房公积金托管手续", ""⟩
theorem rule_13fe8609b061_11 (e) :
    evaluate check_13fe8609b061_11 e = .opposed ↔ Violated check_13fe8609b061_11 e :=
  conflict_iff _ _
example : tests check_13fe8609b061_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十六条（节选）　经营者为消费者提供体育健身、康复、娱乐和技术培训的，应当确保服务内容符合人身安全要求，并按照规定配备相应的医疗等专业技术人员。
条件下的两项义务
-/
def check_94c101192deb_16 : Branch := ⟨.dd, "经营者为消费者提供体育健身、康复、娱乐和技术培训的", "", "确保服务内容符合人身安全要求", "按照规定配备相应的医疗等专业技术人员"⟩
theorem rule_94c101192deb_16 (e) :
    evaluate check_94c101192deb_16 e = .opposed ↔ Violated check_94c101192deb_16 e :=
  conflict_iff _ _
example : tests check_94c101192deb_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十一条（节选）　建设工程开工前，建设或者施工单位应当向供热单位查询地下管网及其他有关供热设施情况；
分句条件义务
-/
def check_374104cb7bb5_11 : Branch := ⟨.d, "建设工程开工前", "建设或者施工单位", "向供热单位查询地下管网及其他有关供热设施情况", ""⟩
theorem rule_374104cb7bb5_11 (e) :
    evaluate check_374104cb7bb5_11 e = .opposed ↔ Violated check_374104cb7bb5_11 e :=
  conflict_iff _ _
example : tests check_374104cb7bb5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十三条（节选）　被拆迁房屋的用热系统已由供热单位进行分户改造的，应当依法给予供热单位补偿。
分句条件义务
-/
def check_374104cb7bb5_13 : Branch := ⟨.d, "被拆迁房屋的用热系统已由供热单位进行分户改造的", "", "依法给予供热单位补偿", ""⟩
theorem rule_374104cb7bb5_13 (e) :
    evaluate check_374104cb7bb5_13 e = .opposed ↔ Violated check_374104cb7bb5_13 e :=
  conflict_iff _ _
example : tests check_374104cb7bb5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十八条（节选）　对供热单位的供热设施实施应急接管的，应当听取被接管单位的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_374104cb7bb5_18 : Branch := ⟨.dd, "对供热单位的供热设施实施应急接管的", "", "听取被接管单位的陈述申辩", "在供热范围内公告"⟩
theorem rule_374104cb7bb5_18 (e) :
    evaluate check_374104cb7bb5_18 e = .opposed ↔ Violated check_374104cb7bb5_18 e :=
  conflict_iff _ _
example : tests check_374104cb7bb5_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十条（节选）　用户发生变更的，应当到供热单位办理更名手续；
分句条件义务
-/
def check_374104cb7bb5_20 : Branch := ⟨.d, "用户发生变更的", "", "到供热单位办理更名手续", ""⟩
theorem rule_374104cb7bb5_20 (e) :
    evaluate check_374104cb7bb5_20 e = .opposed ↔ Violated check_374104cb7bb5_20 e :=
  conflict_iff _ _
example : tests check_374104cb7bb5_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十二条（节选）　供热单位工作人员在抢修过程中造成用户财产损失的，供热单位应当承担相应赔偿责任；
分句条件义务
-/
def check_374104cb7bb5_32 : Branch := ⟨.d, "供热单位工作人员在抢修过程中造成用户财产损失的", "供热单位", "承担相应赔偿责任", ""⟩
theorem rule_374104cb7bb5_32 (e) :
    evaluate check_374104cb7bb5_32 e = .opposed ↔ Violated check_374104cb7bb5_32 e :=
  conflict_iff _ _
example : tests check_374104cb7bb5_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第十八条（节选）　城乡规划主管部门在组织编制控制性详细规划时，应当按照医疗卫生设施规划确定的用地要求，列明用地位置及规模。
分句条件义务
-/
def check_4aac768808f1_18 : Branch := ⟨.d, "城乡规划主管部门在组织编制控制性详细规划时", "", "按照医疗卫生设施规划确定的用地要求，列明用地位置及规模", ""⟩
theorem rule_4aac768808f1_18 (e) :
    evaluate check_4aac768808f1_18 e = .opposed ↔ Violated check_4aac768808f1_18 e :=
  conflict_iff _ _
example : tests check_4aac768808f1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十一条（节选）　需要实施手术、特殊检查、特殊治疗的，应当及时向患者具体说明医疗风险、替代医疗方案等情况，并取得其明确同意；
条件下的两项义务
-/
def check_f52d7f10f5c5_11 : Branch := ⟨.dd, "需要实施手术、特殊检查、特殊治疗的", "", "及时向患者具体说明医疗风险、替代医疗方案等情况", "取得其明确同意"⟩
theorem rule_f52d7f10f5c5_11 (e) :
    evaluate check_f52d7f10f5c5_11 e = .opposed ↔ Violated check_f52d7f10f5c5_11 e :=
  conflict_iff _ _
example : tests check_f52d7f10f5c5_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十六条（节选）　发生突发公共卫生事件时，医疗机构应当按照国家有关规定调整优化就医流程、加强就医指导、建立急危重症患者救治绿色通道，降低对患者正常就诊的不利影响。
分句条件义务
-/
def check_f52d7f10f5c5_16 : Branch := ⟨.d, "发生突发公共卫生事件时", "医疗机构", "按照国家有关规定调整优化就医流程、加强就医指导、建立急危重症患者救治绿色通道，降低对患者正常就诊的不利影响", ""⟩
theorem rule_f52d7f10f5c5_16 (e) :
    evaluate check_f52d7f10f5c5_16 e = .opposed ↔ Violated check_f52d7f10f5c5_16 e :=
  conflict_iff _ _
example : tests check_f52d7f10f5c5_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十五条（节选）　回访中发现有纠纷激化情形的，应当说服劝阻；
分句条件义务
-/
def check_f52d7f10f5c5_25 : Branch := ⟨.d, "回访中发现有纠纷激化情形的", "", "说服劝阻", ""⟩
theorem rule_f52d7f10f5c5_25 (e) :
    evaluate check_f52d7f10f5c5_25 e = .opposed ↔ Violated check_f52d7f10f5c5_25 e :=
  conflict_iff _ _
example : tests check_f52d7f10f5c5_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四十条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当符合保护规划、保护图则、技术规范以及质量标准要求，并依照相关法律、法规的规定进行审批。
条件下的两项义务
-/
def check_2028b2c6187d_40 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "符合保护规划、保护图则、技术规范以及质量标准要求", "依照相关法律、法规的规定进行审批"⟩
theorem rule_2028b2c6187d_40 (e) :
    evaluate check_2028b2c6187d_40 e = .opposed ↔ Violated check_2028b2c6187d_40 e :=
  conflict_iff _ _
example : tests check_2028b2c6187d_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四十一条（节选）　历史建筑有损毁危险的，区（市）县人民政府相关主管部门应当及时通知保护责任人按照相关规定履行维护和修缮义务；
分句条件义务
-/
def check_2028b2c6187d_41 : Branch := ⟨.d, "历史建筑有损毁危险的", "区（市）县人民政府相关主管部门", "及时通知保护责任人按照相关规定履行维护和修缮义务", ""⟩
theorem rule_2028b2c6187d_41 (e) :
    evaluate check_2028b2c6187d_41 e = .opposed ↔ Violated check_2028b2c6187d_41 e :=
  conflict_iff _ _
example : tests check_2028b2c6187d_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十三条（节选）　法律、法规规定需要取得相关许可的，应当依法取得许可证。
分句条件义务
-/
def check_a10de80f26eb_43 : Branch := ⟨.d, "法律、法规规定需要取得相关许可的", "", "依法取得许可证", ""⟩
theorem rule_a10de80f26eb_43 (e) :
    evaluate check_a10de80f26eb_43 e = .opposed ↔ Violated check_a10de80f26eb_43 e :=
  conflict_iff _ _
example : tests check_a10de80f26eb_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十一条（节选）　在城市道路上设置路灯、交通信号灯、电子监控设施以及线缆、标识等桩杆的，应当告知城市市容主管部门，并按照城市市容主管部门的要求统筹设置。
条件下的两项义务
-/
def check_9298c057eda6_11 : Branch := ⟨.dd, "在城市道路上设置路灯、交通信号灯、电子监控设施以及线缆、标识等桩杆的", "", "告知城市市容主管部门", "按照城市市容主管部门的要求统筹设置"⟩
theorem rule_9298c057eda6_11 (e) :
    evaluate check_9298c057eda6_11 e = .opposed ↔ Violated check_9298c057eda6_11 e :=
  conflict_iff _ _
example : tests check_9298c057eda6_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十九条（节选）　封闭阳台以及安装防盗窗（门）、空调外机、遮阳帐篷、太阳能等设施的，应当规范设置，并保证安全、保持整洁。
条件下的两项义务
-/
def check_9298c057eda6_19 : Branch := ⟨.dd, "封闭阳台以及安装防盗窗（门）、空调外机、遮阳帐篷、太阳能等设施的", "", "规范设置", "保证安全、保持整洁"⟩
theorem rule_9298c057eda6_19 (e) :
    evaluate check_9298c057eda6_19 e = .opposed ↔ Violated check_9298c057eda6_19 e :=
  conflict_iff _ _
example : tests check_9298c057eda6_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十四条（节选）　出现破损、污秽的，其所有人、管理人应当及时处理。
分句条件义务
-/
def check_9298c057eda6_24 : Branch := ⟨.d, "出现破损、污秽的", "其所有人、管理人", "及时处理", ""⟩
theorem rule_9298c057eda6_24 (e) :
    evaluate check_9298c057eda6_24 e = .opposed ↔ Violated check_9298c057eda6_24 e :=
  conflict_iff _ _
example : tests check_9298c057eda6_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_ab2ca66d99b5_10 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_ab2ca66d99b5_10 (e) :
    evaluate check_ab2ca66d99b5_10 e = .opposed ↔ Violated check_ab2ca66d99b5_10 e :=
  conflict_iff _ _
example : tests check_ab2ca66d99b5_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十八条（节选）　工程竣工时，应当将回填土分层夯实，及时清理余土废料；
分句条件义务
-/
def check_ab2ca66d99b5_28 : Branch := ⟨.d, "工程竣工时", "", "将回填土分层夯实，及时清理余土废料", ""⟩
theorem rule_ab2ca66d99b5_28 (e) :
    evaluate check_ab2ca66d99b5_28 e = .opposed ↔ Violated check_ab2ca66d99b5_28 e :=
  conflict_iff _ _
example : tests check_ab2ca66d99b5_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三十条（节选）　需要废弃的，应当及时清除，并按照标准修复城市道路设施；
条件下的两项义务
-/
def check_ab2ca66d99b5_30 : Branch := ⟨.dd, "需要废弃的", "", "及时清除", "按照标准修复城市道路设施"⟩
theorem rule_ab2ca66d99b5_30 (e) :
    evaluate check_ab2ca66d99b5_30 e = .opposed ↔ Violated check_ab2ca66d99b5_30 e :=
  conflict_iff _ _
example : tests check_ab2ca66d99b5_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三十二条（节选）　凡需跨越桥涵、隧道施工作业的，应当经城市市政设施管理机构同意，并应保证桥涵、隧道安全。
条件下的两项义务
-/
def check_ab2ca66d99b5_32 : Branch := ⟨.dd, "凡需跨越桥涵、隧道施工作业的", "", "经城市市政设施管理机构同意", "应保证桥涵、隧道安全"⟩
theorem rule_ab2ca66d99b5_32 (e) :
    evaluate check_ab2ca66d99b5_32 e = .opposed ↔ Violated check_ab2ca66d99b5_32 e :=
  conflict_iff _ _
example : tests check_ab2ca66d99b5_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十条（节选）　建设工程施工需要迁移、改建排水设施的，应当经城市市政设施管理机构同意；
分句条件义务
-/
def check_ab2ca66d99b5_40 : Branch := ⟨.d, "建设工程施工需要迁移、改建排水设施的", "", "经城市市政设施管理机构同意", ""⟩
theorem rule_ab2ca66d99b5_40 (e) :
    evaluate check_ab2ca66d99b5_40 e = .opposed ↔ Violated check_ab2ca66d99b5_40 e :=
  conflict_iff _ _
example : tests check_ab2ca66d99b5_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十条（节选）　降雪时或者发生台风、暴雨后，单位和个人应当按照市或者区（市）县人民政府的规定及时完成除雪或者清理垃圾等任务，保持环境整洁。
分句条件义务
-/
def check_48e1b85af5a7_20 : Branch := ⟨.d, "降雪时或者发生台风、暴雨后", "单位和个人", "按照市或者区（市）县人民政府的规定及时完成除雪或者清理垃圾等任务，保持环境整洁", ""⟩
theorem rule_48e1b85af5a7_20 (e) :
    evaluate check_48e1b85af5a7_20 e = .opposed ↔ Violated check_48e1b85af5a7_20 e :=
  conflict_iff _ _
example : tests check_48e1b85af5a7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十三条（节选）　建筑物、构筑物以及产生垃圾的设施、场所在投入使用前，其建设或者管理者应当就垃圾投放事项向所在地环境卫生主管部门申报，并按照确定的时间、地点和方式投放垃圾。
条件下的两项义务
-/
def check_48e1b85af5a7_23 : Branch := ⟨.dd, "建筑物、构筑物以及产生垃圾的设施、场所在投入使用前", "其建设或者管理者", "就垃圾投放事项向所在地环境卫生主管部门申报", "按照确定的时间、地点和方式投放垃圾"⟩
theorem rule_48e1b85af5a7_23 (e) :
    evaluate check_48e1b85af5a7_23 e = .opposed ↔ Violated check_48e1b85af5a7_23 e :=
  conflict_iff _ _
example : tests check_48e1b85af5a7_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十八条（节选）　确需关闭、闲置、拆除环境卫生设施或者改变其使用性质的，应当按照国家规定，依法取得所在地环境卫生主管部门的批准；
分句条件义务
-/
def check_48e1b85af5a7_38 : Branch := ⟨.d, "确需关闭、闲置、拆除环境卫生设施或者改变其使用性质的", "", "按照国家规定，依法取得所在地环境卫生主管部门的批准", ""⟩
theorem rule_48e1b85af5a7_38 (e) :
    evaluate check_48e1b85af5a7_38 e = .opposed ↔ Violated check_48e1b85af5a7_38 e :=
  conflict_iff _ _
example : tests check_48e1b85af5a7_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十七条（节选）　依照法律、法规和有关规定需要听证的，应当进行听证。
分句条件义务
-/
def check_48e1b85af5a7_47 : Branch := ⟨.d, "依照法律、法规和有关规定需要听证的", "", "进行听证", ""⟩
theorem rule_48e1b85af5a7_47 (e) :
    evaluate check_48e1b85af5a7_47 e = .opposed ↔ Violated check_48e1b85af5a7_47 e :=
  conflict_iff _ _
example : tests check_48e1b85af5a7_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十条（节选）　在城市规划区范围内经土地行政主管部门确定为闲置土地的，土地使用人应当按照临时绿化标准和要求在六个月内进行临时绿化，所需建设和养护费用由土地使用人承担。
分句条件义务
-/
def check_a3e1d093d421_10 : Branch := ⟨.d, "在城市规划区范围内经土地行政主管部门确定为闲置土地的", "土地使用人", "按照临时绿化标准和要求在六个月内进行临时绿化，所需建设和养护费用由土地使用人承担", ""⟩
theorem rule_a3e1d093d421_10 (e) :
    evaluate check_a3e1d093d421_10 e = .opposed ↔ Violated check_a3e1d093d421_10 e :=
  conflict_iff _ _
example : tests check_a3e1d093d421_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十一条（节选）　凡移植或者砍伐城市绿地内各种树木的，应当报区（市）县城市管理主管部门批准；
分句条件义务
-/
def check_a3e1d093d421_21 : Branch := ⟨.d, "凡移植或者砍伐城市绿地内各种树木的", "", "报区（市）县城市管理主管部门批准", ""⟩
theorem rule_a3e1d093d421_21 (e) :
    evaluate check_a3e1d093d421_21 e = .opposed ↔ Violated check_a3e1d093d421_21 e :=
  conflict_iff _ _
example : tests check_a3e1d093d421_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十二条（节选）　经批准砍伐树木的，应当按照规定缴纳树木砍伐补偿费，并按照砍伐树木的株数补植1至3倍的树木。
条件下的两项义务
-/
def check_a3e1d093d421_22 : Branch := ⟨.dd, "经批准砍伐树木的", "", "按照规定缴纳树木砍伐补偿费", "按照砍伐树木的株数补植1至3倍的树木"⟩
theorem rule_a3e1d093d421_22 (e) :
    evaluate check_a3e1d093d421_22 e = .opposed ↔ Violated check_a3e1d093d421_22 e :=
  conflict_iff _ _
example : tests check_a3e1d093d421_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十条（节选）　车用气瓶临近检验期限的，应当及时提醒；
分句条件义务
-/
def check_5f04f24adbbb_20 : Branch := ⟨.d, "车用气瓶临近检验期限的", "", "及时提醒", ""⟩
theorem rule_5f04f24adbbb_20 (e) :
    evaluate check_5f04f24adbbb_20 e = .opposed ↔ Violated check_5f04f24adbbb_20 e :=
  conflict_iff _ _
example : tests check_5f04f24adbbb_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十五条（节选）　管道和瓶装燃气经营者入户安全检查发现用气安全隐患的，应当下达安全隐患告知书，并指导燃气用户进行整改。
条件下的两项义务
-/
def check_5f04f24adbbb_25 : Branch := ⟨.dd, "管道和瓶装燃气经营者入户安全检查发现用气安全隐患的", "", "下达安全隐患告知书", "指导燃气用户进行整改"⟩
theorem rule_5f04f24adbbb_25 (e) :
    evaluate check_5f04f24adbbb_25 e = .opposed ↔ Violated check_5f04f24adbbb_25 e :=
  conflict_iff _ _
example : tests check_5f04f24adbbb_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第十三条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_a35407d43299_13 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_a35407d43299_13 (e) :
    evaluate check_a35407d43299_13 e = .opposed ↔ Violated check_a35407d43299_13 e :=
  conflict_iff _ _
example : tests check_a35407d43299_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十五条（节选）　涉及危险作业的，应当在作业前将可能存在的影响相互告知，制定安全风险防控措施。
分句条件义务
-/
def check_a35407d43299_25 : Branch := ⟨.d, "涉及危险作业的", "", "在作业前将可能存在的影响相互告知，制定安全风险防控措施", ""⟩
theorem rule_a35407d43299_25 (e) :
    evaluate check_a35407d43299_25 e = .opposed ↔ Violated check_a35407d43299_25 e :=
  conflict_iff _ _
example : tests check_a35407d43299_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十五条（节选）　市及区（市）县人民政府和负有安全生产监督管理职责部门的负责人接到生产安全事故报告后，应当按照生产安全事故应急救援预案的要求立即赶到事故现场，组织事故抢救。
分句条件义务
-/
def check_a35407d43299_55 : Branch := ⟨.d, "市及区（市）县人民政府和负有安全生产监督管理职责部门的负责人接到生产安全事故报告后", "", "按照生产安全事故应急救援预案的要求立即赶到事故现场，组织事故抢救", ""⟩
theorem rule_a35407d43299_55 (e) :
    evaluate check_a35407d43299_55 e = .opposed ↔ Violated check_a35407d43299_55 e :=
  conflict_iff _ _
example : tests check_a35407d43299_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十一条（节选）　经审核不符合条件的，应当书面说明理由。
分句条件义务
-/
def check_968474dd1085_21 : Branch := ⟨.d, "经审核不符合条件的", "", "书面说明理由", ""⟩
theorem rule_968474dd1085_21 (e) :
    evaluate check_968474dd1085_21 e = .opposed ↔ Violated check_968474dd1085_21 e :=
  conflict_iff _ _
example : tests check_968474dd1085_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十七条（节选）　引水供水工程设施主管部门进行执法活动时，必须有两名以上工作人员共同进行，并出示执法证件。
条件下的两项义务
-/
def check_f432d589e71f_17 : Branch := ⟨.dd, "引水供水工程设施主管部门进行执法活动时", "", "有两名以上工作人员共同进行", "出示执法证件"⟩
theorem rule_f432d589e71f_17 (e) :
    evaluate check_f432d589e71f_17 e = .opposed ↔ Violated check_f432d589e71f_17 e :=
  conflict_iff _ _
example : tests check_f432d589e71f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十四条（节选）　不能再利用或者资源化的，应当依法进行处理。
分句条件义务
-/
def check_97356cbeecd9_24 : Branch := ⟨.d, "不能再利用或者资源化的", "", "依法进行处理", ""⟩
theorem rule_97356cbeecd9_24 (e) :
    evaluate check_97356cbeecd9_24 e = .opposed ↔ Violated check_97356cbeecd9_24 e :=
  conflict_iff _ _
example : tests check_97356cbeecd9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十七条（节选）　不能再利用或者资源化的，应当依法进行处理。
分句条件义务
-/
def check_97356cbeecd9_27 : Branch := ⟨.d, "不能再利用或者资源化的", "", "依法进行处理", ""⟩
theorem rule_97356cbeecd9_27 (e) :
    evaluate check_97356cbeecd9_27 e = .opposed ↔ Violated check_97356cbeecd9_27 e :=
  conflict_iff _ _
example : tests check_97356cbeecd9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十八条（节选）　志愿服务组织在招募志愿者时，应当公布与本组织从事的志愿服务活动有关的真实、准确、完整的信息，并明确告知在志愿服务过程中可能出现的风险。
条件下的两项义务
-/
def check_674908747713_18 : Branch := ⟨.dd, "志愿服务组织在招募志愿者时", "", "公布与本组织从事的志愿服务活动有关的真实、准确、完整的信息", "明确告知在志愿服务过程中可能出现的风险"⟩
theorem rule_674908747713_18 (e) :
    evaluate check_674908747713_18 e = .opposed ↔ Violated check_674908747713_18 e :=
  conflict_iff _ _
example : tests check_674908747713_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第十三条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_5201e509f8de_13 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_5201e509f8de_13 (e) :
    evaluate check_5201e509f8de_13 e = .opposed ↔ Violated check_5201e509f8de_13 e :=
  conflict_iff _ _
example : tests check_5201e509f8de_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二十八条（节选）　旅行社与旅游者约定安排购物场所和付费旅游项目的，应当在合同中明示；
分句条件义务
-/
def check_fbac4d2b03b2_28 : Branch := ⟨.d, "旅行社与旅游者约定安排购物场所和付费旅游项目的", "", "在合同中明示", ""⟩
theorem rule_fbac4d2b03b2_28 (e) :
    evaluate check_fbac4d2b03b2_28 e = .opposed ↔ Violated check_fbac4d2b03b2_28 e :=
  conflict_iff _ _
example : tests check_fbac4d2b03b2_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十二条（节选）　接受其他旅行社委托代理销售包价旅游产品的，应当向旅游者明示委托代理关系，并按照有关规定向旅游者提示、告知有关事项。
条件下的两项义务
-/
def check_fbac4d2b03b2_32 : Branch := ⟨.dd, "接受其他旅行社委托代理销售包价旅游产品的", "", "向旅游者明示委托代理关系", "按照有关规定向旅游者提示、告知有关事项"⟩
theorem rule_fbac4d2b03b2_32 (e) :
    evaluate check_fbac4d2b03b2_32 e = .opposed ↔ Violated check_fbac4d2b03b2_32 e :=
  conflict_iff _ _
example : tests check_fbac4d2b03b2_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第三十八条（节选）　提供旅游产品网络搜索服务的，应当保证旅游产品信息的真实性，不得提供虚假信息。
条件下的义务与禁止
-/
def check_fbac4d2b03b2_38 : Branch := ⟨.db, "提供旅游产品网络搜索服务的", "", "保证旅游产品信息的真实性", "提供虚假信息"⟩
theorem rule_fbac4d2b03b2_38 (e) :
    evaluate check_fbac4d2b03b2_38 e = .opposed ↔ Violated check_fbac4d2b03b2_38 e :=
  conflict_iff _ _
example : tests check_fbac4d2b03b2_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十三条（节选）　生产建设项目自水土保持方案批准之日起超过五年开工建设的，生产建设单位应当重新编制水土保持方案，并报原审批机关批准。
条件下的两项义务
-/
def check_fe93f5db987d_23 : Branch := ⟨.dd, "生产建设项目自水土保持方案批准之日起超过五年开工建设的", "生产建设单位", "重新编制水土保持方案", "报原审批机关批准"⟩
theorem rule_fe93f5db987d_23 (e) :
    evaluate check_fe93f5db987d_23 e = .opposed ↔ Violated check_fe93f5db987d_23 e :=
  conflict_iff _ _
example : tests check_fe93f5db987d_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十五条（节选）　生产建设单位依法组织项目竣工验收时，应当同时验收水土保持设施；
分句条件义务
-/
def check_fe93f5db987d_25 : Branch := ⟨.d, "生产建设单位依法组织项目竣工验收时", "", "同时验收水土保持设施", ""⟩
theorem rule_fe93f5db987d_25 (e) :
    evaluate check_fe93f5db987d_25 e = .opposed ↔ Violated check_fe93f5db987d_25 e :=
  conflict_iff _ _
example : tests check_fe93f5db987d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十四条（节选）　发生海上污染事故时，有关部门应当按照应急预案要求，采取措施减轻或者消除污染损害。
分句条件义务
-/
def check_5dad91f0e2d5_14 : Branch := ⟨.d, "发生海上污染事故时", "有关部门", "按照应急预案要求，采取措施减轻或者消除污染损害", ""⟩
theorem rule_5dad91f0e2d5_14 (e) :
    evaluate check_5dad91f0e2d5_14 e = .opposed ↔ Violated check_5dad91f0e2d5_14 e :=
  conflict_iff _ _
example : tests check_5dad91f0e2d5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十九条（节选）　经依法批准采挖海砂、砾石或者开发海岛及周围海域资源的，应当采取严格的生态保护措施，不得破坏海岛地形、岸滩、植被及海岛周围海域生态环境。
条件下的义务与禁止
-/
def check_5dad91f0e2d5_19 : Branch := ⟨.db, "经依法批准采挖海砂、砾石或者开发海岛及周围海域资源的", "", "采取严格的生态保护措施", "破坏海岛地形、岸滩、植被及海岛周围海域生态环境"⟩
theorem rule_5dad91f0e2d5_19 (e) :
    evaluate check_5dad91f0e2d5_19 e = .opposed ↔ Violated check_5dad91f0e2d5_19 e :=
  conflict_iff _ _
example : tests check_5dad91f0e2d5_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十五条（节选）　特殊建设工程未经消防设计审查或者审查不合格的，建设单位、施工单位不得施工；
分句条件禁止
-/
def check_f8dcfaf8042b_15 : Branch := ⟨.b, "特殊建设工程未经消防设计审查或者审查不合格的", "建设单位、施工单位", "施工", ""⟩
theorem rule_f8dcfaf8042b_15 (e) :
    evaluate check_f8dcfaf8042b_15 e = .opposed ↔ Violated check_f8dcfaf8042b_15 e :=
  conflict_iff _ _
example : tests check_f8dcfaf8042b_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十六条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_f8dcfaf8042b_16 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_f8dcfaf8042b_16 (e) :
    evaluate check_f8dcfaf8042b_16 e = .opposed ↔ Violated check_f8dcfaf8042b_16 e :=
  conflict_iff _ _
example : tests check_f8dcfaf8042b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三十七条（节选）　擅自使用业主大会印章、业主委员会印章的，物业所在地的街道办事处、乡镇人民政府应当责令限期改正，并通告全体业主。
条件下的两项义务
-/
def check_588eaf6617b7_37 : Branch := ⟨.dd, "擅自使用业主大会印章、业主委员会印章的", "物业所在地的街道办事处、乡镇人民政府", "责令限期改正", "通告全体业主"⟩
theorem rule_588eaf6617b7_37 (e) :
    evaluate check_588eaf6617b7_37 e = .opposed ↔ Violated check_588eaf6617b7_37 e :=
  conflict_iff _ _
example : tests check_588eaf6617b7_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十四条（节选）　建设项目的环境影响评价文件未经依法审查或者经审查后未予批准的，建设单位不得开工建设。
分句条件禁止
-/
def check_320925f3caed_14 : Branch := ⟨.b, "建设项目的环境影响评价文件未经依法审查或者经审查后未予批准的", "建设单位", "开工建设", ""⟩
theorem rule_320925f3caed_14 (e) :
    evaluate check_320925f3caed_14 e = .opposed ↔ Violated check_320925f3caed_14 e :=
  conflict_iff _ _
example : tests check_320925f3caed_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十八条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_320925f3caed_38 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_320925f3caed_38 (e) :
    evaluate check_320925f3caed_38 e = .opposed ↔ Violated check_320925f3caed_38 e :=
  conflict_iff _ _
example : tests check_320925f3caed_38 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十二条（节选）　不能自行利用或者处置的，应当依法委托处置并承担处置费用。
分句条件义务
-/
def check_320925f3caed_52 : Branch := ⟨.d, "不能自行利用或者处置的", "", "依法委托处置并承担处置费用", ""⟩
theorem rule_320925f3caed_52 (e) :
    evaluate check_320925f3caed_52 e = .opposed ↔ Violated check_320925f3caed_52 e :=
  conflict_iff _ _
example : tests check_320925f3caed_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十三条（节选）　产生危险废物的单位应当依法处置危险废物，不得擅自倾倒、堆放、丢弃、焚烧、填埋或者以其他违法方式排放。
义务与禁止
-/
def check_320925f3caed_53 : Branch := ⟨.db, "", "产生危险废物的单位", "依法处置危险废物", "擅自倾倒、堆放、丢弃、焚烧、填埋或者以其他违法方式排放"⟩
theorem rule_320925f3caed_53 (e) :
    evaluate check_320925f3caed_53 e = .opposed ↔ Violated check_320925f3caed_53 e :=
  conflict_iff _ _
example : tests check_320925f3caed_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十三条（节选）　厨余垃圾、有害垃圾和其他垃圾处置服务单位不得擅自停止处置服务，不得擅自停业、歇业。
两项禁止
-/
def check_4f9a76a581cd_43 : Branch := ⟨.bb, "", "厨余垃圾、有害垃圾和其他垃圾处置服务单位", "擅自停止处置服务", "擅自停业、歇业"⟩
theorem rule_4f9a76a581cd_43 (e) :
    evaluate check_4f9a76a581cd_43 e = .opposed ↔ Violated check_4f9a76a581cd_43 e :=
  conflict_iff _ _
example : tests check_4f9a76a581cd_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四十四条（节选）　修复完成后，社会信用主管部门、公共信用信息工作机构应当按照有关规定及时停止披露，终止实施惩戒措施。
分句条件义务
-/
def check_d15e3820234d_44 : Branch := ⟨.d, "修复完成后", "社会信用主管部门、公共信用信息工作机构", "按照有关规定及时停止披露，终止实施惩戒措施", ""⟩
theorem rule_d15e3820234d_44 (e) :
    evaluate check_d15e3820234d_44 e = .opposed ↔ Violated check_d15e3820234d_44 e :=
  conflict_iff _ _
example : tests check_d15e3820234d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第五十三条（节选）　本市各级人民政府及其有关部门应当严格履行依法作出的政策承诺和依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_d15e3820234d_53 : Branch := ⟨.db, "", "本市各级人民政府及其有关部门", "严格履行依法作出的政策承诺和依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_d15e3820234d_53 (e) :
    evaluate check_d15e3820234d_53 e = .opposed ↔ Violated check_d15e3820234d_53 e :=
  conflict_iff _ _
example : tests check_d15e3820234d_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第二十九条（节选）　轨道交通运营单位应当执行市人民政府确定的票价，不得擅自调价、变相涨价。
义务与禁止
-/
def check_146540e08c10_29 : Branch := ⟨.db, "", "轨道交通运营单位", "执行市人民政府确定的票价", "擅自调价、变相涨价"⟩
theorem rule_146540e08c10_29 (e) :
    evaluate check_146540e08c10_29 e = .opposed ↔ Violated check_146540e08c10_29 e :=
  conflict_iff _ _
example : tests check_146540e08c10_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第六条（节选）　任何单位和个人不得实施危害通信基础设施安全的行为，不得阻碍依法进行的通信基础设施建设与保护活动；
两项禁止
-/
def check_b27b22a96bca_6 : Branch := ⟨.bb, "", "任何单位和个人", "实施危害通信基础设施安全的行为", "阻碍依法进行的通信基础设施建设与保护活动"⟩
theorem rule_b27b22a96bca_6 (e) :
    evaluate check_b27b22a96bca_6 e = .opposed ↔ Violated check_b27b22a96bca_6 e :=
  conflict_iff _ _
example : tests check_b27b22a96bca_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十条（节选）　市及区（市）县人民政府进行城市更新改造时，应当将通信基础设施建设纳入有关规划设计文件，确保建设项目充分预留通信基础设施配建条件。
分句条件义务
-/
def check_b27b22a96bca_10 : Branch := ⟨.d, "市及区（市）县人民政府进行城市更新改造时", "", "将通信基础设施建设纳入有关规划设计文件，确保建设项目充分预留通信基础设施配建条件", ""⟩
theorem rule_b27b22a96bca_10 (e) :
    evaluate check_b27b22a96bca_10 e = .opposed ↔ Violated check_b27b22a96bca_10 e :=
  conflict_iff _ _
example : tests check_b27b22a96bca_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第十一条（节选）　任何单位和个人不得擅自向社会散布地震预测预报意见，不得制造、传播地震谣言。
两项禁止
-/
def check_ed5be2a05b62_11 : Branch := ⟨.bb, "", "任何单位和个人", "擅自向社会散布地震预测预报意见", "制造、传播地震谣言"⟩
theorem rule_ed5be2a05b62_11 (e) :
    evaluate check_ed5be2a05b62_11 e = .opposed ↔ Violated check_ed5be2a05b62_11 e :=
  conflict_iff _ _
example : tests check_ed5be2a05b62_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
