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

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十四条（节选）　需要两个以上单位分别办理的，交办机关应当确定分别承办单位。
分句条件义务
-/
def check_a51730f02f87_14 : Branch := ⟨.d, "需要两个以上单位分别办理的", "交办机关", "确定分别承办单位", ""⟩
theorem rule_a51730f02f87_14 (e) :
    evaluate check_a51730f02f87_14 e = .opposed ↔ Violated check_a51730f02f87_14 e :=
  conflict_iff _ _
example : tests check_a51730f02f87_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十条（节选）　因情况变化未能解决的，应当及时书面向代表说明原因，并报省人大常委会代表工作机构。
条件下的两项义务
-/
def check_a51730f02f87_20 : Branch := ⟨.dd, "因情况变化未能解决的", "", "及时书面向代表说明原因", "报省人大常委会代表工作机构"⟩
theorem rule_a51730f02f87_20 (e) :
    evaluate check_a51730f02f87_20 e = .opposed ↔ Violated check_a51730f02f87_20 e :=
  conflict_iff _ _
example : tests check_a51730f02f87_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第九条（节选）　常委会会议举行前，常委会组成人员应当认真阅读研究会议材料，并就有关议题做好审议准备。
条件下的两项义务
-/
def check_b046d4df3410_9 : Branch := ⟨.dd, "常委会会议举行前", "常委会组成人员", "认真阅读研究会议材料", "就有关议题做好审议准备"⟩
theorem rule_b046d4df3410_9 (e) :
    evaluate check_b046d4df3410_9 e = .opposed ↔ Violated check_b046d4df3410_9 e :=
  conflict_iff _ _
example : tests check_b046d4df3410_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第十四条（节选）　常委会组成人员违反本守则的，应当根据常委会主任会议的要求，向常委会主任会议或者常委会会议作出说明。
分句条件义务
-/
def check_b046d4df3410_14 : Branch := ⟨.d, "常委会组成人员违反本守则的", "", "根据常委会主任会议的要求，向常委会主任会议或者常委会会议作出说明", ""⟩
theorem rule_b046d4df3410_14 (e) :
    evaluate check_b046d4df3410_14 e = .opposed ↔ Violated check_b046d4df3410_14 e :=
  conflict_iff _ _
example : tests check_b046d4df3410_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十二条（节选）　对申报材料不符合规定的，应当一次性书面告知审批要求和需要补齐的材料；
分句条件义务
-/
def check_a1b660aa61e4_12 : Branch := ⟨.d, "对申报材料不符合规定的", "", "一次性书面告知审批要求和需要补齐的材料", ""⟩
theorem rule_a1b660aa61e4_12 (e) :
    evaluate check_a1b660aa61e4_12 e = .opposed ↔ Violated check_a1b660aa61e4_12 e :=
  conflict_iff _ _
example : tests check_a1b660aa61e4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十六条（节选）　政府有关监督管理部门在对企业和企业经营者违法行为作出行政处罚前，应当告知当事人给予行政处罚的事实、理由和依据以及当事人依法享有的权利，并听取当事人的陈述和申辩；
条件下的两项义务
-/
def check_a1b660aa61e4_16 : Branch := ⟨.dd, "政府有关监督管理部门在对企业和企业经营者违法行为作出行政处罚前", "", "告知当事人给予行政处罚的事实、理由和依据以及当事人依法享有的权利", "听取当事人的陈述和申辩"⟩
theorem rule_a1b660aa61e4_16 (e) :
    evaluate check_a1b660aa61e4_16 e = .opposed ↔ Violated check_a1b660aa61e4_16 e :=
  conflict_iff _ _
example : tests check_a1b660aa61e4_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第九条（节选）　有关部门在对旅游公路两侧新建、改建建筑进行规划、审批时，应当保持新建、改建建筑与旅游公路周边环境景观的协调性，不得破坏旅游公路周边环境景观特色。
条件下的义务与禁止
-/
def check_d41770e9370c_9 : Branch := ⟨.db, "有关部门在对旅游公路两侧新建、改建建筑进行规划、审批时", "", "保持新建、改建建筑与旅游公路周边环境景观的协调性", "破坏旅游公路周边环境景观特色"⟩
theorem rule_d41770e9370c_9 (e) :
    evaluate check_d41770e9370c_9 e = .opposed ↔ Violated check_d41770e9370c_9 e :=
  conflict_iff _ _
example : tests check_d41770e9370c_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第二十四条（节选）　公路管理机构发现公路坍塌、坑槽、隆起等损毁的，应当及时设置警示标志，并采取措施修复。
条件下的两项义务
-/
def check_d41770e9370c_24 : Branch := ⟨.dd, "公路管理机构发现公路坍塌、坑槽、隆起等损毁的", "", "及时设置警示标志", "采取措施修复"⟩
theorem rule_d41770e9370c_24 (e) :
    evaluate check_d41770e9370c_24 e = .opposed ↔ Violated check_d41770e9370c_24 e :=
  conflict_iff _ _
example : tests check_d41770e9370c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十二条（节选）　因技术等原因无法按时修复、更换的，应当设置临时公路标志。
分句条件义务
-/
def check_d41770e9370c_32 : Branch := ⟨.d, "因技术等原因无法按时修复、更换的", "", "设置临时公路标志", ""⟩
theorem rule_d41770e9370c_32 (e) :
    evaluate check_d41770e9370c_32 e = .opposed ↔ Violated check_d41770e9370c_32 e :=
  conflict_iff _ _
example : tests check_d41770e9370c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十三条（节选）　对有安全隐患的，应当及时加固或者拆除。
分句条件义务
-/
def check_d41770e9370c_33 : Branch := ⟨.d, "对有安全隐患的", "", "及时加固或者拆除", ""⟩
theorem rule_d41770e9370c_33 (e) :
    evaluate check_d41770e9370c_33 e = .opposed ↔ Violated check_d41770e9370c_33 e :=
  conflict_iff _ _
example : tests check_d41770e9370c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第三十七条（节选）　任何单位和个人不得指使、强令车辆驾驶人超限运输货物，不得阻碍道路运输管理机构依法进行监督检查。
两项禁止
-/
def check_d41770e9370c_37 : Branch := ⟨.bb, "", "任何单位和个人", "指使、强令车辆驾驶人超限运输货物", "阻碍道路运输管理机构依法进行监督检查"⟩
theorem rule_d41770e9370c_37 (e) :
    evaluate check_d41770e9370c_37 e = .opposed ↔ Violated check_d41770e9370c_37 e :=
  conflict_iff _ _
example : tests check_d41770e9370c_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十条（节选）　给农业机械使用者造成农业生产损失或者其他损失的，应当依法赔偿损失。
分句条件义务
-/
def check_3f7d5215997a_10 : Branch := ⟨.d, "给农业机械使用者造成农业生产损失或者其他损失的", "", "依法赔偿损失", ""⟩
theorem rule_3f7d5215997a_10 (e) :
    evaluate check_3f7d5215997a_10 e = .opposed ↔ Violated check_3f7d5215997a_10 e :=
  conflict_iff _ _
example : tests check_3f7d5215997a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第五十一条（节选）　在本省从事转基因农作物种子研究与试验的，应当严格按照国家规定执行，并向省人民政府农业农村主管部门备案。
条件下的两项义务
-/
def check_d9e6a14006ed_51 : Branch := ⟨.dd, "在本省从事转基因农作物种子研究与试验的", "", "严格按照国家规定执行", "向省人民政府农业农村主管部门备案"⟩
theorem rule_d9e6a14006ed_51 (e) :
    evaluate check_d9e6a14006ed_51 e = .opposed ↔ Violated check_d9e6a14006ed_51 e :=
  conflict_iff _ _
example : tests check_d9e6a14006ed_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人、有关机关、组织应当根据代表团的要求派人介绍情况，回答询问。
分句条件义务
-/
def check_f96c7ddec92d_24 : Branch := ⟨.d, "各代表团审议地方性法规案时", "提案人、有关机关、组织", "根据代表团的要求派人介绍情况，回答询问", ""⟩
theorem rule_f96c7ddec92d_24 (e) :
    evaluate check_f96c7ddec92d_24 e = .opposed ↔ Violated check_f96c7ddec92d_24 e :=
  conflict_iff _ _
example : tests check_f96c7ddec92d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十二条（节选）　属于省人民政府提出的，应当经省人民政府常务会议审议通过；
分句条件义务
-/
def check_f96c7ddec92d_32 : Branch := ⟨.d, "属于省人民政府提出的", "", "经省人民政府常务会议审议通过", ""⟩
theorem rule_f96c7ddec92d_32 (e) :
    evaluate check_f96c7ddec92d_32 e = .opposed ↔ Violated check_f96c7ddec92d_32 e :=
  conflict_iff _ _
example : tests check_f96c7ddec92d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十一条（节选）　因社会公共利益需要拆迁华侨捐赠工程项目的，应当事先告知捐赠人，并通报原备案的侨务行政主管部门。
条件下的两项义务
-/
def check_cd9f468901c0_11 : Branch := ⟨.dd, "因社会公共利益需要拆迁华侨捐赠工程项目的", "", "事先告知捐赠人", "通报原备案的侨务行政主管部门"⟩
theorem rule_cd9f468901c0_11 (e) :
    evaluate check_cd9f468901c0_11 e = .opposed ↔ Violated check_cd9f468901c0_11 e :=
  conflict_iff _ _
example : tests check_cd9f468901c0_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十六条（节选）　对属于本部门、本组织职责的，应当及时处理，并及时反馈处理结果；
条件下的两项义务
-/
def check_ce186ae79d0c_36 : Branch := ⟨.dd, "对属于本部门、本组织职责的", "", "及时处理", "及时反馈处理结果"⟩
theorem rule_ce186ae79d0c_36 (e) :
    evaluate check_ce186ae79d0c_36 e = .opposed ↔ Violated check_ce186ae79d0c_36 e :=
  conflict_iff _ _
example : tests check_ce186ae79d0c_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十二条（节选）　采砂单位或者个人应当依照批准的采砂范围、数量、方式进行开采，不得破坏河床、河岸、蓄水河坝、桥梁和流域生态环境。
义务与禁止
-/
def check_85a1932dad39_22 : Branch := ⟨.db, "", "采砂单位或者个人", "依照批准的采砂范围、数量、方式进行开采", "破坏河床、河岸、蓄水河坝、桥梁和流域生态环境"⟩
theorem rule_85a1932dad39_22 (e) :
    evaluate check_85a1932dad39_22 e = .opposed ↔ Violated check_85a1932dad39_22 e :=
  conflict_iff _ _
example : tests check_85a1932dad39_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十五条（节选）　流动人口在现居住地参加选举的，户籍所在地选举委员会应当及时为其开具选民资格证明；
分句条件义务
-/
def check_0c99e12c1a6d_25 : Branch := ⟨.d, "流动人口在现居住地参加选举的", "户籍所在地选举委员会", "及时为其开具选民资格证明", ""⟩
theorem rule_0c99e12c1a6d_25 (e) :
    evaluate check_0c99e12c1a6d_25 e = .opposed ↔ Violated check_0c99e12c1a6d_25 e :=
  conflict_iff _ _
example : tests check_0c99e12c1a6d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十二条（节选）　监票人、选举工作人员不得围观选民填写选票，不得代投选票。
两项禁止
-/
def check_0c99e12c1a6d_42 : Branch := ⟨.bb, "", "监票人、选举工作人员", "围观选民填写选票", "代投选票"⟩
theorem rule_0c99e12c1a6d_42 (e) :
    evaluate check_0c99e12c1a6d_42 e = .opposed ↔ Violated check_0c99e12c1a6d_42 e :=
  conflict_iff _ _
example : tests check_0c99e12c1a6d_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十九条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_615757c8efba_29 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_615757c8efba_29 (e) :
    evaluate check_615757c8efba_29 e = .opposed ↔ Violated check_615757c8efba_29 e :=
  conflict_iff _ _
example : tests check_615757c8efba_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十四条（节选）　县级以上人民政府财政等主管部门在预算编制过程中，应当通过座谈会、通报会或邀请本级人大代表视察等方式，听取本级人大代表意见建议。
分句条件义务
-/
def check_3becb9c2f46d_14 : Branch := ⟨.d, "县级以上人民政府财政等主管部门在预算编制过程中", "", "通过座谈会、通报会或邀请本级人大代表视察等方式，听取本级人大代表意见建议", ""⟩
theorem rule_3becb9c2f46d_14 (e) :
    evaluate check_3becb9c2f46d_14 e = .opposed ↔ Violated check_3becb9c2f46d_14 e :=
  conflict_iff _ _
example : tests check_3becb9c2f46d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第七条（节选）　不能按期结案的，应当说明原因和预计结案时间。
分句条件义务
-/
def check_c556b32112ac_7 : Branch := ⟨.d, "不能按期结案的", "", "说明原因和预计结案时间", ""⟩
theorem rule_c556b32112ac_7 (e) :
    evaluate check_c556b32112ac_7 e = .opposed ↔ Violated check_c556b32112ac_7 e :=
  conflict_iff _ _
example : tests check_c556b32112ac_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十八条（节选）　因结算水表故障导致无法正常计量的，应当按照合同约定的方式估算水费；
分句条件义务
-/
def check_f50b929bac03_28 : Branch := ⟨.d, "因结算水表故障导致无法正常计量的", "", "按照合同约定的方式估算水费", ""⟩
theorem rule_f50b929bac03_28 (e) :
    evaluate check_f50b929bac03_28 e = .opposed ↔ Violated check_f50b929bac03_28 e :=
  conflict_iff _ _
example : tests check_f50b929bac03_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第六条（节选）　单位和个人应当尊重城乡容貌和环境卫生作业人员的劳动，不得妨碍、阻挠城乡容貌和环境卫生作业人员履行职责。
义务与禁止
-/
def check_062b51c15ee9_6 : Branch := ⟨.db, "", "单位和个人", "尊重城乡容貌和环境卫生作业人员的劳动", "妨碍、阻挠城乡容貌和环境卫生作业人员履行职责"⟩
theorem rule_062b51c15ee9_6 (e) :
    evaluate check_062b51c15ee9_6 e = .opposed ↔ Violated check_062b51c15ee9_6 e :=
  conflict_iff _ _
example : tests check_062b51c15ee9_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第二十九条（节选）　新区开发、旧城区改建、住宅区建设以及其他大型公用建筑建设时，应当按照规划要求配套建设公共厕所、垃圾中转站等公共环境卫生设施，并与主体工程同时设计、同时建设、同时交付使用。
条件下的两项义务
-/
def check_062b51c15ee9_29 : Branch := ⟨.dd, "新区开发、旧城区改建、住宅区建设以及其他大型公用建筑建设时", "", "按照规划要求配套建设公共厕所、垃圾中转站等公共环境卫生设施", "与主体工程同时设计、同时建设、同时交付使用"⟩
theorem rule_062b51c15ee9_29 (e) :
    evaluate check_062b51c15ee9_29 e = .opposed ↔ Violated check_062b51c15ee9_29 e :=
  conflict_iff _ _
example : tests check_062b51c15ee9_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十一条（节选）　有条件的，应当依照规划一次性建成统一管线通道（包括地沟和地面管架），再向各管线的产权单位收取管线通道使用费。
分句条件义务
-/
def check_814bb514de71_11 : Branch := ⟨.d, "有条件的", "", "依照规划一次性建成统一管线通道（包括地沟和地面管架），再向各管线的产权单位收取管线通道使用费", ""⟩
theorem rule_814bb514de71_11 (e) :
    evaluate check_814bb514de71_11 e = .opposed ↔ Violated check_814bb514de71_11 e :=
  conflict_iff _ _
example : tests check_814bb514de71_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十一条（节选）　车辆、船只通过桥涵时，必须按标志牌的规定行驶，遵守限载、限速、限高、限宽等规定。
分句条件义务
-/
def check_814bb514de71_31 : Branch := ⟨.d, "车辆、船只通过桥涵时", "", "按标志牌的规定行驶，遵守限载、限速、限高、限宽等规定", ""⟩
theorem rule_814bb514de71_31 (e) :
    evaluate check_814bb514de71_31 e = .opposed ↔ Violated check_814bb514de71_31 e :=
  conflict_iff _ _
example : tests check_814bb514de71_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十条（节选）　确需填堵或者废除的，应当经水行政主管部门审查同意，并报市、县、自治县人民政府批准。
条件下的两项义务
-/
def check_814bb514de71_40 : Branch := ⟨.dd, "确需填堵或者废除的", "", "经水行政主管部门审查同意", "报市、县、自治县人民政府批准"⟩
theorem rule_814bb514de71_40 (e) :
    evaluate check_814bb514de71_40 e = .opposed ↔ Violated check_814bb514de71_40 e :=
  conflict_iff _ _
example : tests check_814bb514de71_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十五条（节选）　新建、改建、扩建城市道路和开发小区道路时，建设单位应当同时配套建设道路照明设施，并与主体工程同时交付使用。
条件下的两项义务
-/
def check_814bb514de71_45 : Branch := ⟨.dd, "新建、改建、扩建城市道路和开发小区道路时", "建设单位", "同时配套建设道路照明设施", "与主体工程同时交付使用"⟩
theorem rule_814bb514de71_45 (e) :
    evaluate check_814bb514de71_45 e = .opposed ↔ Violated check_814bb514de71_45 e :=
  conflict_iff _ _
example : tests check_814bb514de71_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十三条（节选）　用人单位应当如实提供从业人员名册、工资发放表、财务会计帐册等基本医疗保险所需资料，不得伪造、变造、谎报、瞒报或者隐匿。
义务与禁止
-/
def check_42f4603e0bfc_13 : Branch := ⟨.db, "", "用人单位", "如实提供从业人员名册、工资发放表、财务会计帐册等基本医疗保险所需资料", "伪造、变造、谎报、瞒报或者隐匿"⟩
theorem rule_42f4603e0bfc_13 (e) :
    evaluate check_42f4603e0bfc_13 e = .opposed ↔ Violated check_42f4603e0bfc_13 e :=
  conflict_iff _ _
example : tests check_42f4603e0bfc_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十七条（节选）　参保人在定点医药机构就医或者购买药品、医疗器械和医用耗材时，定点医药机构必须向参保人告知有关医药服务是否属于基本医疗保险范围，并告知收费明细情况。
条件下的两项义务
-/
def check_42f4603e0bfc_37 : Branch := ⟨.dd, "参保人在定点医药机构就医或者购买药品、医疗器械和医用耗材时", "定点医药机构", "向参保人告知有关医药服务是否属于基本医疗保险范围", "告知收费明细情况"⟩
theorem rule_42f4603e0bfc_37 (e) :
    evaluate check_42f4603e0bfc_37 e = .opposed ↔ Violated check_42f4603e0bfc_37 e :=
  conflict_iff _ _
example : tests check_42f4603e0bfc_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十条（节选）　已由个人支付的，应当退还本人；
分句条件义务
-/
def check_42f4603e0bfc_40 : Branch := ⟨.d, "已由个人支付的", "", "退还本人", ""⟩
theorem rule_42f4603e0bfc_40 (e) :
    evaluate check_42f4603e0bfc_40 e = .opposed ↔ Violated check_42f4603e0bfc_40 e :=
  conflict_iff _ _
example : tests check_42f4603e0bfc_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十一条（节选）　定点医药机构和其他当事人应当如实提供医疗处方（医嘱）、诊疗报告单、病案、费用收据等有关资料，不得伪造、变造、谎报、瞒报或者隐匿。
义务与禁止
-/
def check_42f4603e0bfc_41 : Branch := ⟨.db, "", "定点医药机构和其他当事人", "如实提供医疗处方（医嘱）、诊疗报告单、病案、费用收据等有关资料", "伪造、变造、谎报、瞒报或者隐匿"⟩
theorem rule_42f4603e0bfc_41 (e) :
    evaluate check_42f4603e0bfc_41 e = .opposed ↔ Violated check_42f4603e0bfc_41 e :=
  conflict_iff _ _
example : tests check_42f4603e0bfc_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十八条（节选）　高于其实际工资的，用人单位不得截留。
分句条件禁止
-/
def check_fb8c9920aa3f_18 : Branch := ⟨.b, "高于其实际工资的", "用人单位", "截留", ""⟩
theorem rule_fb8c9920aa3f_18 (e) :
    evaluate check_fb8c9920aa3f_18 e = .opposed ↔ Violated check_fb8c9920aa3f_18 e :=
  conflict_iff _ _
example : tests check_fb8c9920aa3f_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十七条（节选）　园林绿化主管部门审批前，应当将移植原因和株数在移植现场公示，接受公众监督；
分句条件义务
-/
def check_aeadc4615c3a_27 : Branch := ⟨.d, "园林绿化主管部门审批前", "", "将移植原因和株数在移植现场公示，接受公众监督", ""⟩
theorem rule_aeadc4615c3a_27 (e) :
    evaluate check_aeadc4615c3a_27 e = .opposed ↔ Violated check_aeadc4615c3a_27 e :=
  conflict_iff _ _
example : tests check_aeadc4615c3a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十二条（节选）　当事人在纠纷解决过程中符合法律援助条件的，法律援助机构应当依法提供法律援助；
分句条件义务
-/
def check_efdd6ec6e3bf_42 : Branch := ⟨.d, "当事人在纠纷解决过程中符合法律援助条件的", "法律援助机构", "依法提供法律援助", ""⟩
theorem rule_efdd6ec6e3bf_42 (e) :
    evaluate check_efdd6ec6e3bf_42 e = .opposed ↔ Violated check_efdd6ec6e3bf_42 e :=
  conflict_iff _ _
example : tests check_efdd6ec6e3bf_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十条（节选）　因商业用途需采集个人信息的，大数据生产经营单位应当申明采集的目的、用途和具体信息等，并取得被采集人的同意。
条件下的两项义务
-/
def check_9693e8ff41f2_20 : Branch := ⟨.dd, "因商业用途需采集个人信息的", "大数据生产经营单位", "申明采集的目的、用途和具体信息等", "取得被采集人的同意"⟩
theorem rule_9693e8ff41f2_20 (e) :
    evaluate check_9693e8ff41f2_20 e = .opposed ↔ Violated check_9693e8ff41f2_20 e :=
  conflict_iff _ _
example : tests check_9693e8ff41f2_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十二条（节选）　用人单位应当按照国家有关规定执行干部职工退休制度，不得作出歧视妇女的规定。
义务与禁止
-/
def check_ca28d14acef3_12 : Branch := ⟨.db, "", "用人单位", "按照国家有关规定执行干部职工退休制度", "作出歧视妇女的规定"⟩
theorem rule_ca28d14acef3_12 (e) :
    evaluate check_ca28d14acef3_12 e = .opposed ↔ Violated check_ca28d14acef3_12 e :=
  conflict_iff _ _
example : tests check_ca28d14acef3_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第九条（节选）　教育行政部门和学校不得采取或者变相采取考试、测试、面试等形式选择学生，不得将各种竞赛成绩和各类考级证书等作为入学、编班和升学的依据。
两项禁止
-/
def check_ad1ec645f7f7_9 : Branch := ⟨.bb, "", "教育行政部门和学校", "采取或者变相采取考试、测试、面试等形式选择学生", "将各种竞赛成绩和各类考级证书等作为入学、编班和升学的依据"⟩
theorem rule_ad1ec645f7f7_9 (e) :
    evaluate check_ad1ec645f7f7_9 e = .opposed ↔ Violated check_ad1ec645f7f7_9 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第十一条（节选）　父母或者其他监护人应当配合学校加强对适龄儿童、少年的教育和管理，不得使其监护的接受义务教育的学生辍学。
义务与禁止
-/
def check_ad1ec645f7f7_11 : Branch := ⟨.db, "", "父母或者其他监护人", "配合学校加强对适龄儿童、少年的教育和管理", "使其监护的接受义务教育的学生辍学"⟩
theorem rule_ad1ec645f7f7_11 (e) :
    evaluate check_ad1ec645f7f7_11 e = .opposed ↔ Violated check_ad1ec645f7f7_11 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第十九条（节选）　县级以上人民政府及其教育行政部门不得以任何名义改变或者变相改变公办学校的性质，不得利用财政性经费举办民办学校。
两项禁止
-/
def check_ad1ec645f7f7_19 : Branch := ⟨.bb, "", "县级以上人民政府及其教育行政部门", "以任何名义改变或者变相改变公办学校的性质", "利用财政性经费举办民办学校"⟩
theorem rule_ad1ec645f7f7_19 (e) :
    evaluate check_ad1ec645f7f7_19 e = .opposed ↔ Violated check_ad1ec645f7f7_19 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十七条（节选）　任何单位不得占用教师编制，不得安排教师从事与教育教学无关的工作。
两项禁止
-/
def check_ad1ec645f7f7_27 : Branch := ⟨.bb, "", "任何单位", "占用教师编制", "安排教师从事与教育教学无关的工作"⟩
theorem rule_ad1ec645f7f7_27 (e) :
    evaluate check_ad1ec645f7f7_27 e = .opposed ↔ Violated check_ad1ec645f7f7_27 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第三十一条（节选）　经培训仍不能胜任教育教学工作的，应当调离教师岗位或者予以辞退。
分句条件义务
-/
def check_ad1ec645f7f7_31 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教师岗位或者予以辞退", ""⟩
theorem rule_ad1ec645f7f7_31 (e) :
    evaluate check_ad1ec645f7f7_31 e = .opposed ↔ Violated check_ad1ec645f7f7_31 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第三十五条（节选）　学校不得组织有偿补课，不得举办向学生收费的各类补习班、辅导班和培训班。
两项禁止
-/
def check_ad1ec645f7f7_35 : Branch := ⟨.bb, "", "学校", "组织有偿补课", "举办向学生收费的各类补习班、辅导班和培训班"⟩
theorem rule_ad1ec645f7f7_35 (e) :
    evaluate check_ad1ec645f7f7_35 e = .opposed ↔ Violated check_ad1ec645f7f7_35 e :=
  conflict_iff _ _
example : tests check_ad1ec645f7f7_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十七条（节选）　当事人书面申请调解的，应当填写人民调解申请书；
分句条件义务
-/
def check_78e0ec4873ab_17 : Branch := ⟨.d, "当事人书面申请调解的", "", "填写人民调解申请书", ""⟩
theorem rule_78e0ec4873ab_17 (e) :
    evaluate check_78e0ec4873ab_17 e = .opposed ↔ Violated check_78e0ec4873ab_17 e :=
  conflict_iff _ _
example : tests check_78e0ec4873ab_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十二条（节选）　回访发现当事人无正当理由不履行调解协议的，应当督促其履行；
分句条件义务
-/
def check_78e0ec4873ab_32 : Branch := ⟨.d, "回访发现当事人无正当理由不履行调解协议的", "", "督促其履行", ""⟩
theorem rule_78e0ec4873ab_32 (e) :
    evaluate check_78e0ec4873ab_32 e = .opposed ↔ Violated check_78e0ec4873ab_32 e :=
  conflict_iff _ _
example : tests check_78e0ec4873ab_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第四条（节选）　各级人民政府应当将农村土地承包及承包合同管理工作经费列入本级财政预算，不得向农民收取。
义务与禁止
-/
def check_12f4262db827_4 : Branch := ⟨.db, "", "各级人民政府", "将农村土地承包及承包合同管理工作经费列入本级财政预算", "向农民收取"⟩
theorem rule_12f4262db827_4 (e) :
    evaluate check_12f4262db827_4 e = .opposed ↔ Violated check_12f4262db827_4 e :=
  conflict_iff _ _
example : tests check_12f4262db827_4 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十三条（节选）　本集体经济组织成员承包的，应当给予优惠。
分句条件义务
-/
def check_12f4262db827_13 : Branch := ⟨.d, "本集体经济组织成员承包的", "", "给予优惠", ""⟩
theorem rule_12f4262db827_13 (e) :
    evaluate check_12f4262db827_13 e = .opposed ↔ Violated check_12f4262db827_13 e :=
  conflict_iff _ _
example : tests check_12f4262db827_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十七条（节选）　对本办法施行前已经签订书面承包合同但未取得土地承包经营权证或者林权证的，市、县、自治县人民政府应当自本办法施行之日起3个月内向承包方颁发土地承包经营权证或者林权证。
分句条件义务
-/
def check_12f4262db827_17 : Branch := ⟨.d, "对本办法施行前已经签订书面承包合同但未取得土地承包经营权证或者林权证的", "市、县、自治县人民政府", "自本办法施行之日起3个月内向承包方颁发土地承包经营权证或者林权证", ""⟩
theorem rule_12f4262db827_17 (e) :
    evaluate check_12f4262db827_17 e = .opposed ↔ Violated check_12f4262db827_17 e :=
  conflict_iff _ _
example : tests check_12f4262db827_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十八条（节选）　以其他方式承包农村土地的，承包方应当自承包合同生效之日起30日内依法办理土地承包经营权证或者林权证；
分句条件义务
-/
def check_12f4262db827_18 : Branch := ⟨.d, "以其他方式承包农村土地的", "承包方", "自承包合同生效之日起30日内依法办理土地承包经营权证或者林权证", ""⟩
theorem rule_12f4262db827_18 (e) :
    evaluate check_12f4262db827_18 e = .opposed ↔ Violated check_12f4262db827_18 e :=
  conflict_iff _ _
example : tests check_12f4262db827_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十九条（节选）　承包方要求继续从事土地经营的，应当提前通知发包方，并给予代耕方适当的经济补偿。
条件下的两项义务
-/
def check_12f4262db827_29 : Branch := ⟨.dd, "承包方要求继续从事土地经营的", "", "提前通知发包方", "给予代耕方适当的经济补偿"⟩
theorem rule_12f4262db827_29 (e) :
    evaluate check_12f4262db827_29 e = .opposed ↔ Violated check_12f4262db827_29 e :=
  conflict_iff _ _
example : tests check_12f4262db827_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十条（节选）　市、县、自治县人民政府土地行政主管部门未全额支付征地补偿费的，不得使用被征土地，不得办理供地手续。
条件下的两项禁止
-/
def check_12f4262db827_30 : Branch := ⟨.bb, "市、县、自治县人民政府土地行政主管部门未全额支付征地补偿费的", "", "使用被征土地", "办理供地手续"⟩
theorem rule_12f4262db827_30 (e) :
    evaluate check_12f4262db827_30 e = .opposed ↔ Violated check_12f4262db827_30 e :=
  conflict_iff _ _
example : tests check_12f4262db827_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十一条（节选）　农村集体经济组织因非农业建设经依法批准占用本集体经济组织成员承包地的，集体经济组织应当在本办法第十条所列土地中给予调整；
分句条件义务
-/
def check_12f4262db827_31 : Branch := ⟨.d, "农村集体经济组织因非农业建设经依法批准占用本集体经济组织成员承包地的", "集体经济组织", "在本办法第十条所列土地中给予调整", ""⟩
theorem rule_12f4262db827_31 (e) :
    evaluate check_12f4262db827_31 e = .opposed ↔ Violated check_12f4262db827_31 e :=
  conflict_iff _ _
example : tests check_12f4262db827_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十九条（节选）　给他人造成损失的，应当承担损害赔偿等责任。
分句条件义务
-/
def check_12f4262db827_39 : Branch := ⟨.d, "给他人造成损失的", "", "承担损害赔偿等责任", ""⟩
theorem rule_12f4262db827_39 (e) :
    evaluate check_12f4262db827_39 e = .opposed ↔ Violated check_12f4262db827_39 e :=
  conflict_iff _ _
example : tests check_12f4262db827_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十二条（节选）　对存在严重家庭暴力危险、不适合调解的，应当及时向辖区公安派出所报告。
分句条件义务
-/
def check_e7f397a13336_12 : Branch := ⟨.d, "对存在严重家庭暴力危险、不适合调解的", "", "及时向辖区公安派出所报告", ""⟩
theorem rule_e7f397a13336_12 (e) :
    evaluate check_e7f397a13336_12 e = .opposed ↔ Violated check_e7f397a13336_12 e :=
  conflict_iff _ _
example : tests check_e7f397a13336_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十三条（节选）　对于不属于其职责范围的，应当及时移送有关部门处理。
分句条件义务
-/
def check_e7f397a13336_13 : Branch := ⟨.d, "对于不属于其职责范围的", "", "及时移送有关部门处理", ""⟩
theorem rule_e7f397a13336_13 (e) :
    evaluate check_e7f397a13336_13 e = .opposed ↔ Violated check_e7f397a13336_13 e :=
  conflict_iff _ _
example : tests check_e7f397a13336_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十五条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案，并提供必要的救助。
条件下的两项义务
-/
def check_e7f397a13336_15 : Branch := ⟨.dd, "学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的", "", "及时向公安机关报案", "提供必要的救助"⟩
theorem rule_e7f397a13336_15 (e) :
    evaluate check_e7f397a13336_15 e = .opposed ↔ Violated check_e7f397a13336_15 e :=
  conflict_iff _ _
example : tests check_e7f397a13336_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第七条（节选）　监督工作年度计划调整的，人大常委会办事机构应当及时通知本级人大常委会组成人员和本级人民政府、人民法院、人民检察院，并抄送有关机关。
条件下的两项义务
-/
def check_2bb9efee1002_7 : Branch := ⟨.dd, "监督工作年度计划调整的", "人大常委会办事机构", "及时通知本级人大常委会组成人员和本级人民政府、人民法院、人民检察院", "抄送有关机关"⟩
theorem rule_2bb9efee1002_7 (e) :
    evaluate check_2bb9efee1002_7 e = .opposed ↔ Violated check_2bb9efee1002_7 e :=
  conflict_iff _ _
example : tests check_2bb9efee1002_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十八条（节选）　人大常委会对专项工作报告以及审议意见的研究处理情况报告作出决议的，本级人民政府、人民法院、人民检察院应当在决议规定的期限内，将贯彻落实决议情况向人大常委会报告。
分句条件义务
-/
def check_2bb9efee1002_48 : Branch := ⟨.d, "人大常委会对专项工作报告以及审议意见的研究处理情况报告作出决议的", "本级人民政府、人民法院、人民检察院", "在决议规定的期限内，将贯彻落实决议情况向人大常委会报告", ""⟩
theorem rule_2bb9efee1002_48 (e) :
    evaluate check_2bb9efee1002_48 e = .opposed ↔ Violated check_2bb9efee1002_48 e :=
  conflict_iff _ _
example : tests check_2bb9efee1002_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十五条（节选）　测试工作人员违反测试规定的，测试机构应当给予批评教育；
分句条件义务
-/
def check_93a2bf78f879_25 : Branch := ⟨.d, "测试工作人员违反测试规定的", "测试机构", "给予批评教育", ""⟩
theorem rule_93a2bf78f879_25 (e) :
    evaluate check_93a2bf78f879_25 e = .opposed ↔ Violated check_93a2bf78f879_25 e :=
  conflict_iff _ _
example : tests check_93a2bf78f879_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十三条（节选）　发现未成年人有严重心理行为问题或者可能患有精神障碍的，应当立即告知未成年人的父母或者其他监护人送相关专业机构诊治。
分句条件义务
-/
def check_99cf8c9b3150_23 : Branch := ⟨.d, "发现未成年人有严重心理行为问题或者可能患有精神障碍的", "", "立即告知未成年人的父母或者其他监护人送相关专业机构诊治", ""⟩
theorem rule_99cf8c9b3150_23 (e) :
    evaluate check_99cf8c9b3150_23 e = .opposed ↔ Violated check_99cf8c9b3150_23 e :=
  conflict_iff _ _
example : tests check_99cf8c9b3150_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第八条（节选）　需要提交村民会议或者村民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_c0a2890281fb_8 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_c0a2890281fb_8 (e) :
    evaluate check_c0a2890281fb_8 e = .opposed ↔ Violated check_c0a2890281fb_8 e :=
  conflict_iff _ _
example : tests check_c0a2890281fb_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十一条（节选）　村民会议或者村民代表会议过半数成员认为会议主持人与讨论的内容有利害关系、可能对会议决定产生不利影响的，村民委员会应当另行确定主持人；
分句条件义务
-/
def check_c0a2890281fb_21 : Branch := ⟨.d, "村民会议或者村民代表会议过半数成员认为会议主持人与讨论的内容有利害关系、可能对会议决定产生不利影响的", "村民委员会", "另行确定主持人", ""⟩
theorem rule_c0a2890281fb_21 (e) :
    evaluate check_c0a2890281fb_21 e = .opposed ↔ Violated check_c0a2890281fb_21 e :=
  conflict_iff _ _
example : tests check_c0a2890281fb_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十二条（节选）　侵害村民或者其他公民、法人、社会组织合法权益的，应当依法承担侵权责任。
分句条件义务
-/
def check_c0a2890281fb_22 : Branch := ⟨.d, "侵害村民或者其他公民、法人、社会组织合法权益的", "", "依法承担侵权责任", ""⟩
theorem rule_c0a2890281fb_22 (e) :
    evaluate check_c0a2890281fb_22 e = .opposed ↔ Violated check_c0a2890281fb_22 e :=
  conflict_iff _ _
example : tests check_c0a2890281fb_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第十二条（节选）　在二十五度以上陡坡地和二十度以上直接面向水库集水区的荒坡地造林的，应当优先建设生态公益林；
分句条件义务
-/
def check_1a0fea2e80a9_12 : Branch := ⟨.d, "在二十五度以上陡坡地和二十度以上直接面向水库集水区的荒坡地造林的", "", "优先建设生态公益林", ""⟩
theorem rule_1a0fea2e80a9_12 (e) :
    evaluate check_1a0fea2e80a9_12 e = .opposed ↔ Violated check_1a0fea2e80a9_12 e :=
  conflict_iff _ _
example : tests check_1a0fea2e80a9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第九条（节选）　通过申请审批方式取得海域使用权的，自然资源和规划主管部门应当在作出行政许可决定前，向社会公示行政许可事项。
分句条件义务
-/
def check_8cd26a304bbc_9 : Branch := ⟨.d, "通过申请审批方式取得海域使用权的", "自然资源和规划主管部门", "在作出行政许可决定前，向社会公示行政许可事项", ""⟩
theorem rule_8cd26a304bbc_9 (e) :
    evaluate check_8cd26a304bbc_9 e = .opposed ↔ Violated check_8cd26a304bbc_9 e :=
  conflict_iff _ _
example : tests check_8cd26a304bbc_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十四条（节选）　在生态保护红线内新增用海审批的，应当按照规定进行符合生态保护红线内允许有限人为活动的认定或者不可避让论证；
分句条件义务
-/
def check_8cd26a304bbc_14 : Branch := ⟨.d, "在生态保护红线内新增用海审批的", "", "按照规定进行符合生态保护红线内允许有限人为活动的认定或者不可避让论证", ""⟩
theorem rule_8cd26a304bbc_14 (e) :
    evaluate check_8cd26a304bbc_14 e = .opposed ↔ Violated check_8cd26a304bbc_14 e :=
  conflict_iff _ _
example : tests check_8cd26a304bbc_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十一条（节选）　依法减缴或者免缴海域使用金的，应当同时向省人民政府财政部门、自然资源和规划主管部门提交海域使用金减免申请和有关证明材料；
分句条件义务
-/
def check_8cd26a304bbc_21 : Branch := ⟨.d, "依法减缴或者免缴海域使用金的", "", "同时向省人民政府财政部门、自然资源和规划主管部门提交海域使用金减免申请和有关证明材料", ""⟩
theorem rule_8cd26a304bbc_21 (e) :
    evaluate check_8cd26a304bbc_21 e = .opposed ↔ Violated check_8cd26a304bbc_21 e :=
  conflict_iff _ _
example : tests check_8cd26a304bbc_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第十三条（节选）　在水利工程设施保护范围内从事养殖、捕捞以及其他渔业生产活动的，应当征得人民政府水行政主管部门同意，并保证水利工程设施安全。
条件下的两项义务
-/
def check_0e1f08581592_13 : Branch := ⟨.dd, "在水利工程设施保护范围内从事养殖、捕捞以及其他渔业生产活动的", "", "征得人民政府水行政主管部门同意", "保证水利工程设施安全"⟩
theorem rule_0e1f08581592_13 (e) :
    evaluate check_0e1f08581592_13 e = .opposed ↔ Violated check_0e1f08581592_13 e :=
  conflict_iff _ _
example : tests check_0e1f08581592_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十八条（节选）　持有特许渔业许可证的，应当按照批准的作业类型、指定的时间、海域生产，并遵守保护区的有关规定。
条件下的两项义务
-/
def check_0e1f08581592_28 : Branch := ⟨.dd, "持有特许渔业许可证的", "", "按照批准的作业类型、指定的时间、海域生产", "遵守保护区的有关规定"⟩
theorem rule_0e1f08581592_28 (e) :
    evaluate check_0e1f08581592_28 e = .opposed ↔ Violated check_0e1f08581592_28 e :=
  conflict_iff _ _
example : tests check_0e1f08581592_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十八条（节选）　任何单位和个人应当使用具备危险货物运输资格的车辆运输危险货物，不得将危险货物交付不具备危险货物运输资格的运输单位或者驾驶人承运。
义务与禁止
-/
def check_e83476478a4d_38 : Branch := ⟨.db, "", "任何单位和个人", "使用具备危险货物运输资格的车辆运输危险货物", "将危险货物交付不具备危险货物运输资格的运输单位或者驾驶人承运"⟩
theorem rule_e83476478a4d_38 (e) :
    evaluate check_e83476478a4d_38 e = .opposed ↔ Violated check_e83476478a4d_38 e :=
  conflict_iff _ _
example : tests check_e83476478a4d_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十条（节选）　驾驶人应当督促乘坐人员佩戴安全头盔，不得在乘坐人员未按照规定佩戴安全头盔时驾驶摩托车。
义务与禁止
-/
def check_e83476478a4d_40 : Branch := ⟨.db, "", "驾驶人", "督促乘坐人员佩戴安全头盔", "在乘坐人员未按照规定佩戴安全头盔时驾驶摩托车"⟩
theorem rule_e83476478a4d_40 (e) :
    evaluate check_e83476478a4d_40 e = .opposed ↔ Violated check_e83476478a4d_40 e :=
  conflict_iff _ _
example : tests check_e83476478a4d_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十五条（节选）　交通事故造成人员伤亡的，医疗机构应当对受伤人员先行抢救，不得因抢救费用未支付而推诿、拒绝、拖延救治。
条件下的义务与禁止
-/
def check_e83476478a4d_45 : Branch := ⟨.db, "交通事故造成人员伤亡的", "医疗机构", "对受伤人员先行抢救", "因抢救费用未支付而推诿、拒绝、拖延救治"⟩
theorem rule_e83476478a4d_45 (e) :
    evaluate check_e83476478a4d_45 e = .opposed ↔ Violated check_e83476478a4d_45 e :=
  conflict_iff _ _
example : tests check_e83476478a4d_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十六条（节选）　任何组织和个人不得拒绝、阻碍审计人员依法执行职务，不得威胁、打击报复审计人员。
两项禁止
-/
def check_c1ad6430e66b_16 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍审计人员依法执行职务", "威胁、打击报复审计人员"⟩
theorem rule_c1ad6430e66b_16 (e) :
    evaluate check_c1ad6430e66b_16 e = .opposed ↔ Violated check_c1ad6430e66b_16 e :=
  conflict_iff _ _
example : tests check_c1ad6430e66b_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十七条（节选）　审计人员应当保持审计的独立性，不得参与被审计单位的经营管理活动。
义务与禁止
-/
def check_c1ad6430e66b_17 : Branch := ⟨.db, "", "审计人员", "保持审计的独立性", "参与被审计单位的经营管理活动"⟩
theorem rule_c1ad6430e66b_17 (e) :
    evaluate check_c1ad6430e66b_17 e = .opposed ↔ Violated check_c1ad6430e66b_17 e :=
  conflict_iff _ _
example : tests check_c1ad6430e66b_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十八条（节选）　适龄公民或者受其委托者在办理兵役登记时，应当如实反映本人或者委托人的情况，不得隐瞒或者弄虚作假；
条件下的义务与禁止
-/
def check_01ae8465a5f7_18 : Branch := ⟨.db, "适龄公民或者受其委托者在办理兵役登记时", "", "如实反映本人或者委托人的情况", "隐瞒或者弄虚作假"⟩
theorem rule_01ae8465a5f7_18 (e) :
    evaluate check_01ae8465a5f7_18 e = .opposed ↔ Violated check_01ae8465a5f7_18 e :=
  conflict_iff _ _
example : tests check_01ae8465a5f7_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十一条（节选）　在审定兵员时，应当依据各军兵种对兵员的要求，批准身体、政治、文化、年龄合格的公民入伍。
分句条件义务
-/
def check_01ae8465a5f7_31 : Branch := ⟨.d, "在审定兵员时", "", "依据各军兵种对兵员的要求，批准身体、政治、文化、年龄合格的公民入伍", ""⟩
theorem rule_01ae8465a5f7_31 (e) :
    evaluate check_01ae8465a5f7_31 e = .opposed ↔ Violated check_01ae8465a5f7_31 e :=
  conflict_iff _ _
example : tests check_01ae8465a5f7_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十二条（节选）　对确实不符合服现役条件的，应当予以调换。
分句条件义务
-/
def check_01ae8465a5f7_32 : Branch := ⟨.d, "对确实不符合服现役条件的", "", "予以调换", ""⟩
theorem rule_01ae8465a5f7_32 (e) :
    evaluate check_01ae8465a5f7_32 e = .opposed ↔ Violated check_01ae8465a5f7_32 e :=
  conflict_iff _ _
example : tests check_01ae8465a5f7_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第七条（节选）　未作规定的，不得委托执收。
分句条件禁止
-/
def check_0c926f0b3f59_7 : Branch := ⟨.b, "未作规定的", "", "委托执收", ""⟩
theorem rule_0c926f0b3f59_7 (e) :
    evaluate check_0c926f0b3f59_7 e = .opposed ↔ Violated check_0c926f0b3f59_7 e :=
  conflict_iff _ _
example : tests check_0c926f0b3f59_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十三条（节选）　有关部门接到举报后，应当立即处理；
分句条件义务
-/
def check_de2f62edfbfe_13 : Branch := ⟨.d, "有关部门接到举报后", "", "立即处理", ""⟩
theorem rule_de2f62edfbfe_13 (e) :
    evaluate check_de2f62edfbfe_13 e = .opposed ↔ Violated check_de2f62edfbfe_13 e :=
  conflict_iff _ _
example : tests check_de2f62edfbfe_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十六条（节选）　经复核达不到要求的，应当根据具体情况，作出警告、通报批评、降低或者取消等级的处理。
分句条件义务
-/
def check_1b2cdf90fd3b_36 : Branch := ⟨.d, "经复核达不到要求的", "", "根据具体情况，作出警告、通报批评、降低或者取消等级的处理", ""⟩
theorem rule_1b2cdf90fd3b_36 (e) :
    evaluate check_1b2cdf90fd3b_36 e = .opposed ↔ Violated check_1b2cdf90fd3b_36 e :=
  conflict_iff _ _
example : tests check_1b2cdf90fd3b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十八条（节选）　旅游景区经营者应当如实提供有关情况和材料，不得阻扰或者妨碍执法人员依法履行职责。
义务与禁止
-/
def check_1b2cdf90fd3b_38 : Branch := ⟨.db, "", "旅游景区经营者", "如实提供有关情况和材料", "阻扰或者妨碍执法人员依法履行职责"⟩
theorem rule_1b2cdf90fd3b_38 (e) :
    evaluate check_1b2cdf90fd3b_38 e = .opposed ↔ Violated check_1b2cdf90fd3b_38 e :=
  conflict_iff _ _
example : tests check_1b2cdf90fd3b_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十四条（节选）　对博鳌亚洲论坛、航天发射、国际赛事等大型活动需要无线电安全保障的，主办单位或者承办单位应当向省人民政府无线电主管部门提出保障需求，并提供场所、电力等条件。
条件下的两项义务
-/
def check_f42452526143_34 : Branch := ⟨.dd, "对博鳌亚洲论坛、航天发射、国际赛事等大型活动需要无线电安全保障的", "主办单位或者承办单位", "向省人民政府无线电主管部门提出保障需求", "提供场所、电力等条件"⟩
theorem rule_f42452526143_34 (e) :
    evaluate check_f42452526143_34 e = .opposed ↔ Violated check_f42452526143_34 e :=
  conflict_iff _ _
example : tests check_f42452526143_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十七条（节选）　因重大工程建设确需搬迁无线电台（站）的，建设单位应当承担搬迁费用，并对因此造成的损失予以赔偿。
条件下的两项义务
-/
def check_f42452526143_37 : Branch := ⟨.dd, "因重大工程建设确需搬迁无线电台（站）的", "建设单位", "承担搬迁费用", "对因此造成的损失予以赔偿"⟩
theorem rule_f42452526143_37 (e) :
    evaluate check_f42452526143_37 e = .opposed ↔ Violated check_f42452526143_37 e :=
  conflict_iff _ _
example : tests check_f42452526143_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十九条（节选）　不能达成一致意见的，省人民政府无线电主管部门应当及时协调处理。
分句条件义务
-/
def check_f42452526143_39 : Branch := ⟨.d, "不能达成一致意见的", "省人民政府无线电主管部门", "及时协调处理", ""⟩
theorem rule_f42452526143_39 (e) :
    evaluate check_f42452526143_39 e = .opposed ↔ Violated check_f42452526143_39 e :=
  conflict_iff _ _
example : tests check_f42452526143_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十二条（节选）　干扰无法消除的，应当将干扰的相关信息提交省人民政府无线电主管部门处理。
分句条件义务
-/
def check_f42452526143_42 : Branch := ⟨.d, "干扰无法消除的", "", "将干扰的相关信息提交省人民政府无线电主管部门处理", ""⟩
theorem rule_f42452526143_42 (e) :
    evaluate check_f42452526143_42 e = .opposed ↔ Violated check_f42452526143_42 e :=
  conflict_iff _ _
example : tests check_f42452526143_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十条（节选）　开展体育锻炼和户外活动时，应当给予患有心脏病、哮喘、癫痫等疾病或者具有过敏等特异体质的未成年人相应照顾；
分句条件义务
-/
def check_211c1696d7b9_20 : Branch := ⟨.d, "开展体育锻炼和户外活动时", "", "给予患有心脏病、哮喘、癫痫等疾病或者具有过敏等特异体质的未成年人相应照顾", ""⟩
theorem rule_211c1696d7b9_20 (e) :
    evaluate check_211c1696d7b9_20 e = .opposed ↔ Violated check_211c1696d7b9_20 e :=
  conflict_iff _ _
example : tests check_211c1696d7b9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十八条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_211c1696d7b9_38 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_211c1696d7b9_38 (e) :
    evaluate check_211c1696d7b9_38 e = .opposed ↔ Violated check_211c1696d7b9_38 e :=
  conflict_iff _ _
example : tests check_211c1696d7b9_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十六条（节选）　选举结果全部无效的，应当重新选举；
分句条件义务
-/
def check_95be9d924bec_36 : Branch := ⟨.d, "选举结果全部无效的", "", "重新选举", ""⟩
theorem rule_95be9d924bec_36 (e) :
    evaluate check_95be9d924bec_36 e = .opposed ↔ Violated check_95be9d924bec_36 e :=
  conflict_iff _ _
example : tests check_95be9d924bec_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十一条（节选）　已经种植的，应当自本规定施行之日起2年内退耕还林，恢复植被。
分句条件义务
-/
def check_112288aac7f6_21 : Branch := ⟨.d, "已经种植的", "", "自本规定施行之日起2年内退耕还林，恢复植被", ""⟩
theorem rule_112288aac7f6_21 (e) :
    evaluate check_112288aac7f6_21 e = .opposed ↔ Violated check_112288aac7f6_21 e :=
  conflict_iff _ _
example : tests check_112288aac7f6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十三条（节选）　在松涛水库保护范围内因采伐林木、修建道路等生产建设活动造成水土流失或者严重水土流失隐患的，应当限期治理；
分句条件义务
-/
def check_112288aac7f6_23 : Branch := ⟨.d, "在松涛水库保护范围内因采伐林木、修建道路等生产建设活动造成水土流失或者严重水土流失隐患的", "", "限期治理", ""⟩
theorem rule_112288aac7f6_23 (e) :
    evaluate check_112288aac7f6_23 e = .opposed ↔ Violated check_112288aac7f6_23 e :=
  conflict_iff _ _
example : tests check_112288aac7f6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十三条（节选）　销售转基因林木种子的，应当使用明显的文字标注，并提示使用时的安全控制措施。
条件下的两项义务
-/
def check_b74b4ce88ee8_23 : Branch := ⟨.dd, "销售转基因林木种子的", "", "使用明显的文字标注", "提示使用时的安全控制措施"⟩
theorem rule_b74b4ce88ee8_23 (e) :
    evaluate check_b74b4ce88ee8_23 e = .opposed ↔ Violated check_b74b4ce88ee8_23 e :=
  conflict_iff _ _
example : tests check_b74b4ce88ee8_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第三十六条（节选）　在本省从事转基因林木种子研究与试验的，应当严格按照国家规定执行，并向省人民政府林业主管部门备案。
条件下的两项义务
-/
def check_b74b4ce88ee8_36 : Branch := ⟨.dd, "在本省从事转基因林木种子研究与试验的", "", "严格按照国家规定执行", "向省人民政府林业主管部门备案"⟩
theorem rule_b74b4ce88ee8_36 (e) :
    evaluate check_b74b4ce88ee8_36 e = .opposed ↔ Violated check_b74b4ce88ee8_36 e :=
  conflict_iff _ _
example : tests check_b74b4ce88ee8_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第十九条（节选）　督查督办发现问题的，应当向被督查督办对象下达督查督办意见书，提出整改要求。
分句条件义务
-/
def check_6da3d22aaf0e_19 : Branch := ⟨.d, "督查督办发现问题的", "", "向被督查督办对象下达督查督办意见书，提出整改要求", ""⟩
theorem rule_6da3d22aaf0e_19 (e) :
    evaluate check_6da3d22aaf0e_19 e = .opposed ↔ Violated check_6da3d22aaf0e_19 e :=
  conflict_iff _ _
example : tests check_6da3d22aaf0e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十四条（节选）　未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的，负有查处职责的机关应当委托有资质的造价咨询机构评估确定。
分句条件义务
-/
def check_6d3e15d1f6f2_24 : Branch := ⟨.d, "未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的", "负有查处职责的机关", "委托有资质的造价咨询机构评估确定", ""⟩
theorem rule_6d3e15d1f6f2_24 (e) :
    evaluate check_6d3e15d1f6f2_24 e = .opposed ↔ Violated check_6d3e15d1f6f2_24 e :=
  conflict_iff _ _
example : tests check_6d3e15d1f6f2_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第九条（节选）　校外托管机构招聘工作人员时，应当向公安机关、人民检察院查询应聘者是否具有性侵害、虐待、拐卖、暴力伤害、涉毒等违法犯罪记录；
分句条件义务
-/
def check_07ca87ca45ce_9 : Branch := ⟨.d, "校外托管机构招聘工作人员时", "", "向公安机关、人民检察院查询应聘者是否具有性侵害、虐待、拐卖、暴力伤害、涉毒等违法犯罪记录", ""⟩
theorem rule_07ca87ca45ce_9 (e) :
    evaluate check_07ca87ca45ce_9 e = .opposed ↔ Violated check_07ca87ca45ce_9 e :=
  conflict_iff _ _
example : tests check_07ca87ca45ce_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十条（节选）　每增加十五名学生的，应当相应增加一名工作人员。
分句条件义务
-/
def check_07ca87ca45ce_10 : Branch := ⟨.d, "每增加十五名学生的", "", "相应增加一名工作人员", ""⟩
theorem rule_07ca87ca45ce_10 (e) :
    evaluate check_07ca87ca45ce_10 e = .opposed ↔ Violated check_07ca87ca45ce_10 e :=
  conflict_iff _ _
example : tests check_07ca87ca45ce_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十八条（节选）　任何单位和个人不得破坏和侵占森林防火标志、宣传牌、瞭望台（塔）、隔离带等设施设备，不得干扰依法设置的森林防火专用电台频段的正常使用。
两项禁止
-/
def check_e9152350f818_38 : Branch := ⟨.bb, "", "任何单位和个人", "破坏和侵占森林防火标志、宣传牌、瞭望台（塔）、隔离带等设施设备", "干扰依法设置的森林防火专用电台频段的正常使用"⟩
theorem rule_e9152350f818_38 (e) :
    evaluate check_e9152350f818_38 e = .opposed ↔ Violated check_e9152350f818_38 e :=
  conflict_iff _ _
example : tests check_e9152350f818_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十九条（节选）　组织群众扑救森林火灾的，不得动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加。
分句条件禁止
-/
def check_e9152350f818_39 : Branch := ⟨.b, "组织群众扑救森林火灾的", "", "动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加", ""⟩
theorem rule_e9152350f818_39 (e) :
    evaluate check_e9152350f818_39 e = .opposed ↔ Violated check_e9152350f818_39 e :=
  conflict_iff _ _
example : tests check_e9152350f818_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十八条（节选）　森林火灾扑灭后，应当及时返还被征用的物资、设备和交通工具，并依照有关法律、法规的规定给予补偿。
条件下的两项义务
-/
def check_e9152350f818_48 : Branch := ⟨.dd, "森林火灾扑灭后", "", "及时返还被征用的物资、设备和交通工具", "依照有关法律、法规的规定给予补偿"⟩
theorem rule_e9152350f818_48 (e) :
    evaluate check_e9152350f818_48 e = .opposed ↔ Violated check_e9152350f818_48 e :=
  conflict_iff _ _
example : tests check_e9152350f818_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十三条（节选）　气象主管机构组织实施人工影响天气作业前，应当及时通知相关部门，并根据具体情况向受影响区域公众公告。
条件下的两项义务
-/
def check_8dff7c4621df_23 : Branch := ⟨.dd, "气象主管机构组织实施人工影响天气作业前", "", "及时通知相关部门", "根据具体情况向受影响区域公众公告"⟩
theorem rule_8dff7c4621df_23 (e) :
    evaluate check_8dff7c4621df_23 e = .opposed ↔ Violated check_8dff7c4621df_23 e :=
  conflict_iff _ _
example : tests check_8dff7c4621df_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第三十一条（节选）　改变气象预报节目播发时间安排和播发方式的，应当事先征得有关气象台站的同意，并向社会公告。
条件下的两项义务
-/
def check_8dff7c4621df_31 : Branch := ⟨.dd, "改变气象预报节目播发时间安排和播发方式的", "", "事先征得有关气象台站的同意", "向社会公告"⟩
theorem rule_8dff7c4621df_31 (e) :
    evaluate check_8dff7c4621df_31 e = .opposed ↔ Violated check_8dff7c4621df_31 e :=
  conflict_iff _ _
example : tests check_8dff7c4621df_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十六条（节选）　在紧急情况和突发险情消除前，被转移人员不得擅自返回原处；
分句条件禁止
-/
def check_8dff7c4621df_46 : Branch := ⟨.b, "在紧急情况和突发险情消除前", "被转移人员", "擅自返回原处", ""⟩
theorem rule_8dff7c4621df_46 (e) :
    evaluate check_8dff7c4621df_46 e = .opposed ↔ Violated check_8dff7c4621df_46 e :=
  conflict_iff _ _
example : tests check_8dff7c4621df_46 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第二十三条（节选）　难以改造的，应当采取截流、调蓄和治理等措施。
分句条件义务
-/
def check_92329498e39f_23 : Branch := ⟨.d, "难以改造的", "", "采取截流、调蓄和治理等措施", ""⟩
theorem rule_92329498e39f_23 (e) :
    evaluate check_92329498e39f_23 e = .opposed ↔ Violated check_92329498e39f_23 e :=
  conflict_iff _ _
example : tests check_92329498e39f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十八条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_92329498e39f_38 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_92329498e39f_38 (e) :
    evaluate check_92329498e39f_38 e = .opposed ↔ Violated check_92329498e39f_38 e :=
  conflict_iff _ _
example : tests check_92329498e39f_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十五条（节选）　经依法批准非农业建设占用永久基本农田的，用地单位应当按照占补平衡、先补后占的原则，负责开垦与所占永久基本农田的数量和质量相当的耕地；
分句条件义务
-/
def check_64607af8c7d6_15 : Branch := ⟨.d, "经依法批准非农业建设占用永久基本农田的", "用地单位", "按照占补平衡、先补后占的原则，负责开垦与所占永久基本农田的数量和质量相当的耕地", ""⟩
theorem rule_64607af8c7d6_15 (e) :
    evaluate check_64607af8c7d6_15 e = .opposed ↔ Violated check_64607af8c7d6_15 e :=
  conflict_iff _ _
example : tests check_64607af8c7d6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十六条（节选）　永久基本农田使用权以出让、承包、联营合作以及转包、转让等方式依法流转的，不得改变永久基本农田的性质和用途，不得破坏地力。
条件下的两项禁止
-/
def check_64607af8c7d6_16 : Branch := ⟨.bb, "永久基本农田使用权以出让、承包、联营合作以及转包、转让等方式依法流转的", "", "改变永久基本农田的性质和用途", "破坏地力"⟩
theorem rule_64607af8c7d6_16 (e) :
    evaluate check_64607af8c7d6_16 e = .opposed ↔ Violated check_64607af8c7d6_16 e :=
  conflict_iff _ _
example : tests check_64607af8c7d6_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十八条（节选）　一年以上未动工建设的，应当按照省人民政府的规定缴纳闲置费；
分句条件义务
-/
def check_64607af8c7d6_18 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照省人民政府的规定缴纳闲置费", ""⟩
theorem rule_64607af8c7d6_18 (e) :
    evaluate check_64607af8c7d6_18 e = .opposed ↔ Violated check_64607af8c7d6_18 e :=
  conflict_iff _ _
example : tests check_64607af8c7d6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十条（节选）　因挖损、塌陷、压占等人为因素造成永久基本农田破坏的，责任单位或者责任人应当依法负责复垦；
分句条件义务
-/
def check_64607af8c7d6_20 : Branch := ⟨.d, "因挖损、塌陷、压占等人为因素造成永久基本农田破坏的", "责任单位或者责任人", "依法负责复垦", ""⟩
theorem rule_64607af8c7d6_20 (e) :
    evaluate check_64607af8c7d6_20 e = .opposed ↔ Violated check_64607af8c7d6_20 e :=
  conflict_iff _ _
example : tests check_64607af8c7d6_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十六条（节选）　测绘地理信息项目符合招标、投标条件的，应当按照国家和本省的有关规定实行招标、投标，并接受省和市、县、自治县测绘地理信息主管部门及有关主管部门的监督管理。
条件下的两项义务
-/
def check_259d9aa9d1dc_16 : Branch := ⟨.dd, "测绘地理信息项目符合招标、投标条件的", "", "按照国家和本省的有关规定实行招标、投标", "接受省和市、县、自治县测绘地理信息主管部门及有关主管部门的监督管理"⟩
theorem rule_259d9aa9d1dc_16 (e) :
    evaluate check_259d9aa9d1dc_16 e = .opposed ↔ Violated check_259d9aa9d1dc_16 e :=
  conflict_iff _ _
example : tests check_259d9aa9d1dc_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十九条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；
分句条件义务
-/
def check_259d9aa9d1dc_19 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交测绘成果副本", ""⟩
theorem rule_259d9aa9d1dc_19 (e) :
    evaluate check_259d9aa9d1dc_19 e = .opposed ↔ Violated check_259d9aa9d1dc_19 e :=
  conflict_iff _ _
example : tests check_259d9aa9d1dc_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第六条（节选）　港（岙）口、码头和其他停泊点经营者在上述区域设置视频监控设备或者其他技术防范设施的，应当接受公安机关的指导和监督。
分句条件义务
-/
def check_86af813c2d78_6 : Branch := ⟨.d, "港（岙）口、码头和其他停泊点经营者在上述区域设置视频监控设备或者其他技术防范设施的", "", "接受公安机关的指导和监督", ""⟩
theorem rule_86af813c2d78_6 (e) :
    evaluate check_86af813c2d78_6 e = .opposed ↔ Violated check_86af813c2d78_6 e :=
  conflict_iff _ _
example : tests check_86af813c2d78_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十六条（节选）　属于其职责范围的，应当及时会同有关部门依法对事故进行调查、处理；
分句条件义务
-/
def check_cf28889c0d39_16 : Branch := ⟨.d, "属于其职责范围的", "", "及时会同有关部门依法对事故进行调查、处理", ""⟩
theorem rule_cf28889c0d39_16 (e) :
    evaluate check_cf28889c0d39_16 e = .opposed ↔ Violated check_cf28889c0d39_16 e :=
  conflict_iff _ _
example : tests check_cf28889c0d39_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十九条（节选）　因科学研究、技术推广等需要引进境外海洋动植物物种的，必须按照有关规定报渔业行政主管部门批准，并先在指定的区域进行完全可控制的试验和论证。
条件下的两项义务
-/
def check_cf28889c0d39_19 : Branch := ⟨.dd, "因科学研究、技术推广等需要引进境外海洋动植物物种的", "", "按照有关规定报渔业行政主管部门批准", "先在指定的区域进行完全可控制的试验和论证"⟩
theorem rule_cf28889c0d39_19 (e) :
    evaluate check_cf28889c0d39_19 e = .opposed ↔ Violated check_cf28889c0d39_19 e :=
  conflict_iff _ _
example : tests check_cf28889c0d39_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十条（节选）　发现企业涉嫌其他领域违法行为的，应当及时将相关线索移送有关部门，并做好记录。
条件下的两项义务
-/
def check_ea681ae97780_20 : Branch := ⟨.dd, "发现企业涉嫌其他领域违法行为的", "", "及时将相关线索移送有关部门", "做好记录"⟩
theorem rule_ea681ae97780_20 (e) :
    evaluate check_ea681ae97780_20 e = .opposed ↔ Violated check_ea681ae97780_20 e :=
  conflict_iff _ _
example : tests check_ea681ae97780_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十八条（节选）　餐饮等行业的生产经营单位、各单位食堂使用燃气的，应当安装燃气泄漏报警和自动切断装置，并保障其正常使用。
条件下的两项义务
-/
def check_1f668803a248_28 : Branch := ⟨.dd, "餐饮等行业的生产经营单位、各单位食堂使用燃气的", "", "安装燃气泄漏报警和自动切断装置", "保障其正常使用"⟩
theorem rule_1f668803a248_28 (e) :
    evaluate check_1f668803a248_28 e = .opposed ↔ Violated check_1f668803a248_28 e :=
  conflict_iff _ _
example : tests check_1f668803a248_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第三十一条（节选）　建设单位在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况；
分句条件义务
-/
def check_1f668803a248_31 : Branch := ⟨.d, "建设单位在开工前", "", "查明建设工程施工范围内地下燃气管线的相关情况", ""⟩
theorem rule_1f668803a248_31 (e) :
    evaluate check_1f668803a248_31 e = .opposed ↔ Violated check_1f668803a248_31 e :=
  conflict_iff _ _
example : tests check_1f668803a248_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十条（节选）　因科学研究需要采挖、捕捞砗磲的，应当严格控制，并依法办理审批手续。
条件下的两项义务
-/
def check_d6b24cae87af_10 : Branch := ⟨.dd, "因科学研究需要采挖、捕捞砗磲的", "", "严格控制", "依法办理审批手续"⟩
theorem rule_d6b24cae87af_10 (e) :
    evaluate check_d6b24cae87af_10 e = .opposed ↔ Violated check_d6b24cae87af_10 e :=
  conflict_iff _ _
example : tests check_d6b24cae87af_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十八条（节选）　对不属于本部门职责范围的，应当予以制止并及时通知有关部门进行处理。
分句条件义务
-/
def check_d6b24cae87af_18 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "予以制止并及时通知有关部门进行处理", ""⟩
theorem rule_d6b24cae87af_18 (e) :
    evaluate check_d6b24cae87af_18 e = .opposed ↔ Violated check_d6b24cae87af_18 e :=
  conflict_iff _ _
example : tests check_d6b24cae87af_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第七条（节选）　未经批准，任何单位和个人不得迁移生态环境质量监测站（点）；
分句条件禁止
-/
def check_764739cdae21_7 : Branch := ⟨.b, "未经批准", "任何单位和个人", "迁移生态环境质量监测站（点）", ""⟩
theorem rule_764739cdae21_7 (e) :
    evaluate check_764739cdae21_7 e = .opposed ↔ Violated check_764739cdae21_7 e :=
  conflict_iff _ _
example : tests check_764739cdae21_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十九条（节选）　各级人民政府、生态环境主管部门和有关部门及其工作人员不得以任何方式指使有关单位或者个人篡改、伪造生态环境监测数据或者影响、干扰生态环境监测结果，不得对依法履行职责或者拒绝、抵制生态环境监测违法行为的单位和个人打击报复。
两项禁止
-/
def check_764739cdae21_19 : Branch := ⟨.bb, "", "各级人民政府、生态环境主管部门和有关部门及其工作人员", "以任何方式指使有关单位或者个人篡改、伪造生态环境监测数据或者影响、干扰生态环境监测结果", "对依法履行职责或者拒绝、抵制生态环境监测违法行为的单位和个人打击报复"⟩
theorem rule_764739cdae21_19 (e) :
    evaluate check_764739cdae21_19 e = .opposed ↔ Violated check_764739cdae21_19 e :=
  conflict_iff _ _
example : tests check_764739cdae21_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十六条（节选）　任何单位和个人不得阻止在电信设施安全范围内设置警示标识，不得挪动、损坏或者改用警示标识。
两项禁止
-/
def check_9cae984094d0_26 : Branch := ⟨.bb, "", "任何单位和个人", "阻止在电信设施安全范围内设置警示标识", "挪动、损坏或者改用警示标识"⟩
theorem rule_9cae984094d0_26 (e) :
    evaluate check_9cae984094d0_26 e = .opposed ↔ Violated check_9cae984094d0_26 e :=
  conflict_iff _ _
example : tests check_9cae984094d0_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十一条（节选）　按照原地类管理的架空电力线路涉及的点状杆、塔确实难以避让永久基本农田的，应当在不妨碍机械化耕作的前提下，尽可能沿田间道路、沟渠、田坎铺设。
分句条件义务
-/
def check_b939f600d908_11 : Branch := ⟨.d, "按照原地类管理的架空电力线路涉及的点状杆、塔确实难以避让永久基本农田的", "", "在不妨碍机械化耕作的前提下，尽可能沿田间道路、沟渠、田坎铺设", ""⟩
theorem rule_b939f600d908_11 (e) :
    evaluate check_b939f600d908_11 e = .opposed ↔ Violated check_b939f600d908_11 e :=
  conflict_iff _ _
example : tests check_b939f600d908_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第二十条（节选）　建设单位铺（敷）设海底电缆的，应当依法办理海域使用、环境影响评价、施工许可等手续；
分句条件义务
-/
def check_b939f600d908_20 : Branch := ⟨.d, "建设单位铺（敷）设海底电缆的", "", "依法办理海域使用、环境影响评价、施工许可等手续", ""⟩
theorem rule_b939f600d908_20 (e) :
    evaluate check_b939f600d908_20 e = .opposed ↔ Violated check_b939f600d908_20 e :=
  conflict_iff _ _
example : tests check_b939f600d908_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八条（节选）　法律、法规规定需要评估的，应当进行评估。
分句条件义务
-/
def check_06c0be1e6aae_8 : Branch := ⟨.d, "法律、法规规定需要评估的", "", "进行评估", ""⟩
theorem rule_06c0be1e6aae_8 (e) :
    evaluate check_06c0be1e6aae_8 e = .opposed ↔ Violated check_06c0be1e6aae_8 e :=
  conflict_iff _ _
example : tests check_06c0be1e6aae_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十九条（节选）　探矿权人探明矿产资源储量的，应当按照规定委托矿产资源储量评审机构进行评审，并报省人民政府自然资源主管部门备案。
条件下的两项义务
-/
def check_06c0be1e6aae_29 : Branch := ⟨.dd, "探矿权人探明矿产资源储量的", "", "按照规定委托矿产资源储量评审机构进行评审", "报省人民政府自然资源主管部门备案"⟩
theorem rule_06c0be1e6aae_29 (e) :
    evaluate check_06c0be1e6aae_29 e = .opposed ↔ Violated check_06c0be1e6aae_29 e :=
  conflict_iff _ _
example : tests check_06c0be1e6aae_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第八条（节选）　无法通过全省政务数据共享交换系统交换涉税信息的，应当商定交换方式或者提供查询渠道。
分句条件义务
-/
def check_4aad6caace83_8 : Branch := ⟨.d, "无法通过全省政务数据共享交换系统交换涉税信息的", "", "商定交换方式或者提供查询渠道", ""⟩
theorem rule_4aad6caace83_8 (e) :
    evaluate check_4aad6caace83_8 e = .opposed ↔ Violated check_4aad6caace83_8 e :=
  conflict_iff _ _
example : tests check_4aad6caace83_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十条（节选）　税务机关及有关部门和单位在收集、交换、使用和保管纳税人涉税信息时，应当对涉税信息涉及的国家秘密、商业秘密、个人隐私予以保密，不得将涉税信息用于履行法定职责之外的用途。
条件下的义务与禁止
-/
def check_4aad6caace83_10 : Branch := ⟨.db, "税务机关及有关部门和单位在收集、交换、使用和保管纳税人涉税信息时", "", "对涉税信息涉及的国家秘密、商业秘密、个人隐私予以保密", "将涉税信息用于履行法定职责之外的用途"⟩
theorem rule_4aad6caace83_10 (e) :
    evaluate check_4aad6caace83_10 e = .opposed ↔ Violated check_4aad6caace83_10 e :=
  conflict_iff _ _
example : tests check_4aad6caace83_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十三条（节选）　市场主体登记机关在受理个人股权转让变更登记申请时，应当依法确认相关个人所得税完税、免税信息；
分句条件义务
-/
def check_4aad6caace83_13 : Branch := ⟨.d, "市场主体登记机关在受理个人股权转让变更登记申请时", "", "依法确认相关个人所得税完税、免税信息", ""⟩
theorem rule_4aad6caace83_13 (e) :
    evaluate check_4aad6caace83_13 e = .opposed ↔ Violated check_4aad6caace83_13 e :=
  conflict_iff _ _
example : tests check_4aad6caace83_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十八条（节选）　公安机关交通管理部门办理机动车注册登记时，应当核查车辆购置税和车船税完税凭证或者减免税证明；
分句条件义务
-/
def check_4aad6caace83_18 : Branch := ⟨.d, "公安机关交通管理部门办理机动车注册登记时", "", "核查车辆购置税和车船税完税凭证或者减免税证明", ""⟩
theorem rule_4aad6caace83_18 (e) :
    evaluate check_4aad6caace83_18 e = .opposed ↔ Violated check_4aad6caace83_18 e :=
  conflict_iff _ _
example : tests check_4aad6caace83_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第二条（节选）　符合国家重要湿地标准的，应当优先申报列入国家重要湿地名录。
分句条件义务
-/
def check_81c924884f23_2 : Branch := ⟨.d, "符合国家重要湿地标准的", "", "优先申报列入国家重要湿地名录", ""⟩
theorem rule_81c924884f23_2 (e) :
    evaluate check_81c924884f23_2 e = .opposed ↔ Violated check_81c924884f23_2 e :=
  conflict_iff _ _
example : tests check_81c924884f23_2 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第六条（节选）　确需变更的，应当依照法定程序报经同级人民政府批准。
分句条件义务
-/
def check_81c924884f23_6 : Branch := ⟨.d, "确需变更的", "", "依照法定程序报经同级人民政府批准", ""⟩
theorem rule_81c924884f23_6 (e) :
    evaluate check_81c924884f23_6 e = .opposed ↔ Violated check_81c924884f23_6 e :=
  conflict_iff _ _
example : tests check_81c924884f23_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十八条（节选）　处理结案后，应当向上一级人民政府统计机构报送处理结果。
分句条件义务
-/
def check_e80af3bbafce_18 : Branch := ⟨.d, "处理结案后", "", "向上一级人民政府统计机构报送处理结果", ""⟩
theorem rule_e80af3bbafce_18 (e) :
    evaluate check_e80af3bbafce_18 e = .opposed ↔ Violated check_e80af3bbafce_18 e :=
  conflict_iff _ _
example : tests check_e80af3bbafce_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第十五条（节选）　建设单位在组织竣工验收时，应当对建筑是否符合施工图设计文件和绿色建筑标准进行查验；
分句条件义务
-/
def check_6f95e019e52d_15 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "对建筑是否符合施工图设计文件和绿色建筑标准进行查验", ""⟩
theorem rule_6f95e019e52d_15 (e) :
    evaluate check_6f95e019e52d_15 e = .opposed ↔ Violated check_6f95e019e52d_15 e :=
  conflict_iff _ _
example : tests check_6f95e019e52d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第十六条（节选）　不能自行处置解决的，应当按照规定及时上报相关部门。
分句条件义务
-/
def check_60bfad2c2212_16 : Branch := ⟨.d, "不能自行处置解决的", "", "按照规定及时上报相关部门", ""⟩
theorem rule_60bfad2c2212_16 (e) :
    evaluate check_60bfad2c2212_16 e = .opposed ↔ Violated check_60bfad2c2212_16 e :=
  conflict_iff _ _
example : tests check_60bfad2c2212_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十七条（节选）　船舶航行、停泊、作业期间，应当按照规定使用声响装置，并符合环境噪声污染防治有关要求。
条件下的两项义务
-/
def check_3ea86ae5dc84_27 : Branch := ⟨.dd, "船舶航行、停泊、作业期间", "", "按照规定使用声响装置", "符合环境噪声污染防治有关要求"⟩
theorem rule_3ea86ae5dc84_27 (e) :
    evaluate check_3ea86ae5dc84_27 e = .opposed ↔ Violated check_3ea86ae5dc84_27 e :=
  conflict_iff _ _
example : tests check_3ea86ae5dc84_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十二条（节选）　计量行政部门在行使计量监督检查职权时，必须出示有效证件；
分句条件义务
-/
def check_80853f44d315_22 : Branch := ⟨.d, "计量行政部门在行使计量监督检查职权时", "", "出示有效证件", ""⟩
theorem rule_80853f44d315_22 (e) :
    evaluate check_80853f44d315_22 e = .opposed ↔ Violated check_80853f44d315_22 e :=
  conflict_iff _ _
example : tests check_80853f44d315_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十六条（节选）　计量行政部门在行使职权时，不得损害当事人的合法权益，不得泄露当事人的商业秘密和技术秘密。
条件下的两项禁止
-/
def check_80853f44d315_26 : Branch := ⟨.bb, "计量行政部门在行使职权时", "", "损害当事人的合法权益", "泄露当事人的商业秘密和技术秘密"⟩
theorem rule_80853f44d315_26 (e) :
    evaluate check_80853f44d315_26 e = .opposed ↔ Violated check_80853f44d315_26 e :=
  conflict_iff _ _
example : tests check_80853f44d315_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第八条（节选）　地名和门牌发生变更的，应当及时通知邮政企业。
分句条件义务
-/
def check_54f7ec134c97_8 : Branch := ⟨.d, "地名和门牌发生变更的", "", "及时通知邮政企业", ""⟩
theorem rule_54f7ec134c97_8 (e) :
    evaluate check_54f7ec134c97_8 e = .opposed ↔ Violated check_54f7ec134c97_8 e :=
  conflict_iff _ _
example : tests check_54f7ec134c97_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
