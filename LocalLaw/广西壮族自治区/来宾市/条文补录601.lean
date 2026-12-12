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

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十八条（节选）　安装机械式停车设备的，应当符合相关要求和技术标准，不得影响消防安全、通行安全和建筑物的结构安全。
条件下的义务与禁止
-/
def check_e272a4ac54cd_18 : Branch := ⟨.db, "安装机械式停车设备的", "", "符合相关要求和技术标准", "影响消防安全、通行安全和建筑物的结构安全"⟩
theorem rule_e272a4ac54cd_18 (e) :
    evaluate check_e272a4ac54cd_18 e = .opposed ↔ Violated check_e272a4ac54cd_18 e :=
  conflict_iff _ _
example : tests check_e272a4ac54cd_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十九条（节选）　任何单位和个人不得擅自改变公共停车场和专用停车场的性质，不得停止使用或者缩小使用范围；
两项禁止
-/
def check_e272a4ac54cd_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变公共停车场和专用停车场的性质", "停止使用或者缩小使用范围"⟩
theorem rule_e272a4ac54cd_19 (e) :
    evaluate check_e272a4ac54cd_19 e = .opposed ↔ Violated check_e272a4ac54cd_19 e :=
  conflict_iff _ _
example : tests check_e272a4ac54cd_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三十七条（节选）　任何单位和个人不得损坏道路停车泊位的标志、标线，不得在道路停车泊位内设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物。
两项禁止
-/
def check_e272a4ac54cd_37 : Branch := ⟨.bb, "", "任何单位和个人", "损坏道路停车泊位的标志、标线", "在道路停车泊位内设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物"⟩
theorem rule_e272a4ac54cd_37 (e) :
    evaluate check_e272a4ac54cd_37 e = .opposed ↔ Violated check_e272a4ac54cd_37 e :=
  conflict_iff _ _
example : tests check_e272a4ac54cd_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十三条（节选）　火灾现场需要临时加压供水的，有关维护单位应当及时予以配合。
分句条件义务
-/
def check_db3a414dc42e_13 : Branch := ⟨.d, "火灾现场需要临时加压供水的", "有关维护单位", "及时予以配合", ""⟩
theorem rule_db3a414dc42e_13 (e) :
    evaluate check_db3a414dc42e_13 e = .opposed ↔ Violated check_db3a414dc42e_13 e :=
  conflict_iff _ _
example : tests check_db3a414dc42e_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十七条（节选）　对当事人拒不听从的，应当向消防救援机构、公安机关或者乡镇人民政府、街道办事处报告并协助处理。
分句条件义务
-/
def check_db3a414dc42e_17 : Branch := ⟨.d, "对当事人拒不听从的", "", "向消防救援机构、公安机关或者乡镇人民政府、街道办事处报告并协助处理", ""⟩
theorem rule_db3a414dc42e_17 (e) :
    evaluate check_db3a414dc42e_17 e = .opposed ↔ Violated check_db3a414dc42e_17 e :=
  conflict_iff _ _
example : tests check_db3a414dc42e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十八条（节选）　施工现场由两个以上施工单位管理时，建设单位应当明确各方的消防安全责任，并确定责任人对消防车通道进行统一管理。
条件下的两项义务
-/
def check_db3a414dc42e_18 : Branch := ⟨.dd, "施工现场由两个以上施工单位管理时", "建设单位", "明确各方的消防安全责任", "确定责任人对消防车通道进行统一管理"⟩
theorem rule_db3a414dc42e_18 (e) :
    evaluate check_db3a414dc42e_18 e = .opposed ↔ Violated check_db3a414dc42e_18 e :=
  conflict_iff _ _
example : tests check_db3a414dc42e_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第二十四条（节选）　因工程建设等原因可能影响公共消防设施使用或者妨碍消防车通行的，建设单位应当在施工前二十四小时书面通知当地消防救援机构，并落实相应的应急保障措施；
条件下的两项义务
-/
def check_db3a414dc42e_24 : Branch := ⟨.dd, "因工程建设等原因可能影响公共消防设施使用或者妨碍消防车通行的", "建设单位", "在施工前二十四小时书面通知当地消防救援机构", "落实相应的应急保障措施"⟩
theorem rule_db3a414dc42e_24 (e) :
    evaluate check_db3a414dc42e_24 e = .opposed ↔ Violated check_db3a414dc42e_24 e :=
  conflict_iff _ _
example : tests check_db3a414dc42e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第十一条（节选）　农贸市场专项规划经批准后，任何单位或者个人不得擅自修改；
分句条件禁止
-/
def check_114f15131365_11 : Branch := ⟨.b, "农贸市场专项规划经批准后", "任何单位或者个人", "擅自修改", ""⟩
theorem rule_114f15131365_11 (e) :
    evaluate check_114f15131365_11 e = .opposed ↔ Violated check_114f15131365_11 e :=
  conflict_iff _ _
example : tests check_114f15131365_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十条（节选）　发现水质未达到要求的，应当及时报告同级人民政府采取措施治理。
分句条件义务
-/
def check_657404751534_20 : Branch := ⟨.d, "发现水质未达到要求的", "", "及时报告同级人民政府采取措施治理", ""⟩
theorem rule_657404751534_20 (e) :
    evaluate check_657404751534_20 e = .opposed ↔ Violated check_657404751534_20 e :=
  conflict_iff _ _
example : tests check_657404751534_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十七条（节选）　市人民政府发展改革主管部门会同同级水行政主管部门在制定本市年度用水计划时，应当根据北之江流域水资源保护的需要，科学安排北之江流域用水总量。
分句条件义务
-/
def check_657404751534_37 : Branch := ⟨.d, "市人民政府发展改革主管部门会同同级水行政主管部门在制定本市年度用水计划时", "", "根据北之江流域水资源保护的需要，科学安排北之江流域用水总量", ""⟩
theorem rule_657404751534_37 (e) :
    evaluate check_657404751534_37 e = .opposed ↔ Violated check_657404751534_37 e :=
  conflict_iff _ _
example : tests check_657404751534_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第二十二条（节选）　城市二次供水设施未委托城市公共供水企业运营维护的，其管理单位应当依法公示收费项目、收费标准等，接受市场监督管理部门的监督。
分句条件义务
-/
def check_e378c312b932_22 : Branch := ⟨.d, "城市二次供水设施未委托城市公共供水企业运营维护的", "其管理单位", "依法公示收费项目、收费标准等，接受市场监督管理部门的监督", ""⟩
theorem rule_e378c312b932_22 (e) :
    evaluate check_e378c312b932_22 e = .opposed ↔ Violated check_e378c312b932_22 e :=
  conflict_iff _ _
example : tests check_e378c312b932_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第二十三条（节选）　任何单位和个人不得侵占、损坏或者擅自改装、拆除、迁移城市二次供水设施，不得阻挠或者妨碍城市二次供水设施的维修维护。
两项禁止
-/
def check_e378c312b932_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自改装、拆除、迁移城市二次供水设施", "阻挠或者妨碍城市二次供水设施的维修维护"⟩
theorem rule_e378c312b932_23 (e) :
    evaluate check_e378c312b932_23 e = .opposed ↔ Violated check_e378c312b932_23 e :=
  conflict_iff _ _
example : tests check_e378c312b932_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门接到举报后，应当及时处理；
分句条件义务
-/
def check_cc5b01ca839c_11 : Branch := ⟨.d, "市、县（市、区）人民政府及其有关部门接到举报后", "", "及时处理", ""⟩
theorem rule_cc5b01ca839c_11 (e) :
    evaluate check_cc5b01ca839c_11 e = .opposed ↔ Violated check_cc5b01ca839c_11 e :=
  conflict_iff _ _
example : tests check_cc5b01ca839c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十四条（节选）　需要对划定的全时禁烧区进行调整的，应当依照原划定程序进行，并及时向社会公布。
条件下的两项义务
-/
def check_cc5b01ca839c_14 : Branch := ⟨.dd, "需要对划定的全时禁烧区进行调整的", "", "依照原划定程序进行", "及时向社会公布"⟩
theorem rule_cc5b01ca839c_14 (e) :
    evaluate check_cc5b01ca839c_14 e = .opposed ↔ Violated check_cc5b01ca839c_14 e :=
  conflict_iff _ _
example : tests check_cc5b01ca839c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十条（节选）　同一高层建筑有两个或者两个以上业主、使用人的，应当明确各方消防安全责任，并确定责任人对共用疏散通道、安全出口、共用消防设施和消防车通道、登高操作场地进行统一管理。
条件下的两项义务
-/
def check_414f7201db68_10 : Branch := ⟨.dd, "同一高层建筑有两个或者两个以上业主、使用人的", "", "明确各方消防安全责任", "确定责任人对共用疏散通道、安全出口、共用消防设施和消防车通道、登高操作场地进行统一管理"⟩
theorem rule_414f7201db68_10 (e) :
    evaluate check_414f7201db68_10 e = .opposed ↔ Violated check_414f7201db68_10 e :=
  conflict_iff _ _
example : tests check_414f7201db68_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十二条（节选）　经劝阻、制止无效的，应当立即向消防救援机构报告；
分句条件义务
-/
def check_414f7201db68_12 : Branch := ⟨.d, "经劝阻、制止无效的", "", "立即向消防救援机构报告", ""⟩
theorem rule_414f7201db68_12 (e) :
    evaluate check_414f7201db68_12 e = .opposed ↔ Violated check_414f7201db68_12 e :=
  conflict_iff _ _
example : tests check_414f7201db68_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
