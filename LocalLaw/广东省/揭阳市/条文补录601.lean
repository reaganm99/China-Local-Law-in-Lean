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

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第二十八条（节选）　在历史文化街区和历史风貌区保护范围内进行新建、改建、扩建等建设活动的，建设单位或者个人应当依法向市人民政府城乡规划主管部门申请办理规划许可，并同时提交历史文化保护的具体方案。
条件下的两项义务
-/
def check_be9b879c95b4_28 : Branch := ⟨.dd, "在历史文化街区和历史风貌区保护范围内进行新建、改建、扩建等建设活动的", "建设单位或者个人", "依法向市人民政府城乡规划主管部门申请办理规划许可", "同时提交历史文化保护的具体方案"⟩
theorem rule_be9b879c95b4_28 (e) :
    evaluate check_be9b879c95b4_28 e = .opposed ↔ Violated check_be9b879c95b4_28 e :=
  conflict_iff _ _
example : tests check_be9b879c95b4_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十条（节选）　保护责任人不具备维护修缮能力的，榕城区人民政府应当采取措施对历史建筑进行保护。
分句条件义务
-/
def check_be9b879c95b4_30 : Branch := ⟨.d, "保护责任人不具备维护修缮能力的", "榕城区人民政府", "采取措施对历史建筑进行保护", ""⟩
theorem rule_be9b879c95b4_30 (e) :
    evaluate check_be9b879c95b4_30 e = .opposed ↔ Violated check_be9b879c95b4_30 e :=
  conflict_iff _ _
example : tests check_be9b879c95b4_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十六条（节选）　车位（库）用于出售的，应当首先出售给本物业管理区域内的业主；
分句条件义务
-/
def check_a0526a89e243_56 : Branch := ⟨.d, "车位（库）用于出售的", "", "首先出售给本物业管理区域内的业主", ""⟩
theorem rule_a0526a89e243_56 (e) :
    evaluate check_a0526a89e243_56 e = .opposed ↔ Violated check_a0526a89e243_56 e :=
  conflict_iff _ _
example : tests check_a0526a89e243_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第十八条（节选）　从事公共停车场经营的，应当依法办理商事登记、税务等手续；
分句条件义务
-/
def check_218ae6f58736_18 : Branch := ⟨.d, "从事公共停车场经营的", "", "依法办理商事登记、税务等手续", ""⟩
theorem rule_218ae6f58736_18 (e) :
    evaluate check_218ae6f58736_18 e = .opposed ↔ Violated check_218ae6f58736_18 e :=
  conflict_iff _ _
example : tests check_218ae6f58736_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二十三条（节选）　专用停车场实行车辆停放服务收费的，应当在停车场出入口等显著位置公示收费项目和标准、收费依据、免费时段以及监督投诉电话等信息，并按照公示的收费标准收费。
条件下的两项义务
-/
def check_218ae6f58736_23 : Branch := ⟨.dd, "专用停车场实行车辆停放服务收费的", "", "在停车场出入口等显著位置公示收费项目和标准、收费依据、免费时段以及监督投诉电话等信息", "按照公示的收费标准收费"⟩
theorem rule_218ae6f58736_23 (e) :
    evaluate check_218ae6f58736_23 e = .opposed ↔ Violated check_218ae6f58736_23 e :=
  conflict_iff _ _
example : tests check_218ae6f58736_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第三十一条（节选）　采用电子收费方法的，应当在显著位置明示电子收费设施的使用说明，并确保设施整洁、完好。
条件下的两项义务
-/
def check_218ae6f58736_31 : Branch := ⟨.dd, "采用电子收费方法的", "", "在显著位置明示电子收费设施的使用说明", "确保设施整洁、完好"⟩
theorem rule_218ae6f58736_31 (e) :
    evaluate check_218ae6f58736_31 e = .opposed ↔ Violated check_218ae6f58736_31 e :=
  conflict_iff _ _
example : tests check_218ae6f58736_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十二条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式广泛听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_7c8889f3aa24_22 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式广泛听取意见", "向制定机关作出书面说明"⟩
theorem rule_7c8889f3aa24_22 (e) :
    evaluate check_7c8889f3aa24_22 e = .opposed ↔ Violated check_7c8889f3aa24_22 e :=
  conflict_iff _ _
example : tests check_7c8889f3aa24_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十二条（节选）　不能有效制止的，应当及时向市容主管部门报告。
分句条件义务
-/
def check_08d869833df1_12 : Branch := ⟨.d, "不能有效制止的", "", "及时向市容主管部门报告", ""⟩
theorem rule_08d869833df1_12 (e) :
    evaluate check_08d869833df1_12 e = .opposed ↔ Violated check_08d869833df1_12 e :=
  conflict_iff _ _
example : tests check_08d869833df1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第十九条（节选）　在有效处置之前，应当采取设置安全警示标志、护栏等临时防护措施。
分句条件义务
-/
def check_08d869833df1_19 : Branch := ⟨.d, "在有效处置之前", "", "采取设置安全警示标志、护栏等临时防护措施", ""⟩
theorem rule_08d869833df1_19 (e) :
    evaluate check_08d869833df1_19 e = .opposed ↔ Violated check_08d869833df1_19 e :=
  conflict_iff _ _
example : tests check_08d869833df1_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十一条（节选）　出现破损、锈蚀、脱落、移位等情形的，应当及时维护。
分句条件义务
-/
def check_08d869833df1_21 : Branch := ⟨.d, "出现破损、锈蚀、脱落、移位等情形的", "", "及时维护", ""⟩
theorem rule_08d869833df1_21 (e) :
    evaluate check_08d869833df1_21 e = .opposed ↔ Violated check_08d869833df1_21 e :=
  conflict_iff _ _
example : tests check_08d869833df1_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十二条（节选）　井（箱）盖、沟盖出现破损、移位或者丢失等情形的，应当及时予以更换、正位或者补缺；
分句条件义务
-/
def check_08d869833df1_22 : Branch := ⟨.d, "井（箱）盖、沟盖出现破损、移位或者丢失等情形的", "", "及时予以更换、正位或者补缺", ""⟩
theorem rule_08d869833df1_22 (e) :
    evaluate check_08d869833df1_22 e = .opposed ↔ Violated check_08d869833df1_22 e :=
  conflict_iff _ _
example : tests check_08d869833df1_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十三条（节选）　出现缺损、枯死等情形的，养护管理单位应当及时采取补植、更换或者清理等措施。
分句条件义务
-/
def check_08d869833df1_23 : Branch := ⟨.d, "出现缺损、枯死等情形的", "养护管理单位", "及时采取补植、更换或者清理等措施", ""⟩
theorem rule_08d869833df1_23 (e) :
    evaluate check_08d869833df1_23 e = .opposed ↔ Violated check_08d869833df1_23 e :=
  conflict_iff _ _
example : tests check_08d869833df1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第八条（节选）　对不属于本部门管辖的，应当及时移送有管辖权的部门，并将移交情况告知投诉举报人。
条件下的两项义务
-/
def check_0657ce3964f6_8 : Branch := ⟨.dd, "对不属于本部门管辖的", "", "及时移送有管辖权的部门", "将移交情况告知投诉举报人"⟩
theorem rule_0657ce3964f6_8 (e) :
    evaluate check_0657ce3964f6_8 e = .opposed ↔ Violated check_0657ce3964f6_8 e :=
  conflict_iff _ _
example : tests check_0657ce3964f6_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十二条（节选）　实施路面切割、破碎等作业时，应当采取洒水、喷雾等抑尘措施；
分句条件义务
-/
def check_0657ce3964f6_12 : Branch := ⟨.d, "实施路面切割、破碎等作业时", "", "采取洒水、喷雾等抑尘措施", ""⟩
theorem rule_0657ce3964f6_12 (e) :
    evaluate check_0657ce3964f6_12 e = .opposed ↔ Violated check_0657ce3964f6_12 e :=
  conflict_iff _ _
example : tests check_0657ce3964f6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十五条（节选）　采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用。
条件下的两项义务
-/
def check_0657ce3964f6_15 : Branch := ⟨.dd, "采用密闭输送设备作业的", "", "在装料、卸料处配备吸尘、喷淋等防尘设施", "保持防尘设施的正常使用"⟩
theorem rule_0657ce3964f6_15 (e) :
    evaluate check_0657ce3964f6_15 e = .opposed ↔ Violated check_0657ce3964f6_15 e :=
  conflict_iff _ _
example : tests check_0657ce3964f6_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第十五条（节选）　不能有效劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_8d1266d5c659_15 : Branch := ⟨.d, "不能有效劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_8d1266d5c659_15 (e) :
    evaluate check_8d1266d5c659_15 e = .opposed ↔ Violated check_8d1266d5c659_15 e :=
  conflict_iff _ _
example : tests check_8d1266d5c659_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十三条（节选）　投放人不按规定重新分拣的，生活垃圾分类投放管理责任人应当及时报告环境卫生主管部门。
分句条件义务
-/
def check_f77949ce1559_23 : Branch := ⟨.d, "投放人不按规定重新分拣的", "生活垃圾分类投放管理责任人", "及时报告环境卫生主管部门", ""⟩
theorem rule_f77949ce1559_23 (e) :
    evaluate check_f77949ce1559_23 e = .opposed ↔ Violated check_f77949ce1559_23 e :=
  conflict_iff _ _
example : tests check_f77949ce1559_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十四条（节选）　现有设施达不到标准要求的，市、县（市、区）人民政府应当及时制定治理计划，并责令有关单位限期完成改造。
条件下的两项义务
-/
def check_f77949ce1559_34 : Branch := ⟨.dd, "现有设施达不到标准要求的", "市、县（市、区）人民政府", "及时制定治理计划", "责令有关单位限期完成改造"⟩
theorem rule_f77949ce1559_34 (e) :
    evaluate check_f77949ce1559_34 e = .opposed ↔ Violated check_f77949ce1559_34 e :=
  conflict_iff _ _
example : tests check_f77949ce1559_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十一条（节选）　发生突发事件或者安全事故等紧急情况时，应当立即启动应急预案，并按照环境卫生主管部门的指挥做好应急工作。
条件下的两项义务
-/
def check_f77949ce1559_41 : Branch := ⟨.dd, "发生突发事件或者安全事故等紧急情况时", "", "立即启动应急预案", "按照环境卫生主管部门的指挥做好应急工作"⟩
theorem rule_f77949ce1559_41 (e) :
    evaluate check_f77949ce1559_41 e = .opposed ↔ Violated check_f77949ce1559_41 e :=
  conflict_iff _ _
example : tests check_f77949ce1559_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十四条（节选）　对不属于本部门管辖的，应当及时移送有管辖权的部门，并将移交情况告知投诉举报人；
条件下的两项义务
-/
def check_f77949ce1559_44 : Branch := ⟨.dd, "对不属于本部门管辖的", "", "及时移送有管辖权的部门", "将移交情况告知投诉举报人"⟩
theorem rule_f77949ce1559_44 (e) :
    evaluate check_f77949ce1559_44 e = .opposed ↔ Violated check_f77949ce1559_44 e :=
  conflict_iff _ _
example : tests check_f77949ce1559_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第二十二条（节选）　因检修等原因需要停运或者部分停运城镇污水集中处理设施的，应当在90个工作日前向县级以上人民政府住房和城乡建设主管部门、生态环境主管部门报告。
分句条件义务
-/
def check_ff3fc6fe5f77_22 : Branch := ⟨.d, "因检修等原因需要停运或者部分停运城镇污水集中处理设施的", "", "在90个工作日前向县级以上人民政府住房和城乡建设主管部门、生态环境主管部门报告", ""⟩
theorem rule_ff3fc6fe5f77_22 (e) :
    evaluate check_ff3fc6fe5f77_22 e = .opposed ↔ Violated check_ff3fc6fe5f77_22 e :=
  conflict_iff _ _
example : tests check_ff3fc6fe5f77_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第三十八条（节选）　市人民政府生态环境主管部门发现跨县级行政区域河流监测断面水质异常时，应当及时会同有关县级人民政府和相关部门调查处理，并向市人民政府报告。
条件下的两项义务
-/
def check_ff3fc6fe5f77_38 : Branch := ⟨.dd, "市人民政府生态环境主管部门发现跨县级行政区域河流监测断面水质异常时", "", "及时会同有关县级人民政府和相关部门调查处理", "向市人民政府报告"⟩
theorem rule_ff3fc6fe5f77_38 (e) :
    evaluate check_ff3fc6fe5f77_38 e = .opposed ↔ Violated check_ff3fc6fe5f77_38 e :=
  conflict_iff _ _
example : tests check_ff3fc6fe5f77_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
