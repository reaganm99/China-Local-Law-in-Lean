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

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十九条（节选）　由两个以上单位会同办理的，应当明确主办单位和协办单位；
分句条件义务
-/
def check_f8b6c7fc22d6_19 : Branch := ⟨.d, "由两个以上单位会同办理的", "", "明确主办单位和协办单位", ""⟩
theorem rule_f8b6c7fc22d6_19 (e) :
    evaluate check_f8b6c7fc22d6_19 e = .opposed ↔ Violated check_f8b6c7fc22d6_19 e :=
  conflict_iff _ _
example : tests check_f8b6c7fc22d6_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十八条（节选）　列入会议议程的，应当提请市人民代表大会审议决定。
分句条件义务
-/
def check_1da5582e4105_28 : Branch := ⟨.d, "列入会议议程的", "", "提请市人民代表大会审议决定", ""⟩
theorem rule_1da5582e4105_28 (e) :
    evaluate check_1da5582e4105_28 e = .opposed ↔ Violated check_1da5582e4105_28 e :=
  conflict_iff _ _
example : tests check_1da5582e4105_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四条（节选）　用人单位应当及时足额支付劳动者工资，不得克扣或者无故拖欠。
义务与禁止
-/
def check_6a04c9e59538_4 : Branch := ⟨.db, "", "用人单位", "及时足额支付劳动者工资", "克扣或者无故拖欠"⟩
theorem rule_6a04c9e59538_4 (e) :
    evaluate check_6a04c9e59538_4 e = .opposed ↔ Violated check_6a04c9e59538_4 e :=
  conflict_iff _ _
example : tests check_6a04c9e59538_4 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十一条（节选）　受赠单位不得擅自转让用于侨捐工程的土地或者改变其用途，不得擅自改变侨捐工程的规模和标准。
两项禁止
-/
def check_0d49b7259674_21 : Branch := ⟨.bb, "", "受赠单位", "擅自转让用于侨捐工程的土地或者改变其用途", "擅自改变侨捐工程的规模和标准"⟩
theorem rule_0d49b7259674_21 (e) :
    evaluate check_0d49b7259674_21 e = .opposed ↔ Violated check_0d49b7259674_21 e :=
  conflict_iff _ _
example : tests check_0d49b7259674_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十三条（节选）　侨捐工程竣工后，受赠单位应当在三个月内向捐赠人报告工程款物使用、工程验收和工程结算情况，并提请侨务行政主管部门向捐赠人颁发华侨捐赠兴办公益事业项目确认证书。
条件下的两项义务
-/
def check_0d49b7259674_23 : Branch := ⟨.dd, "侨捐工程竣工后", "受赠单位", "在三个月内向捐赠人报告工程款物使用、工程验收和工程结算情况", "提请侨务行政主管部门向捐赠人颁发华侨捐赠兴办公益事业项目确认证书"⟩
theorem rule_0d49b7259674_23 (e) :
    evaluate check_0d49b7259674_23 e = .opposed ↔ Violated check_0d49b7259674_23 e :=
  conflict_iff _ _
example : tests check_0d49b7259674_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第三十六条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可手续；
分句条件义务
-/
def check_480b70ef33e5_36 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划许可手续", ""⟩
theorem rule_480b70ef33e5_36 (e) :
    evaluate check_480b70ef33e5_36 e = .opposed ↔ Violated check_480b70ef33e5_36 e :=
  conflict_iff _ _
example : tests check_480b70ef33e5_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第九条（节选）　任何单位和个人应当尊重市容环境卫生工作人员的劳动，不得妨碍、阻挠市容环境卫生工作人员履行职责。
义务与禁止
-/
def check_d60bbb56fa37_9 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容环境卫生工作人员的劳动", "妨碍、阻挠市容环境卫生工作人员履行职责"⟩
theorem rule_d60bbb56fa37_9 (e) :
    evaluate check_d60bbb56fa37_9 e = .opposed ↔ Violated check_d60bbb56fa37_9 e :=
  conflict_iff _ _
example : tests check_d60bbb56fa37_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十九条（节选）　利用交通运输工具设置户外广告或者宣传品的，应当保持完好、整洁、安全；
分句条件义务
-/
def check_d60bbb56fa37_19 : Branch := ⟨.d, "利用交通运输工具设置户外广告或者宣传品的", "", "保持完好、整洁、安全", ""⟩
theorem rule_d60bbb56fa37_19 (e) :
    evaluate check_d60bbb56fa37_19 e = .opposed ↔ Violated check_d60bbb56fa37_19 e :=
  conflict_iff _ _
example : tests check_d60bbb56fa37_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十六条（节选）　在新建、改建港区时，应当将海域环境卫生管理作业所需的工作场地纳入规划，并将建设所需经费纳入建设单位的建设工程概算。
条件下的两项义务
-/
def check_d60bbb56fa37_36 : Branch := ⟨.dd, "在新建、改建港区时", "", "将海域环境卫生管理作业所需的工作场地纳入规划", "将建设所需经费纳入建设单位的建设工程概算"⟩
theorem rule_d60bbb56fa37_36 (e) :
    evaluate check_d60bbb56fa37_36 e = .opposed ↔ Violated check_d60bbb56fa37_36 e :=
  conflict_iff _ _
example : tests check_d60bbb56fa37_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十六条（节选）　市容环境卫生作业单位应当支持配合监督检查并提供工作方便，不得拒绝与阻碍监督检查人员依法执行职务。
义务与禁止
-/
def check_d60bbb56fa37_46 : Branch := ⟨.db, "", "市容环境卫生作业单位", "支持配合监督检查并提供工作方便", "拒绝与阻碍监督检查人员依法执行职务"⟩
theorem rule_d60bbb56fa37_46 (e) :
    evaluate check_d60bbb56fa37_46 e = .opposed ↔ Violated check_d60bbb56fa37_46 e :=
  conflict_iff _ _
example : tests check_d60bbb56fa37_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四十七条（节选）　因不可抗力致使树木严重危及城市道路照明设施安全运行的，城市道路照明设施管理机构应当及时通知城市园林绿化管理部门，并立即采取紧急措施进行处理。
条件下的两项义务
-/
def check_18b1a9e58074_47 : Branch := ⟨.dd, "因不可抗力致使树木严重危及城市道路照明设施安全运行的", "城市道路照明设施管理机构", "及时通知城市园林绿化管理部门", "立即采取紧急措施进行处理"⟩
theorem rule_18b1a9e58074_47 (e) :
    evaluate check_18b1a9e58074_47 e = .opposed ↔ Violated check_18b1a9e58074_47 e :=
  conflict_iff _ _
example : tests check_18b1a9e58074_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十条（节选）　规划码头、锚地、航线以及建设对通航安全可能产生影响的涉水工程、项目时，应当充分考虑对海上交通安全的影响，并进行安全论证。
条件下的两项义务
-/
def check_476dde04e2fc_20 : Branch := ⟨.dd, "规划码头、锚地、航线以及建设对通航安全可能产生影响的涉水工程、项目时", "", "充分考虑对海上交通安全的影响", "进行安全论证"⟩
theorem rule_476dde04e2fc_20 (e) :
    evaluate check_476dde04e2fc_20 e = .opposed ↔ Violated check_476dde04e2fc_20 e :=
  conflict_iff _ _
example : tests check_476dde04e2fc_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五十一条（节选）　休闲旅游船舶出航期间，船舶经营人应当安排岸基专人值班，并保持值班人员与船舶之间的通信联络畅通。
条件下的两项义务
-/
def check_476dde04e2fc_51 : Branch := ⟨.dd, "休闲旅游船舶出航期间", "船舶经营人", "安排岸基专人值班", "保持值班人员与船舶之间的通信联络畅通"⟩
theorem rule_476dde04e2fc_51 (e) :
    evaluate check_476dde04e2fc_51 e = .opposed ↔ Violated check_476dde04e2fc_51 e :=
  conflict_iff _ _
example : tests check_476dde04e2fc_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十三条（节选）　生态环境网格员巡查发现生态环境违法行为时，应当立即提醒、劝阻、告诫，并及时向生态环境主管部门和其他负有生态环境保护监督管理职能的部门报告。
条件下的两项义务
-/
def check_993539fdd7ec_13 : Branch := ⟨.dd, "生态环境网格员巡查发现生态环境违法行为时", "", "立即提醒、劝阻、告诫", "及时向生态环境主管部门和其他负有生态环境保护监督管理职能的部门报告"⟩
theorem rule_993539fdd7ec_13 (e) :
    evaluate check_993539fdd7ec_13 e = .opposed ↔ Violated check_993539fdd7ec_13 e :=
  conflict_iff _ _
example : tests check_993539fdd7ec_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十二条（节选）　无法密闭的，应当采取废气逸散控制措施以及其他有效措施减少废气排放。
分句条件义务
-/
def check_993539fdd7ec_42 : Branch := ⟨.d, "无法密闭的", "", "采取废气逸散控制措施以及其他有效措施减少废气排放", ""⟩
theorem rule_993539fdd7ec_42 (e) :
    evaluate check_993539fdd7ec_42 e = .opposed ↔ Violated check_993539fdd7ec_42 e :=
  conflict_iff _ _
example : tests check_993539fdd7ec_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十七条（节选）　建筑外立面采用反光材料的，应当符合国家和本市有关标准，不得采用镜面玻璃或者抛光金属板等材料。
条件下的义务与禁止
-/
def check_993539fdd7ec_47 : Branch := ⟨.db, "建筑外立面采用反光材料的", "", "符合国家和本市有关标准", "采用镜面玻璃或者抛光金属板等材料"⟩
theorem rule_993539fdd7ec_47 (e) :
    evaluate check_993539fdd7ec_47 e = .opposed ↔ Violated check_993539fdd7ec_47 e :=
  conflict_iff _ _
example : tests check_993539fdd7ec_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第二十一条（节选）　因违法批准或者批准不当造成后果的，应当追究其主要负责人和直接责任人的责任。
分句条件义务
-/
def check_ec0c86a69adf_21 : Branch := ⟨.d, "因违法批准或者批准不当造成后果的", "", "追究其主要负责人和直接责任人的责任", ""⟩
theorem rule_ec0c86a69adf_21 (e) :
    evaluate check_ec0c86a69adf_21 e = .opposed ↔ Violated check_ec0c86a69adf_21 e :=
  conflict_iff _ _
example : tests check_ec0c86a69adf_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十八条（节选）　承租社会保障性住房的，应当按照合同约定及时缴纳租金；
分句条件义务
-/
def check_8714938a5e45_28 : Branch := ⟨.d, "承租社会保障性住房的", "", "按照合同约定及时缴纳租金", ""⟩
theorem rule_8714938a5e45_28 (e) :
    evaluate check_8714938a5e45_28 e = .opposed ↔ Violated check_8714938a5e45_28 e :=
  conflict_iff _ _
example : tests check_8714938a5e45_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十五条（节选）　任何单位和个人不得向其倾倒垃圾或者其他污染物，不得破坏其景观和自然风貌或者改变其用途。
两项禁止
-/
def check_7f80dd1bf002_15 : Branch := ⟨.bb, "", "任何单位和个人", "向其倾倒垃圾或者其他污染物", "破坏其景观和自然风貌或者改变其用途"⟩
theorem rule_7f80dd1bf002_15 (e) :
    evaluate check_7f80dd1bf002_15 e = .opposed ↔ Violated check_7f80dd1bf002_15 e :=
  conflict_iff _ _
example : tests check_7f80dd1bf002_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
