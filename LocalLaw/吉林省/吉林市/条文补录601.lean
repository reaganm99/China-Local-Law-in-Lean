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

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第二十二条（节选）　专门委员会举行全体会议时，应当将开会日期、会议议题提前通知全体组成人员，并送达有关材料。
条件下的两项义务
-/
def check_64dc60b689b6_22 : Branch := ⟨.dd, "专门委员会举行全体会议时", "", "将开会日期、会议议题提前通知全体组成人员", "送达有关材料"⟩
theorem rule_64dc60b689b6_22 (e) :
    evaluate check_64dc60b689b6_22 e = .opposed ↔ Violated check_64dc60b689b6_22 e :=
  conflict_iff _ _
example : tests check_64dc60b689b6_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十二条（节选）　提出修改地方性法规的，应当附有该地方性法规修改文本及说明。
分句条件义务
-/
def check_f5f90def05f0_22 : Branch := ⟨.d, "提出修改地方性法规的", "", "附有该地方性法规修改文本及说明", ""⟩
theorem rule_f5f90def05f0_22 (e) :
    evaluate check_f5f90def05f0_22 e = .opposed ↔ Violated check_f5f90def05f0_22 e :=
  conflict_iff _ _
example : tests check_f5f90def05f0_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十二条（节选）　任何单位和个人不得在危及人防工程设施安全范围内采石、挖沙、取土，不得擅自埋设各种管线和修建地面工程设施。
两项禁止
-/
def check_905357760079_22 : Branch := ⟨.bb, "", "任何单位和个人", "在危及人防工程设施安全范围内采石、挖沙、取土", "擅自埋设各种管线和修建地面工程设施"⟩
theorem rule_905357760079_22 (e) :
    evaluate check_905357760079_22 e = .opposed ↔ Violated check_905357760079_22 e :=
  conflict_iff _ _
example : tests check_905357760079_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第二十九条（节选）　物业服务人发现违法增设充电设施的，应当及时劝阻或者制止；
分句条件义务
-/
def check_8b1d0031dabf_29 : Branch := ⟨.d, "物业服务人发现违法增设充电设施的", "", "及时劝阻或者制止", ""⟩
theorem rule_8b1d0031dabf_29 (e) :
    evaluate check_8b1d0031dabf_29 e = .opposed ↔ Violated check_8b1d0031dabf_29 e :=
  conflict_iff _ _
example : tests check_8b1d0031dabf_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第三十条（节选）　劝阻、制止无效的，应当立即向相关部门报告。
分句条件义务
-/
def check_8b1d0031dabf_30 : Branch := ⟨.d, "劝阻、制止无效的", "", "立即向相关部门报告", ""⟩
theorem rule_8b1d0031dabf_30 (e) :
    evaluate check_8b1d0031dabf_30 e = .opposed ↔ Violated check_8b1d0031dabf_30 e :=
  conflict_iff _ _
example : tests check_8b1d0031dabf_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第七条（节选）　被检查单位应当如实提供单位职工工资发放情况和住房公积金缴存情况，不得拒绝。
义务与禁止
-/
def check_47b0e6591889_7 : Branch := ⟨.db, "", "被检查单位", "如实提供单位职工工资发放情况和住房公积金缴存情况", "拒绝"⟩
theorem rule_47b0e6591889_7 (e) :
    evaluate check_47b0e6591889_7 e = .opposed ↔ Violated check_47b0e6591889_7 e :=
  conflict_iff _ _
example : tests check_47b0e6591889_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十六条（节选）　未经作出征收决定的人民政府同意，不得为用于产权调换的房屋办理商品房预销售许可和现售备案手续；
分句条件禁止
-/
def check_8504fb5c92d5_36 : Branch := ⟨.b, "未经作出征收决定的人民政府同意", "", "为用于产权调换的房屋办理商品房预销售许可和现售备案手续", ""⟩
theorem rule_8504fb5c92d5_36 (e) :
    evaluate check_8504fb5c92d5_36 e = .opposed ↔ Violated check_8504fb5c92d5_36 e :=
  conflict_iff _ _
example : tests check_8504fb5c92d5_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十九条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
分句条件义务
-/
def check_e18200e5f990_29 : Branch := ⟨.d, "对有关的专门委员会的重要审议意见没有采纳的", "", "向有关的专门委员会反馈", ""⟩
theorem rule_e18200e5f990_29 (e) :
    evaluate check_e18200e5f990_29 e = .opposed ↔ Violated check_e18200e5f990_29 e :=
  conflict_iff _ _
example : tests check_e18200e5f990_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十三条（节选）　供热管线需要穿越单位庭院、厂区或者住宅小区时，相关单位和个人应当提供必要的便利；
分句条件义务
-/
def check_2e87e7ba3a0c_13 : Branch := ⟨.d, "供热管线需要穿越单位庭院、厂区或者住宅小区时", "相关单位和个人", "提供必要的便利", ""⟩
theorem rule_2e87e7ba3a0c_13 (e) :
    evaluate check_2e87e7ba3a0c_13 e = .opposed ↔ Violated check_2e87e7ba3a0c_13 e :=
  conflict_iff _ _
example : tests check_2e87e7ba3a0c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十五条（节选）　新建热力站的，应当与居民住宅保持安全距离,降低噪音,减少环境干扰。
分句条件义务
-/
def check_2e87e7ba3a0c_15 : Branch := ⟨.d, "新建热力站的", "", "与居民住宅保持安全距离,降低噪音,减少环境干扰", ""⟩
theorem rule_2e87e7ba3a0c_15 (e) :
    evaluate check_2e87e7ba3a0c_15 e = .opposed ↔ Violated check_2e87e7ba3a0c_15 e :=
  conflict_iff _ _
example : tests check_2e87e7ba3a0c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十二条（节选）　供热经营企业或者热用户发生变更的，应当重新签订供热合同，并结清热费。
条件下的两项义务
-/
def check_2e87e7ba3a0c_32 : Branch := ⟨.dd, "供热经营企业或者热用户发生变更的", "", "重新签订供热合同", "结清热费"⟩
theorem rule_2e87e7ba3a0c_32 (e) :
    evaluate check_2e87e7ba3a0c_32 e = .opposed ↔ Violated check_2e87e7ba3a0c_32 e :=
  conflict_iff _ _
example : tests check_2e87e7ba3a0c_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五十一条（节选）　对供热经营企业采取应急接管措施时，应当听取被接管企业的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_2e87e7ba3a0c_51 : Branch := ⟨.dd, "对供热经营企业采取应急接管措施时", "", "听取被接管企业的陈述申辩", "在供热范围内公告"⟩
theorem rule_2e87e7ba3a0c_51 (e) :
    evaluate check_2e87e7ba3a0c_51 e = .opposed ↔ Violated check_2e87e7ba3a0c_51 e :=
  conflict_iff _ _
example : tests check_2e87e7ba3a0c_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十八条（节选）　申请房屋安全鉴定的，应当持有证明其具备相关民事权利的合法证件，并填写房屋安全鉴定申请书。
条件下的两项义务
-/
def check_2b4bde82e44b_28 : Branch := ⟨.dd, "申请房屋安全鉴定的", "", "持有证明其具备相关民事权利的合法证件", "填写房屋安全鉴定申请书"⟩
theorem rule_2b4bde82e44b_28 (e) :
    evaluate check_2b4bde82e44b_28 e = .opposed ↔ Violated check_2b4bde82e44b_28 e :=
  conflict_iff _ _
example : tests check_2b4bde82e44b_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十七条（节选）　施工中触及地下其它设施时，应当立即停止施工，并报告有关部门处理。
条件下的两项义务
-/
def check_0ecadfda04d0_27 : Branch := ⟨.dd, "施工中触及地下其它设施时", "", "立即停止施工", "报告有关部门处理"⟩
theorem rule_0ecadfda04d0_27 (e) :
    evaluate check_0ecadfda04d0_27 e = .opposed ↔ Violated check_0ecadfda04d0_27 e :=
  conflict_iff _ _
example : tests check_0ecadfda04d0_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十九条（节选）　履带车、铁轮车或者超高、超长、超宽和超重的车辆需要通过城市道路及桥涵的，应当经市市政设施行政主管部门批准，并按照公安交通管理部门指定的时间、路线行驶。
条件下的两项义务
-/
def check_0ecadfda04d0_29 : Branch := ⟨.dd, "履带车、铁轮车或者超高、超长、超宽和超重的车辆需要通过城市道路及桥涵的", "", "经市市政设施行政主管部门批准", "按照公安交通管理部门指定的时间、路线行驶"⟩
theorem rule_0ecadfda04d0_29 (e) :
    evaluate check_0ecadfda04d0_29 e = .opposed ↔ Violated check_0ecadfda04d0_29 e :=
  conflict_iff _ _
example : tests check_0ecadfda04d0_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十五条（节选）　需要临时占用城市桥涵及其净空施工作业、堆放物品、停放车辆和停泊船只的，应当经市政设施行政主管部门批准；
分句条件义务
-/
def check_0ecadfda04d0_35 : Branch := ⟨.d, "需要临时占用城市桥涵及其净空施工作业、堆放物品、停放车辆和停泊船只的", "", "经市政设施行政主管部门批准", ""⟩
theorem rule_0ecadfda04d0_35 (e) :
    evaluate check_0ecadfda04d0_35 e = .opposed ↔ Violated check_0ecadfda04d0_35 e :=
  conflict_iff _ _
example : tests check_0ecadfda04d0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十五条（节选）　因工程建设需要拆除、移动排水设施的，建设单位应当事先征得规划和自然资源主管部门和市政设施行政主管部门的同意，并承担重建、改建费用。
条件下的两项义务
-/
def check_0ecadfda04d0_45 : Branch := ⟨.dd, "因工程建设需要拆除、移动排水设施的", "建设单位", "事先征得规划和自然资源主管部门和市政设施行政主管部门的同意", "承担重建、改建费用"⟩
theorem rule_0ecadfda04d0_45 (e) :
    evaluate check_0ecadfda04d0_45 e = .opposed ↔ Violated check_0ecadfda04d0_45 e :=
  conflict_iff _ _
example : tests check_0ecadfda04d0_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十四条（节选）　核准他项权利登记的，登记机关应当作他项权利设定记载，并且向他项权利人发放《房屋他项权证》。
条件下的两项义务
-/
def check_eb81c31c59b4_34 : Branch := ⟨.dd, "核准他项权利登记的", "登记机关", "作他项权利设定记载", "向他项权利人发放《房屋他项权证》"⟩
theorem rule_eb81c31c59b4_34 (e) :
    evaluate check_eb81c31c59b4_34 e = .opposed ↔ Violated check_eb81c31c59b4_34 e :=
  conflict_iff _ _
example : tests check_eb81c31c59b4_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十五条（节选）　权利人自行拆除房屋的，应当在拆除前持房屋权属证书及有关批准文件，申请房屋权属注销登记。
分句条件义务
-/
def check_eb81c31c59b4_35 : Branch := ⟨.d, "权利人自行拆除房屋的", "", "在拆除前持房屋权属证书及有关批准文件，申请房屋权属注销登记", ""⟩
theorem rule_eb81c31c59b4_35 (e) :
    evaluate check_eb81c31c59b4_35 e = .opposed ↔ Violated check_eb81c31c59b4_35 e :=
  conflict_iff _ _
example : tests check_eb81c31c59b4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第九条（节选）　市、县（市）人民政府在编制土地利用总体规划和年度供地计划时，应当根据全市旅游产业发展的需要和全市土地供需情况，统一安排旅游产业项目用地。
分句条件义务
-/
def check_ef06595ad1cd_9 : Branch := ⟨.d, "市、县（市）人民政府在编制土地利用总体规划和年度供地计划时", "", "根据全市旅游产业发展的需要和全市土地供需情况，统一安排旅游产业项目用地", ""⟩
theorem rule_ef06595ad1cd_9 (e) :
    evaluate check_ef06595ad1cd_9 e = .opposed ↔ Violated check_ef06595ad1cd_9 e :=
  conflict_iff _ _
example : tests check_ef06595ad1cd_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第五十四条（节选）　在发生旅游安全事故时，旅游经营者应当立即采取救援措施，并向卫生、公安、安全监管、旅游等有关部门和事故发生地的人民政府报告。
条件下的两项义务
-/
def check_ef06595ad1cd_54 : Branch := ⟨.dd, "在发生旅游安全事故时", "旅游经营者", "立即采取救援措施", "向卫生、公安、安全监管、旅游等有关部门和事故发生地的人民政府报告"⟩
theorem rule_ef06595ad1cd_54 (e) :
    evaluate check_ef06595ad1cd_54 e = .opposed ↔ Violated check_ef06595ad1cd_54 e :=
  conflict_iff _ _
example : tests check_ef06595ad1cd_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十条（节选）　未经林业主管部门审核同意的，国土资源行政主管部门不得受理建设用地申请。
分句条件禁止
-/
def check_ccb04b3dc651_10 : Branch := ⟨.b, "未经林业主管部门审核同意的", "国土资源行政主管部门", "受理建设用地申请", ""⟩
theorem rule_ccb04b3dc651_10 (e) :
    evaluate check_ccb04b3dc651_10 e = .opposed ↔ Violated check_ccb04b3dc651_10 e :=
  conflict_iff _ _
example : tests check_ccb04b3dc651_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第六条（节选）　启动气象灾害应急预案后，有关单位、部门应当按照规定的职责分工，做好气象灾害发生和受影响区域的各项应急处置工作。
分句条件义务
-/
def check_bc61d3ffe012_6 : Branch := ⟨.d, "启动气象灾害应急预案后", "有关单位、部门", "按照规定的职责分工，做好气象灾害发生和受影响区域的各项应急处置工作", ""⟩
theorem rule_bc61d3ffe012_6 (e) :
    evaluate check_bc61d3ffe012_6 e = .opposed ↔ Violated check_bc61d3ffe012_6 e :=
  conflict_iff _ _
example : tests check_bc61d3ffe012_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十四条（节选）　已设立作业点的，不得擅自变更；
分句条件禁止
-/
def check_bc61d3ffe012_24 : Branch := ⟨.b, "已设立作业点的", "", "擅自变更", ""⟩
theorem rule_bc61d3ffe012_24 (e) :
    evaluate check_bc61d3ffe012_24 e = .opposed ↔ Violated check_bc61d3ffe012_24 e :=
  conflict_iff _ _
example : tests check_bc61d3ffe012_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十八条（节选）　建设工程竣工验收时，应当同时验收水土保持设施，并有水行政主管部门参加。
条件下的两项义务
-/
def check_68580fe61262_18 : Branch := ⟨.dd, "建设工程竣工验收时", "", "同时验收水土保持设施", "有水行政主管部门参加"⟩
theorem rule_68580fe61262_18 (e) :
    evaluate check_68580fe61262_18 e = .opposed ↔ Violated check_68580fe61262_18 e :=
  conflict_iff _ _
example : tests check_68580fe61262_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十七条（节选）　临时占用河道的，必须按批准范围、方式、期限和安全要求作业，并应保护好河道工程设置和周围景观。
条件下的两项义务
-/
def check_1730cf77969b_27 : Branch := ⟨.dd, "临时占用河道的", "", "按批准范围、方式、期限和安全要求作业", "应保护好河道工程设置和周围景观"⟩
theorem rule_1730cf77969b_27 (e) :
    evaluate check_1730cf77969b_27 e = .opposed ↔ Violated check_1730cf77969b_27 e :=
  conflict_iff _ _
example : tests check_1730cf77969b_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十五条（节选）　业主决定采取其他方式委托其他组织管理物业的，应当根据委托的事项，与物业服务企业签订物业服务合同。
分句条件义务
-/
def check_eb7a7c354e0f_55 : Branch := ⟨.d, "业主决定采取其他方式委托其他组织管理物业的", "", "根据委托的事项，与物业服务企业签订物业服务合同", ""⟩
theorem rule_eb7a7c354e0f_55 (e) :
    evaluate check_eb7a7c354e0f_55 e = .opposed ↔ Violated check_eb7a7c354e0f_55 e :=
  conflict_iff _ _
example : tests check_eb7a7c354e0f_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十五条（节选）　业主或者物业使用人应当按照批准的规划用途使用住宅和车库，不得擅自改变住宅或者车库的使用用途。
义务与禁止
-/
def check_eb7a7c354e0f_65 : Branch := ⟨.db, "", "业主或者物业使用人", "按照批准的规划用途使用住宅和车库", "擅自改变住宅或者车库的使用用途"⟩
theorem rule_eb7a7c354e0f_65 (e) :
    evaluate check_eb7a7c354e0f_65 e = .opposed ↔ Violated check_eb7a7c354e0f_65 e :=
  conflict_iff _ _
example : tests check_eb7a7c354e0f_65 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第十条（节选）　电梯安装、改造、修理单位应当保证电梯安装、改造、修理符合安全技术规范以及相关标准的要求，不得设置影响电梯正常运行的技术障碍。
义务与禁止
-/
def check_757531087719_10 : Branch := ⟨.db, "", "电梯安装、改造、修理单位", "保证电梯安装、改造、修理符合安全技术规范以及相关标准的要求", "设置影响电梯正常运行的技术障碍"⟩
theorem rule_757531087719_10 (e) :
    evaluate check_757531087719_10 e = .opposed ↔ Violated check_757531087719_10 e :=
  conflict_iff _ _
example : tests check_757531087719_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第二十四条（节选）　电梯检验、检测机构及其检验、检测人员在检验、检测中发现电梯存在严重事故隐患时，应当及时告知相关单位，并立即向市场监督管理部门报告。
条件下的两项义务
-/
def check_757531087719_24 : Branch := ⟨.dd, "电梯检验、检测机构及其检验、检测人员在检验、检测中发现电梯存在严重事故隐患时", "", "及时告知相关单位", "立即向市场监督管理部门报告"⟩
theorem rule_757531087719_24 (e) :
    evaluate check_757531087719_24 e = .opposed ↔ Violated check_757531087719_24 e :=
  conflict_iff _ _
example : tests check_757531087719_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
