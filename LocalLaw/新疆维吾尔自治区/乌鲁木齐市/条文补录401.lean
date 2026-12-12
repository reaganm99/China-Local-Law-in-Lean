import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_8486c41c8afe_10 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_8486c41c8afe_10 (f : Key → Fact) :
    evaluate check_8486c41c8afe_10 f = .opposed ↔ Opposed check_8486c41c8afe_10 f :=
  opposed_iff _ _
example : probes check_8486c41c8afe_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十七条（节选）　需要重新办理的，承办单位应当在一个月内再次答复。
条件义务
-/
def check_03b132b1d4ce_17 : Clause := .duty "需要重新办理的" "承办单位" "在一个月内再次答复"
theorem rule_03b132b1d4ce_17 (f : Key → Fact) :
    evaluate check_03b132b1d4ce_17 f = .opposed ↔ Opposed check_03b132b1d4ce_17 f :=
  opposed_iff _ _
example : probes check_03b132b1d4ce_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十八条（节选）　承办单位属政府有关部门的，应当将答复同时抄送市人民政府办公室。
条件义务
-/
def check_03b132b1d4ce_18 : Clause := .duty "承办单位属政府有关部门的" "" "将答复同时抄送市人民政府办公室"
theorem rule_03b132b1d4ce_18 (f : Key → Fact) :
    evaluate check_03b132b1d4ce_18 f = .opposed ↔ Opposed check_03b132b1d4ce_18 f :=
  opposed_iff _ _
example : probes check_03b132b1d4ce_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十四条（节选）　养犬人放弃饲养犬只或者不具备养犬登记条件的，应当将犬只送交符合规定的其他单位、个人饲养或者送交犬只收容场所。
条件义务
-/
def check_9526c430861e_24 : Clause := .duty "养犬人放弃饲养犬只或者不具备养犬登记条件的" "" "将犬只送交符合规定的其他单位、个人饲养或者送交犬只收容场所"
theorem rule_9526c430861e_24 (f : Key → Fact) :
    evaluate check_9526c430861e_24 f = .opposed ↔ Opposed check_9526c430861e_24 f :=
  opposed_iff _ _
example : probes check_9526c430861e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十五条（节选）　不列入议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_4fb05441b184_25 : Clause := .duty "不列入议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_4fb05441b184_25 (f : Key → Fact) :
    evaluate check_4fb05441b184_25 f = .opposed ↔ Opposed check_4fb05441b184_25 f :=
  opposed_iff _ _
example : probes check_4fb05441b184_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三十五条（节选）　对重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_4fb05441b184_35 : Clause := .duty "对重要意见没有采纳的" "" "予以反馈"
theorem rule_4fb05441b184_35 (f : Key → Fact) :
    evaluate check_4fb05441b184_35 f = .opposed ↔ Opposed check_4fb05441b184_35 f :=
  opposed_iff _ _
example : probes check_4fb05441b184_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十九条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_4fb05441b184_59 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_4fb05441b184_59 (f : Key → Fact) :
    evaluate check_4fb05441b184_59 f = .opposed ↔ Opposed check_4fb05441b184_59 f :=
  opposed_iff _ _
example : probes check_4fb05441b184_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十八条（节选）　五年规划经中期评估需要调整的，市人民政府应当将调整方案提请市人大常委会审查和批准。
条件义务
-/
def check_55f0e797b17b_28 : Clause := .duty "五年规划经中期评估需要调整的" "市人民政府" "将调整方案提请市人大常委会审查和批准"
theorem rule_55f0e797b17b_28 (f : Key → Fact) :
    evaluate check_55f0e797b17b_28 f = .opposed ↔ Opposed check_55f0e797b17b_28 f :=
  opposed_iff _ _
example : probes check_55f0e797b17b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十三条（节选）　因依法变更规划条件给当事人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_4c38efe96492_23 : Clause := .duty "因依法变更规划条件给当事人合法权益造成损失的" "" "依法给予补偿"
theorem rule_4c38efe96492_23 (f : Key → Fact) :
    evaluate check_4c38efe96492_23 f = .opposed ↔ Opposed check_4c38efe96492_23 f :=
  opposed_iff _ _
example : probes check_4c38efe96492_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十六条（节选）　建设单位或者个人在城市规划区内进行建筑物、构筑物、道路、各类管线及其他工程建设的，应当向城乡规划主管部门申请核发建设工程规划许可证。
条件义务
-/
def check_4c38efe96492_26 : Clause := .duty "建设单位或者个人在城市规划区内进行建筑物、构筑物、道路、各类管线及其他工程建设的" "" "向城乡规划主管部门申请核发建设工程规划许可证"
theorem rule_4c38efe96492_26 (f : Key → Fact) :
    evaluate check_4c38efe96492_26 f = .opposed ↔ Opposed check_4c38efe96492_26 f :=
  opposed_iff _ _
example : probes check_4c38efe96492_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十一条（节选）　确需变更的，应当向城乡规划主管部门、自然资源主管部门申请办理变更手续。
条件义务
-/
def check_4c38efe96492_41 : Clause := .duty "确需变更的" "" "向城乡规划主管部门、自然资源主管部门申请办理变更手续"
theorem rule_4c38efe96492_41 (f : Key → Fact) :
    evaluate check_4c38efe96492_41 f = .opposed ↔ Opposed check_4c38efe96492_41 f :=
  opposed_iff _ _
example : probes check_4c38efe96492_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_59caad0b5898_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_59caad0b5898_13 (f : Key → Fact) :
    evaluate check_59caad0b5898_13 f = .opposed ↔ Opposed check_59caad0b5898_13 f :=
  opposed_iff _ _
example : probes check_59caad0b5898_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第二十一条（节选）　不能进行常规检测的，应当委托有资质的检测机构进行检测。
条件义务
-/
def check_59caad0b5898_21 : Clause := .duty "不能进行常规检测的" "" "委托有资质的检测机构进行检测"
theorem rule_59caad0b5898_21 (f : Key → Fact) :
    evaluate check_59caad0b5898_21 f = .opposed ↔ Opposed check_59caad0b5898_21 f :=
  opposed_iff _ _
example : probes check_59caad0b5898_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_50a753d7c8bd_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_50a753d7c8bd_11 (f : Key → Fact) :
    evaluate check_50a753d7c8bd_11 f = .opposed ↔ Opposed check_50a753d7c8bd_11 f :=
  opposed_iff _ _
example : probes check_50a753d7c8bd_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十六条（节选）　未先行沉淀的，不得直接向城市公共排水设施排放。
条件禁止
-/
def check_50a753d7c8bd_16 : Clause := .ban "未先行沉淀的" "" "直接向城市公共排水设施排放"
theorem rule_50a753d7c8bd_16 (f : Key → Fact) :
    evaluate check_50a753d7c8bd_16 f = .opposed ↔ Opposed check_50a753d7c8bd_16 f :=
  opposed_iff _ _
example : probes check_50a753d7c8bd_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十七条（节选）　排水单位向城市公共排水设施排放污水、废水的，应当按照规定建设相应的污水、废水处理设施。
条件义务
-/
def check_50a753d7c8bd_17 : Clause := .duty "排水单位向城市公共排水设施排放污水、废水的" "" "按照规定建设相应的污水、废水处理设施"
theorem rule_50a753d7c8bd_17 (f : Key → Fact) :
    evaluate check_50a753d7c8bd_17 f = .opposed ↔ Opposed check_50a753d7c8bd_17 f :=
  opposed_iff _ _
example : probes check_50a753d7c8bd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十四条（节选）　新建、改建、扩建住宅和公共建筑实行集中供热的，应当具备热计量及温度调控功能。
条件义务
-/
def check_b5316fb27c78_14 : Clause := .duty "新建、改建、扩建住宅和公共建筑实行集中供热的" "" "具备热计量及温度调控功能"
theorem rule_b5316fb27c78_14 (f : Key → Fact) :
    evaluate check_b5316fb27c78_14 f = .opposed ↔ Opposed check_b5316fb27c78_14 f :=
  opposed_iff _ _
example : probes check_b5316fb27c78_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四十条（节选）　具备热计量及温度调控功能的，应当实行计量收费。
条件义务
-/
def check_b5316fb27c78_40 : Clause := .duty "具备热计量及温度调控功能的" "" "实行计量收费"
theorem rule_b5316fb27c78_40 (f : Key → Fact) :
    evaluate check_b5316fb27c78_40 f = .opposed ↔ Opposed check_b5316fb27c78_40 f :=
  opposed_iff _ _
example : probes check_b5316fb27c78_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十一条（节选）　对证据先行登记保存的，应当出具先行登记保存证据清单。
条件义务
-/
def check_bc659efdb77f_11 : Clause := .duty "对证据先行登记保存的" "" "出具先行登记保存证据清单"
theorem rule_bc659efdb77f_11 (f : Key → Fact) :
    evaluate check_bc659efdb77f_11 f = .opposed ↔ Opposed check_bc659efdb77f_11 f :=
  opposed_iff _ _
example : probes check_bc659efdb77f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十三条（节选）　查封、扣押的物品易腐烂、灭损或者不易保存的，城市管理行政综合执法机关应当妥善处理。
条件义务
-/
def check_bc659efdb77f_13 : Clause := .duty "查封、扣押的物品易腐烂、灭损或者不易保存的" "城市管理行政综合执法机关" "妥善处理"
theorem rule_bc659efdb77f_13 (f : Key → Fact) :
    evaluate check_bc659efdb77f_13 f = .opposed ↔ Opposed check_bc659efdb77f_13 f :=
  opposed_iff _ _
example : probes check_bc659efdb77f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第十四条（节选）　当事人提出的事实、理由和证据成立的，城市管理行政综合执法机关应当采纳。
条件义务
-/
def check_bc659efdb77f_14 : Clause := .duty "当事人提出的事实、理由和证据成立的" "城市管理行政综合执法机关" "采纳"
theorem rule_bc659efdb77f_14 (f : Key → Fact) :
    evaluate check_bc659efdb77f_14 f = .opposed ↔ Opposed check_bc659efdb77f_14 f :=
  opposed_iff _ _
example : probes check_bc659efdb77f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十一条（节选）　因城市建设确需调整绿线的，应当按照法定程序办理。
条件义务
-/
def check_ac4ce39fa7fc_11 : Clause := .duty "因城市建设确需调整绿线的" "" "按照法定程序办理"
theorem rule_ac4ce39fa7fc_11 (f : Key → Fact) :
    evaluate check_ac4ce39fa7fc_11 f = .opposed ↔ Opposed check_ac4ce39fa7fc_11 f :=
  opposed_iff _ _
example : probes check_ac4ce39fa7fc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十二条（节选）　建设项目因特殊情况不能按照规定的标准建设的，应当在市城市绿化行政主管部门或者区（县）园林主管部门指定的区域承担相应面积的绿化补植。
条件义务
-/
def check_ac4ce39fa7fc_12 : Clause := .duty "建设项目因特殊情况不能按照规定的标准建设的" "" "在市城市绿化行政主管部门或者区（县）园林主管部门指定的区域承担相应面积的绿化补植"
theorem rule_ac4ce39fa7fc_12 (f : Key → Fact) :
    evaluate check_ac4ce39fa7fc_12 f = .opposed ↔ Opposed check_ac4ce39fa7fc_12 f :=
  opposed_iff _ _
example : probes check_ac4ce39fa7fc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十条（节选）　引进、调运种子、苗木和其他繁殖材料的，应当按规定检疫。
条件义务
-/
def check_ac4ce39fa7fc_20 : Clause := .duty "引进、调运种子、苗木和其他繁殖材料的" "" "按规定检疫"
theorem rule_ac4ce39fa7fc_20 (f : Key → Fact) :
    evaluate check_ac4ce39fa7fc_20 f = .opposed ↔ Opposed check_ac4ce39fa7fc_20 f :=
  opposed_iff _ _
example : probes check_ac4ce39fa7fc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第七条（节选）　从事巡游车经营的，应当依法取得巡游出租汽车经营权、道路运输经营许可证以及道路运输证方可营运。
条件义务
-/
def check_1593c14a785c_7 : Clause := .duty "从事巡游车经营的" "" "依法取得巡游出租汽车经营权、道路运输经营许可证以及道路运输证方可营运"
theorem rule_1593c14a785c_7 (f : Key → Fact) :
    evaluate check_1593c14a785c_7 f = .opposed ↔ Opposed check_1593c14a785c_7 f :=
  opposed_iff _ _
example : probes check_1593c14a785c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第十条（节选）　从事网约车经营的，应当依法取得网络预约出租汽车经营许可证、网络预约出租汽车运输证方可运营。
条件义务
-/
def check_1593c14a785c_10 : Clause := .duty "从事网约车经营的" "" "依法取得网络预约出租汽车经营许可证、网络预约出租汽车运输证方可运营"
theorem rule_1593c14a785c_10 (f : Key → Fact) :
    evaluate check_1593c14a785c_10 f = .opposed ↔ Opposed check_1593c14a785c_10 f :=
  opposed_iff _ _
example : probes check_1593c14a785c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第八条（节选）　利用公共场地及其空间设置户外商业、公益广告设施的，应当通过公开招标、拍卖的方式取得设置权。
条件义务
-/
def check_b8a3b682fcd5_8 : Clause := .duty "利用公共场地及其空间设置户外商业、公益广告设施的" "" "通过公开招标、拍卖的方式取得设置权"
theorem rule_b8a3b682fcd5_8 (f : Key → Fact) :
    evaluate check_b8a3b682fcd5_8 f = .opposed ↔ Opposed check_b8a3b682fcd5_8 f :=
  opposed_iff _ _
example : probes check_b8a3b682fcd5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第十四条（节选）　行政机关组织企业参加各类培训、学习班需收取费用的，应当依照价格主管部门依法核定的标准收费。
条件义务
-/
def check_55bb1cc815a9_14 : Clause := .duty "行政机关组织企业参加各类培训、学习班需收取费用的" "" "依照价格主管部门依法核定的标准收费"
theorem rule_55bb1cc815a9_14 (f : Key → Fact) :
    evaluate check_55bb1cc815a9_14 f = .opposed ↔ Opposed check_55bb1cc815a9_14 f :=
  opposed_iff _ _
example : probes check_55bb1cc815a9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十条（节选）　有关部门应当按时参加联合审批和现场联合踏勘，并反馈意见。
并列义务
-/
def check_55bb1cc815a9_20 : Clause := .both "有关部门" "按时参加联合审批和现场联合踏勘" "反馈意见"
theorem rule_55bb1cc815a9_20 (f : Key → Fact) :
    evaluate check_55bb1cc815a9_20 f = .opposed ↔ Opposed check_55bb1cc815a9_20 f :=
  opposed_iff _ _
example : probes check_55bb1cc815a9_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十二条（节选）　根据法定条件和程序需要对申请材料的实质内容核实的，行政管理部门应当在法定期限或者承诺的期限内作出决定。
条件义务
-/
def check_55bb1cc815a9_22 : Clause := .duty "根据法定条件和程序需要对申请材料的实质内容核实的" "行政管理部门" "在法定期限或者承诺的期限内作出决定"
theorem rule_55bb1cc815a9_22 (f : Key → Fact) :
    evaluate check_55bb1cc815a9_22 f = .opposed ↔ Opposed check_55bb1cc815a9_22 f :=
  opposed_iff _ _
example : probes check_55bb1cc815a9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十一条（节选）　在提供有偿服务的公共停车场内停放车辆的，机动车驾驶人应当缴纳停车服务费。
条件义务
-/
def check_3d742c8d7643_21 : Clause := .duty "在提供有偿服务的公共停车场内停放车辆的" "机动车驾驶人" "缴纳停车服务费"
theorem rule_3d742c8d7643_21 (f : Key → Fact) :
    evaluate check_3d742c8d7643_21 f = .opposed ↔ Opposed check_3d742c8d7643_21 f :=
  opposed_iff _ _
example : probes check_3d742c8d7643_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十三条（节选）　新购或者外地迁入的机动车需在本市办理注册登记或者转移登记的，应当符合依法经国务院批准执行的机动车污染物排放标准。
条件义务
-/
def check_bb0aee8de5a2_13 : Clause := .duty "新购或者外地迁入的机动车需在本市办理注册登记或者转移登记的" "" "符合依法经国务院批准执行的机动车污染物排放标准"
theorem rule_bb0aee8de5a2_13 (f : Key → Fact) :
    evaluate check_bb0aee8de5a2_13 f = .opposed ↔ Opposed check_bb0aee8de5a2_13 f :=
  opposed_iff _ _
example : probes check_bb0aee8de5a2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十八条（节选）　在用机动车定期排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_bb0aee8de5a2_18 : Clause := .ban "在用机动车定期排放检验不合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_bb0aee8de5a2_18 (f : Key → Fact) :
    evaluate check_bb0aee8de5a2_18 f = .opposed ↔ Opposed check_bb0aee8de5a2_18 f :=
  opposed_iff _ _
example : probes check_bb0aee8de5a2_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第八条（节选）　修建道路、管道以及停电、停水、切断通信线路可能影响灭火救援的，有关单位应当在施工前通知所在地的消防救援机构。
条件义务
-/
def check_1750f1c76530_8 : Clause := .duty "修建道路、管道以及停电、停水、切断通信线路可能影响灭火救援的" "有关单位" "在施工前通知所在地的消防救援机构"
theorem rule_1750f1c76530_8 (f : Key → Fact) :
    evaluate check_1750f1c76530_8 f = .opposed ↔ Opposed check_1750f1c76530_8 f :=
  opposed_iff _ _
example : probes check_1750f1c76530_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十七条（节选）　交通拥堵时段发生火灾或者其他灾害事故的，交通管理指挥人员应当保证消防车迅速通行。
条件义务
-/
def check_1750f1c76530_27 : Clause := .duty "交通拥堵时段发生火灾或者其他灾害事故的" "交通管理指挥人员" "保证消防车迅速通行"
theorem rule_1750f1c76530_27 (f : Key → Fact) :
    evaluate check_1750f1c76530_27 f = .opposed ↔ Opposed check_1750f1c76530_27 f :=
  opposed_iff _ _
example : probes check_1750f1c76530_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十三条（节选）　业主共同决定或者业主委员会要求对物业服务项目收支情况进行审计的，物业服务企业应当予以配合。
条件义务
-/
def check_5a700e25ed78_33 : Clause := .duty "业主共同决定或者业主委员会要求对物业服务项目收支情况进行审计的" "物业服务企业" "予以配合"
theorem rule_5a700e25ed78_33 (f : Key → Fact) :
    evaluate check_5a700e25ed78_33 f = .opposed ↔ Opposed check_5a700e25ed78_33 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十四条（节选）　业主大会决定续聘的，业主委员会应当在物业服务合同期限届满一个月前与物业服务企业续签物业服务合同。
条件义务
-/
def check_5a700e25ed78_34 : Clause := .duty "业主大会决定续聘的" "业主委员会" "在物业服务合同期限届满一个月前与物业服务企业续签物业服务合同"
theorem rule_5a700e25ed78_34 (f : Key → Fact) :
    evaluate check_5a700e25ed78_34 f = .opposed ↔ Opposed check_5a700e25ed78_34 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十八条（节选）　业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的，应当及时续交。
条件义务
-/
def check_5a700e25ed78_48 : Clause := .duty "业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的" "" "及时续交"
theorem rule_5a700e25ed78_48 (f : Key → Fact) :
    evaluate check_5a700e25ed78_48 f = .opposed ↔ Opposed check_5a700e25ed78_48 f :=
  opposed_iff _ _
example : probes check_5a700e25ed78_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十一条（节选）　非居民生活用水户因特殊原因需要调整用水计划的，应当向市计划节约用水管理机构提出申请。
条件义务
-/
def check_6ecc7719b904_11 : Clause := .duty "非居民生活用水户因特殊原因需要调整用水计划的" "" "向市计划节约用水管理机构提出申请"
theorem rule_6ecc7719b904_11 (f : Key → Fact) :
    evaluate check_6ecc7719b904_11 f = .opposed ↔ Opposed check_6ecc7719b904_11 f :=
  opposed_iff _ _
example : probes check_6ecc7719b904_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十三条（节选）　用水户有两个以上不同水源或者两类以上不同性质用水的，应当分别安装用水计量设施。
条件义务
-/
def check_6ecc7719b904_13 : Clause := .duty "用水户有两个以上不同水源或者两类以上不同性质用水的" "" "分别安装用水计量设施"
theorem rule_6ecc7719b904_13 (f : Key → Fact) :
    evaluate check_6ecc7719b904_13 f = .opposed ↔ Opposed check_6ecc7719b904_13 f :=
  opposed_iff _ _
example : probes check_6ecc7719b904_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十六条（节选）　市、区（县）人民政府应当将农业节约用水设施建设投入纳入国民经济和社会发展计划，并将农业节约用水管理工作纳入水资源管理责任和考核制度。
并列义务
-/
def check_6ecc7719b904_26 : Clause := .both "市、区（县）人民政府" "将农业节约用水设施建设投入纳入国民经济和社会发展计划" "将农业节约用水管理工作纳入水资源管理责任和考核制度"
theorem rule_6ecc7719b904_26 (f : Key → Fact) :
    evaluate check_6ecc7719b904_26 f = .opposed ↔ Opposed check_6ecc7719b904_26 f :=
  opposed_iff _ _
example : probes check_6ecc7719b904_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十条（节选）　因城市轨道交通建设确需迁移绿化、市政公用设施、管线的，相关部门、产权单位和管理单位应当予以支持配合。
条件义务
-/
def check_5c8ff840c3c6_10 : Clause := .duty "因城市轨道交通建设确需迁移绿化、市政公用设施、管线的" "相关部门、产权单位和管理单位" "予以支持配合"
theorem rule_5c8ff840c3c6_10 (f : Key → Fact) :
    evaluate check_5c8ff840c3c6_10 f = .opposed ↔ Opposed check_5c8ff840c3c6_10 f :=
  opposed_iff _ _
example : probes check_5c8ff840c3c6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十二条（节选）　市住房和城乡建设主管部门、交通运输主管部门应当根据城市轨道交通线网规划和建设规划划定城市轨道交通线路安全保护区，并向社会公告。
并列义务
-/
def check_5c8ff840c3c6_12 : Clause := .both "市住房和城乡建设主管部门、交通运输主管部门" "根据城市轨道交通线网规划和建设规划划定城市轨道交通线路安全保护区" "向社会公告"
theorem rule_5c8ff840c3c6_12 (f : Key → Fact) :
    evaluate check_5c8ff840c3c6_12 f = .opposed ↔ Opposed check_5c8ff840c3c6_12 f :=
  opposed_iff _ _
example : probes check_5c8ff840c3c6_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十六条（节选）　在城市轨道交通建设和运营线路安全保护区内进行作业的，应当征得城市轨道交通经营单位同意。
条件义务
-/
def check_5c8ff840c3c6_16 : Clause := .duty "在城市轨道交通建设和运营线路安全保护区内进行作业的" "" "征得城市轨道交通经营单位同意"
theorem rule_5c8ff840c3c6_16 (f : Key → Fact) :
    evaluate check_5c8ff840c3c6_16 f = .opposed ↔ Opposed check_5c8ff840c3c6_16 f :=
  opposed_iff _ _
example : probes check_5c8ff840c3c6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十八条（节选）　检查维护管线需要城市轨道交通经营单位配合的，城市轨道交通经营单位应当提供便利。
条件义务
-/
def check_5c8ff840c3c6_18 : Clause := .duty "检查维护管线需要城市轨道交通经营单位配合的" "城市轨道交通经营单位" "提供便利"
theorem rule_5c8ff840c3c6_18 (f : Key → Fact) :
    evaluate check_5c8ff840c3c6_18 f = .opposed ↔ Opposed check_5c8ff840c3c6_18 f :=
  opposed_iff _ _
example : probes check_5c8ff840c3c6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十三条（节选）　城市轨道交通因故不能正常运营的，应当对持有效票据的乘客退还票款。
条件义务
-/
def check_5c8ff840c3c6_23 : Clause := .duty "城市轨道交通因故不能正常运营的" "" "对持有效票据的乘客退还票款"
theorem rule_5c8ff840c3c6_23 (f : Key → Fact) :
    evaluate check_5c8ff840c3c6_23 f = .opposed ↔ Opposed check_5c8ff840c3c6_23 f :=
  opposed_iff _ _
example : probes check_5c8ff840c3c6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
