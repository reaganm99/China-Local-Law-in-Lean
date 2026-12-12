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

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第七条（节选）　业主委员会、物业服务人发现管理区域内违反出租屋治安和消防安全管理相关规定行为的，应当予以劝阻、制止，并及时报告有关部门。
条件下的两项义务
-/
def check_acdd724711be_7 : Branch := ⟨.dd, "业主委员会、物业服务人发现管理区域内违反出租屋治安和消防安全管理相关规定行为的", "", "予以劝阻、制止", "及时报告有关部门"⟩
theorem rule_acdd724711be_7 (e) :
    evaluate check_acdd724711be_7 e = .opposed ↔ Violated check_acdd724711be_7 e :=
  conflict_iff _ _
example : tests check_acdd724711be_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第十条（节选）　有关单位受理投诉、举报后，应当依法处理，并及时反馈处置情况。
条件下的两项义务
-/
def check_acdd724711be_10 : Branch := ⟨.dd, "有关单位受理投诉、举报后", "", "依法处理", "及时反馈处置情况"⟩
theorem rule_acdd724711be_10 (e) :
    evaluate check_acdd724711be_10 e = .opposed ↔ Violated check_acdd724711be_10 e :=
  conflict_iff _ _
example : tests check_acdd724711be_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十二条（节选）　设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益的，应当通过论证会、听证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_3fd52927ae36_22 : Branch := ⟨.dd, "设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益的", "", "通过论证会、听证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_3fd52927ae36_22 (e) :
    evaluate check_3fd52927ae36_22 e = .opposed ↔ Violated check_3fd52927ae36_22 e :=
  conflict_iff _ _
example : tests check_3fd52927ae36_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经城乡规划主管部门会同同级文物主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_0e2108622560_30 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经城乡规划主管部门会同同级文物主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_0e2108622560_30 (e) :
    evaluate check_0e2108622560_30 e = .opposed ↔ Violated check_0e2108622560_30 e :=
  conflict_iff _ _
example : tests check_0e2108622560_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十二条（节选）　因教学、科研等特殊需要饲养的，不得影响环境卫生。
分句条件禁止
-/
def check_d5a316941c3b_32 : Branch := ⟨.b, "因教学、科研等特殊需要饲养的", "", "影响环境卫生", ""⟩
theorem rule_d5a316941c3b_32 (e) :
    evaluate check_d5a316941c3b_32 e = .opposed ↔ Violated check_d5a316941c3b_32 e :=
  conflict_iff _ _
example : tests check_d5a316941c3b_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十三条（节选）　未设置空调室外机位的，应当以安全和有利于建筑外立面美观的方式置放；
分句条件义务
-/
def check_46c3ea00d35f_13 : Branch := ⟨.d, "未设置空调室外机位的", "", "以安全和有利于建筑外立面美观的方式置放", ""⟩
theorem rule_46c3ea00d35f_13 (e) :
    evaluate check_46c3ea00d35f_13 e = .opposed ↔ Violated check_46c3ea00d35f_13 e :=
  conflict_iff _ _
example : tests check_46c3ea00d35f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十五条（节选）　安装面强度不符合安全要求的，应当采取相应的加固、支撑或者抗震动措施。
分句条件义务
-/
def check_46c3ea00d35f_15 : Branch := ⟨.d, "安装面强度不符合安全要求的", "", "采取相应的加固、支撑或者抗震动措施", ""⟩
theorem rule_46c3ea00d35f_15 (e) :
    evaluate check_46c3ea00d35f_15 e = .opposed ↔ Violated check_46c3ea00d35f_15 e :=
  conflict_iff _ _
example : tests check_46c3ea00d35f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十一条（节选）　属于重大安全隐患的，物业服务企业应当先行采取安全防范措施，并及时向所在地街道办事处、镇人民政府报告。
条件下的两项义务
-/
def check_46c3ea00d35f_21 : Branch := ⟨.dd, "属于重大安全隐患的", "物业服务企业", "先行采取安全防范措施", "及时向所在地街道办事处、镇人民政府报告"⟩
theorem rule_46c3ea00d35f_21 (e) :
    evaluate check_46c3ea00d35f_21 e = .opposed ↔ Violated check_46c3ea00d35f_21 e :=
  conflict_iff _ _
example : tests check_46c3ea00d35f_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十二条（节选）　居民委员会或者管理单位发现建筑外立面存在安全隐患的，应当及时通知相关责任人；
分句条件义务
-/
def check_46c3ea00d35f_22 : Branch := ⟨.d, "居民委员会或者管理单位发现建筑外立面存在安全隐患的", "", "及时通知相关责任人", ""⟩
theorem rule_46c3ea00d35f_22 (e) :
    evaluate check_46c3ea00d35f_22 e = .opposed ↔ Violated check_46c3ea00d35f_22 e :=
  conflict_iff _ _
example : tests check_46c3ea00d35f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第四条（节选）　设置户外广告设施的，应当符合户外广告设施设置专项规划；
分句条件义务
-/
def check_4b2525276af1_4 : Branch := ⟨.d, "设置户外广告设施的", "", "符合户外广告设施设置专项规划", ""⟩
theorem rule_4b2525276af1_4 (e) :
    evaluate check_4b2525276af1_4 e = .opposed ↔ Violated check_4b2525276af1_4 e :=
  conflict_iff _ _
example : tests check_4b2525276af1_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第九条（节选）　确需调整的，应当按照原程序重新报请批准。
分句条件义务
-/
def check_4b2525276af1_9 : Branch := ⟨.d, "确需调整的", "", "按照原程序重新报请批准", ""⟩
theorem rule_4b2525276af1_9 (e) :
    evaluate check_4b2525276af1_9 e = .opposed ↔ Violated check_4b2525276af1_9 e :=
  conflict_iff _ _
example : tests check_4b2525276af1_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十六条（节选）　对符合户外广告设施设置专项规划拟同意申请的，应当在部门网站和办公场所公示十五日；
分句条件义务
-/
def check_4b2525276af1_16 : Branch := ⟨.d, "对符合户外广告设施设置专项规划拟同意申请的", "", "在部门网站和办公场所公示十五日", ""⟩
theorem rule_4b2525276af1_16 (e) :
    evaluate check_4b2525276af1_16 e = .opposed ↔ Violated check_4b2525276af1_16 e :=
  conflict_iff _ _
example : tests check_4b2525276af1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三十三条（节选）　出现断亮、残损的，应当及时维护、更换，并在修复前停止使用。
条件下的两项义务
-/
def check_4b2525276af1_33 : Branch := ⟨.dd, "出现断亮、残损的", "", "及时维护、更换", "在修复前停止使用"⟩
theorem rule_4b2525276af1_33 (e) :
    evaluate check_4b2525276af1_33 e = .opposed ↔ Violated check_4b2525276af1_33 e :=
  conflict_iff _ _
example : tests check_4b2525276af1_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_03891d383d89_19 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_03891d383d89_19 (e) :
    evaluate check_03891d383d89_19 e = .opposed ↔ Violated check_03891d383d89_19 e :=
  conflict_iff _ _
example : tests check_03891d383d89_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十四条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_03891d383d89_24 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_03891d383d89_24 (e) :
    evaluate check_03891d383d89_24 e = .opposed ↔ Violated check_03891d383d89_24 e :=
  conflict_iff _ _
example : tests check_03891d383d89_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第十六条（节选）　通过路口或者横过道路时，不得浏览手机等电子设备。
分句条件禁止
-/
def check_a3288ac936e8_16 : Branch := ⟨.b, "通过路口或者横过道路时", "", "浏览手机等电子设备", ""⟩
theorem rule_a3288ac936e8_16 (e) :
    evaluate check_a3288ac936e8_16 e = .opposed ↔ Violated check_a3288ac936e8_16 e :=
  conflict_iff _ _
example : tests check_a3288ac936e8_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十七条（节选）　属于违法行为的，应当及时告知行政执法部门，并协助调查。
条件下的两项义务
-/
def check_a3288ac936e8_47 : Branch := ⟨.dd, "属于违法行为的", "", "及时告知行政执法部门", "协助调查"⟩
theorem rule_a3288ac936e8_47 (e) :
    evaluate check_a3288ac936e8_47 e = .opposed ↔ Violated check_a3288ac936e8_47 e :=
  conflict_iff _ _
example : tests check_a3288ac936e8_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十三条（节选）　经评估降雨规律发生明显变化的，应当及时修订暴雨强度公式。
分句条件义务
-/
def check_253c90111840_13 : Branch := ⟨.d, "经评估降雨规律发生明显变化的", "", "及时修订暴雨强度公式", ""⟩
theorem rule_253c90111840_13 (e) :
    evaluate check_253c90111840_13 e = .opposed ↔ Violated check_253c90111840_13 e :=
  conflict_iff _ _
example : tests check_253c90111840_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十三条（节选）　气象灾害应急响应启动后，有关人民政府、部门和单位应当根据应急预案采取相应的联动措施，按照各自职责做好应急处置工作。
分句条件义务
-/
def check_253c90111840_33 : Branch := ⟨.d, "气象灾害应急响应启动后", "有关人民政府、部门和单位", "根据应急预案采取相应的联动措施，按照各自职责做好应急处置工作", ""⟩
theorem rule_253c90111840_33 (e) :
    evaluate check_253c90111840_33 e = .opposed ↔ Violated check_253c90111840_33 e :=
  conflict_iff _ _
example : tests check_253c90111840_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十六条（节选）　气象灾害风险消除后，市、县（市、区）人民政府应当及时解除有关应急处置措施，并向社会公告。
条件下的两项义务
-/
def check_253c90111840_36 : Branch := ⟨.dd, "气象灾害风险消除后", "市、县（市、区）人民政府", "及时解除有关应急处置措施", "向社会公告"⟩
theorem rule_253c90111840_36 (e) :
    evaluate check_253c90111840_36 e = .opposed ↔ Violated check_253c90111840_36 e :=
  conflict_iff _ _
example : tests check_253c90111840_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十七条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供情况，不得隐瞒、谎报气象灾害情况。
义务与禁止
-/
def check_253c90111840_37 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供情况", "隐瞒、谎报气象灾害情况"⟩
theorem rule_253c90111840_37 (e) :
    evaluate check_253c90111840_37 e = .opposed ↔ Violated check_253c90111840_37 e :=
  conflict_iff _ _
example : tests check_253c90111840_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第六条（节选）　列入强制性产品认证目录的，应当取得认证并标注认证标志。
分句条件义务
-/
def check_0ad1a04685be_6 : Branch := ⟨.d, "列入强制性产品认证目录的", "", "取得认证并标注认证标志", ""⟩
theorem rule_0ad1a04685be_6 (e) :
    evaluate check_0ad1a04685be_6 e = .opposed ↔ Violated check_0ad1a04685be_6 e :=
  conflict_iff _ _
example : tests check_0ad1a04685be_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第十八条（节选）　受客观条件限制无法划定的，应当划定临时停放点。
分句条件义务
-/
def check_0ad1a04685be_18 : Branch := ⟨.d, "受客观条件限制无法划定的", "", "划定临时停放点", ""⟩
theorem rule_0ad1a04685be_18 (e) :
    evaluate check_0ad1a04685be_18 e = .opposed ↔ Violated check_0ad1a04685be_18 e :=
  conflict_iff _ _
example : tests check_0ad1a04685be_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第十三条（节选）　市人民政府生态环境主管部门发现跨县级行政区域监测断面水质异常时，应当会同有关县级人民政府和相关主管部门调查处理，并向市人民政府报告。
条件下的两项义务
-/
def check_ed93aaefa81e_13 : Branch := ⟨.dd, "市人民政府生态环境主管部门发现跨县级行政区域监测断面水质异常时", "", "会同有关县级人民政府和相关主管部门调查处理", "向市人民政府报告"⟩
theorem rule_ed93aaefa81e_13 (e) :
    evaluate check_ed93aaefa81e_13 e = .opposed ↔ Violated check_ed93aaefa81e_13 e :=
  conflict_iff _ _
example : tests check_ed93aaefa81e_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第十九条（节选）　改建建设项目的，不得增加排污量。
分句条件禁止
-/
def check_ed93aaefa81e_19 : Branch := ⟨.b, "改建建设项目的", "", "增加排污量", ""⟩
theorem rule_ed93aaefa81e_19 (e) :
    evaluate check_ed93aaefa81e_19 e = .opposed ↔ Violated check_ed93aaefa81e_19 e :=
  conflict_iff _ _
example : tests check_ed93aaefa81e_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第二十二条（节选）　企业事业单位和其他生产经营者在流域内新建、改建、扩建入河排污口的，应当报经有管辖权的水行政主管部门同意，并依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件。
条件下的两项义务
-/
def check_ed93aaefa81e_22 : Branch := ⟨.dd, "企业事业单位和其他生产经营者在流域内新建、改建、扩建入河排污口的", "", "报经有管辖权的水行政主管部门同意", "依法向有审批权的生态环境主管部门提交建设项目环境影响评价文件"⟩
theorem rule_ed93aaefa81e_22 (e) :
    evaluate check_ed93aaefa81e_22 e = .opposed ↔ Violated check_ed93aaefa81e_22 e :=
  conflict_iff _ _
example : tests check_ed93aaefa81e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
