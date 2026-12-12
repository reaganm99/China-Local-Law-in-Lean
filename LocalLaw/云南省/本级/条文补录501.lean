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

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十条（节选）　三江并流遗产地规划在报批前，编制部门应当征求有关行政主管部门的意见并依法办理有关手续。
阶段义务
-/
def check_66a9e790836c_10 : Clause := .duty "三江并流遗产地规划在报批前" "编制部门" "征求有关行政主管部门的意见并依法办理有关手续"
theorem rule_66a9e790836c_10 (f : Key → Fact) :
    evaluate check_66a9e790836c_10 f = .opposed ↔ Opposed check_66a9e790836c_10 f :=
  opposed_iff _ _
example : probes check_66a9e790836c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十七条（节选）　未经县级以上人民政府同意或者授权，有关部门不得对个体工商户和私营企业进行检查、考核、评比、升级、达标活动。
批准或同意等前提
-/
def check_0ba4a75d5e8c_17 : Clause := .ban "未经县级以上人民政府同意或者授权" "有关部门" "对个体工商户和私营企业进行检查、考核、评比、升级、达标活动"
theorem rule_0ba4a75d5e8c_17 (f : Key → Fact) :
    evaluate check_0ba4a75d5e8c_17 f = .opposed ↔ Opposed check_0ba4a75d5e8c_17 f :=
  opposed_iff _ _
example : probes check_0ba4a75d5e8c_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十六条（节选）　省人大常委会会议审议时，应当邀请提出议案的部分代表列席会议。
阶段义务
-/
def check_e9109e2158a0_16 : Clause := .duty "省人大常委会会议审议时" "" "邀请提出议案的部分代表列席会议"
theorem rule_e9109e2158a0_16 (f : Key → Fact) :
    evaluate check_e9109e2158a0_16 f = .opposed ↔ Opposed check_e9109e2158a0_16 f :=
  opposed_iff _ _
example : probes check_e9109e2158a0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十八条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_97c3cc85b930_38 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_97c3cc85b930_38 (f : Key → Fact) :
    evaluate check_97c3cc85b930_38 f = .opposed ↔ Opposed check_97c3cc85b930_38 f :=
  opposed_iff _ _
example : probes check_97c3cc85b930_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十三条（节选）　省人大常委会接受地方国家机关工作人员辞职后，应当予以公告。
阶段义务
-/
def check_07c036b9f43e_23 : Clause := .duty "省人大常委会接受地方国家机关工作人员辞职后" "" "予以公告"
theorem rule_07c036b9f43e_23 (f : Key → Fact) :
    evaluate check_07c036b9f43e_23 f = .opposed ↔ Opposed check_07c036b9f43e_23 f :=
  opposed_iff _ _
example : probes check_07c036b9f43e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第七条（节选）　省人民政府有关部门在编制总体规划、年度计划草案过程中，应当向省人大财经委通报草案编制的主要情况。
阶段义务
-/
def check_45e8c844b237_7 : Clause := .duty "省人民政府有关部门在编制总体规划、年度计划草案过程中" "" "向省人大财经委通报草案编制的主要情况"
theorem rule_45e8c844b237_7 (f : Key → Fact) :
    evaluate check_45e8c844b237_7 f = .opposed ↔ Opposed check_45e8c844b237_7 f :=
  opposed_iff _ _
example : probes check_45e8c844b237_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十二条（节选）　省人大财经委举行会议初步审查年度计划草案时，省人民政府有关部门主要负责人应当到会汇报。
阶段义务
-/
def check_45e8c844b237_12 : Clause := .duty "省人大财经委举行会议初步审查年度计划草案时" "省人民政府有关部门主要负责人" "到会汇报"
theorem rule_45e8c844b237_12 (f : Key → Fact) :
    evaluate check_45e8c844b237_12 f = .opposed ↔ Opposed check_45e8c844b237_12 f :=
  opposed_iff _ _
example : probes check_45e8c844b237_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第四条（节选）　省人大常委会组织执法检查、视察和调查研究时，应当邀请有关的省人大代表参加。
阶段义务
-/
def check_801d57c97d13_4 : Clause := .duty "省人大常委会组织执法检查、视察和调查研究时" "" "邀请有关的省人大代表参加"
theorem rule_801d57c97d13_4 (f : Key → Fact) :
    evaluate check_801d57c97d13_4 f = .opposed ↔ Opposed check_801d57c97d13_4 f :=
  opposed_iff _ _
example : probes check_801d57c97d13_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第九条（节选）　省人大常委会讨论、决定重大事项前，有关的专门委员会或者工作委员会应当广泛听取有关机关、人大代表、人民群众和社会各方面的意见。
阶段义务
-/
def check_0669701bbd59_9 : Clause := .duty "省人大常委会讨论、决定重大事项前" "有关的专门委员会或者工作委员会" "广泛听取有关机关、人大代表、人民群众和社会各方面的意见"
theorem rule_0669701bbd59_9 (f : Key → Fact) :
    evaluate check_0669701bbd59_9 f = .opposed ↔ Opposed check_0669701bbd59_9 f :=
  opposed_iff _ _
example : probes check_0669701bbd59_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十一条（节选）　上级工会收到企业缴纳的工会经费后，应当按照规定比例及时拨付给企业工会。
阶段义务
-/
def check_7f8c9d6542a0_31 : Clause := .duty "上级工会收到企业缴纳的工会经费后" "" "按照规定比例及时拨付给企业工会"
theorem rule_7f8c9d6542a0_31 (f : Key → Fact) :
    evaluate check_7f8c9d6542a0_31 f = .opposed ↔ Opposed check_7f8c9d6542a0_31 f :=
  opposed_iff _ _
example : probes check_7f8c9d6542a0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十四条（节选）　用户用电结构发生变化时，应当及时重新核定电量比例。
阶段义务
-/
def check_84dfb87b5f1a_14 : Clause := .duty "用户用电结构发生变化时" "" "及时重新核定电量比例"
theorem rule_84dfb87b5f1a_14 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_14 f = .opposed ↔ Opposed check_84dfb87b5f1a_14 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十八条（节选）　引起停电或者限电的原因消除后，供电企业应当尽快恢复供电。
阶段义务
-/
def check_84dfb87b5f1a_18 : Clause := .duty "引起停电或者限电的原因消除后" "供电企业" "尽快恢复供电"
theorem rule_84dfb87b5f1a_18 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_18 f = .opposed ↔ Opposed check_84dfb87b5f1a_18 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十四条（节选）　在办完手续后，供电企业应当按照约定时间供电或者终止供电。
阶段义务
-/
def check_84dfb87b5f1a_24 : Clause := .duty "在办完手续后" "供电企业" "按照约定时间供电或者终止供电"
theorem rule_84dfb87b5f1a_24 (f : Key → Fact) :
    evaluate check_84dfb87b5f1a_24 f = .opposed ↔ Opposed check_84dfb87b5f1a_24 f :=
  opposed_iff _ _
example : probes check_84dfb87b5f1a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十三条（节选）　信息化项目建设竣工后，建设单位应当按照国家标准或者行业标准进行测试并按国家规定进行验收。
阶段义务
-/
def check_e153af2ce67c_13 : Clause := .duty "信息化项目建设竣工后" "建设单位" "按照国家标准或者行业标准进行测试并按国家规定进行验收"
theorem rule_e153af2ce67c_13 (f : Key → Fact) :
    evaluate check_e153af2ce67c_13 f = .opposed ↔ Opposed check_e153af2ce67c_13 f :=
  opposed_iff _ _
example : probes check_e153af2ce67c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第十九条（节选）　警务辅助人员协助人民警察开展与执法有关的辅助性工作时，应当全程录音录像。
阶段义务
-/
def check_78a7762085a8_19 : Clause := .duty "警务辅助人员协助人民警察开展与执法有关的辅助性工作时" "" "全程录音录像"
theorem rule_78a7762085a8_19 (f : Key → Fact) :
    evaluate check_78a7762085a8_19 f = .opposed ↔ Opposed check_78a7762085a8_19 f :=
  opposed_iff _ _
example : probes check_78a7762085a8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第二十九条（节选）　警务辅助人员离职时，公安机关应当收回所配发的工作证件、制式服装和标识。
阶段义务
-/
def check_78a7762085a8_29 : Clause := .duty "警务辅助人员离职时" "公安机关" "收回所配发的工作证件、制式服装和标识"
theorem rule_78a7762085a8_29 (f : Key → Fact) :
    evaluate check_78a7762085a8_29 f = .opposed ↔ Opposed check_78a7762085a8_29 f :=
  opposed_iff _ _
example : probes check_78a7762085a8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十四条（节选）　农业机械驾驶、操作人员转籍或者其驾驶证、操作证的内容发生变化时，应当到原发证机关办理异动登记手续。
阶段义务
-/
def check_20cb3e65ad13_14 : Clause := .duty "农业机械驾驶、操作人员转籍或者其驾驶证、操作证的内容发生变化时" "" "到原发证机关办理异动登记手续"
theorem rule_20cb3e65ad13_14 (f : Key → Fact) :
    evaluate check_20cb3e65ad13_14 f = .opposed ↔ Opposed check_20cb3e65ad13_14 f :=
  opposed_iff _ _
example : probes check_20cb3e65ad13_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十五条（节选）　农机监理机构检验、审验农业机械及其驾驶、操作人员时，应当执行国家和省人民政府规定的收费标准。
阶段义务
-/
def check_20cb3e65ad13_15 : Clause := .duty "农机监理机构检验、审验农业机械及其驾驶、操作人员时" "" "执行国家和省人民政府规定的收费标准"
theorem rule_20cb3e65ad13_15 (f : Key → Fact) :
    evaluate check_20cb3e65ad13_15 f = .opposed ↔ Opposed check_20cb3e65ad13_15 f :=
  opposed_iff _ _
example : probes check_20cb3e65ad13_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十四条（节选）　未经上级农业机械管理部门批准，不得改变学校的办学方向和财产关系。
批准或同意等前提
-/
def check_98bcad48424e_14 : Clause := .ban "未经上级农业机械管理部门批准" "" "改变学校的办学方向和财产关系"
theorem rule_98bcad48424e_14 (f : Key → Fact) :
    evaluate check_98bcad48424e_14 f = .opposed ↔ Opposed check_98bcad48424e_14 f :=
  opposed_iff _ _
example : probes check_98bcad48424e_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十八条（节选）　救灾抢险结束后，应当给予农业机械所有者适当经济补偿。
阶段义务
-/
def check_98bcad48424e_18 : Clause := .duty "救灾抢险结束后" "" "给予农业机械所有者适当经济补偿"
theorem rule_98bcad48424e_18 (f : Key → Fact) :
    evaluate check_98bcad48424e_18 f = .opposed ↔ Opposed check_98bcad48424e_18 f :=
  opposed_iff _ _
example : probes check_98bcad48424e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十条（节选）　环境保护行政主管部门审批环境影响报告书时，应当征得同级农业行政主管部门同意。
阶段义务
-/
def check_5daa6db1bd0f_10 : Clause := .duty "环境保护行政主管部门审批环境影响报告书时" "" "征得同级农业行政主管部门同意"
theorem rule_5daa6db1bd0f_10 (f : Key → Fact) :
    evaluate check_5daa6db1bd0f_10 f = .opposed ↔ Opposed check_5daa6db1bd0f_10 f :=
  opposed_iff _ _
example : probes check_5daa6db1bd0f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十七条（节选）　因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时，县（市、区）、乡（镇）人民政府应当及时组织修复。
阶段义务
-/
def check_d68e3d3cfcfe_27 : Clause := .duty "因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时" "县（市、区）、乡（镇）人民政府" "及时组织修复"
theorem rule_d68e3d3cfcfe_27 (f : Key → Fact) :
    evaluate check_d68e3d3cfcfe_27 f = .opposed ↔ Opposed check_d68e3d3cfcfe_27 f :=
  opposed_iff _ _
example : probes check_d68e3d3cfcfe_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十条（节选）　出版单位发行其出版物前，应当按规定向国家有关单位和省新闻出版（版权）行政部门及省图书馆免费送交样本。
阶段义务
-/
def check_2599469c35d0_20 : Clause := .duty "出版单位发行其出版物前" "" "按规定向国家有关单位和省新闻出版（版权）行政部门及省图书馆免费送交样本"
theorem rule_2599469c35d0_20 (f : Key → Fact) :
    evaluate check_2599469c35d0_20 f = .opposed ↔ Opposed check_2599469c35d0_20 f :=
  opposed_iff _ _
example : probes check_2599469c35d0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十六条（节选）　动物防疫监督工作人员执行公务进入饲养、生产、经营动物、动物产品的场所依法进行采样、留验、抽检以及查阅、复制、拍摄、摘录、登记保存相关资料时，有关单位和个人应当予以配合。
阶段义务
-/
def check_423421a802a5_26 : Clause := .duty "动物防疫监督工作人员执行公务进入饲养、生产、经营动物、动物产品的场所依法进行采样、留验、抽检以及查阅、复制、拍摄、摘录、登记保存相关资料时" "有关单位和个人" "予以配合"
theorem rule_423421a802a5_26 (f : Key → Fact) :
    evaluate check_423421a802a5_26 f = .opposed ↔ Opposed check_423421a802a5_26 f :=
  opposed_iff _ _
example : probes check_423421a802a5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十三条（节选）　申请人在取得《设置医疗机构批准书》后，应当在规定的有效期内设置。
阶段义务
-/
def check_eb51bd8a8dac_13 : Clause := .duty "申请人在取得《设置医疗机构批准书》后" "" "在规定的有效期内设置"
theorem rule_eb51bd8a8dac_13 (f : Key → Fact) :
    evaluate check_eb51bd8a8dac_13 f = .opposed ↔ Opposed check_eb51bd8a8dac_13 f :=
  opposed_iff _ _
example : probes check_eb51bd8a8dac_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十六条（节选）　医疗机构取得《医疗机构执业许可证》后，应当依法到相关部门办理登记手续。
阶段义务
-/
def check_eb51bd8a8dac_16 : Clause := .duty "医疗机构取得《医疗机构执业许可证》后" "" "依法到相关部门办理登记手续"
theorem rule_eb51bd8a8dac_16 (f : Key → Fact) :
    evaluate check_eb51bd8a8dac_16 f = .opposed ↔ Opposed check_eb51bd8a8dac_16 f :=
  opposed_iff _ _
example : probes check_eb51bd8a8dac_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十一条（节选）　遇有突发事件及其他威胁人民群众生命健康的紧急情况时，医疗机构及其卫生技术人员应当服从县级以上卫生行政部门的调遣。
阶段义务
-/
def check_eb51bd8a8dac_21 : Clause := .duty "遇有突发事件及其他威胁人民群众生命健康的紧急情况时" "医疗机构及其卫生技术人员" "服从县级以上卫生行政部门的调遣"
theorem rule_eb51bd8a8dac_21 (f : Key → Fact) :
    evaluate check_eb51bd8a8dac_21 f = .opposed ↔ Opposed check_eb51bd8a8dac_21 f :=
  opposed_iff _ _
example : probes check_eb51bd8a8dac_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十五条（节选）　历史文化名城、名镇、名村、名街公布后，其所在地的县级以上人民政府应当组织编制保护规划和保护详细规划。
阶段义务
-/
def check_de6d0d43c97f_15 : Clause := .duty "历史文化名城、名镇、名村、名街公布后" "其所在地的县级以上人民政府" "组织编制保护规划和保护详细规划"
theorem rule_de6d0d43c97f_15 (f : Key → Fact) :
    evaluate check_de6d0d43c97f_15 f = .opposed ↔ Opposed check_de6d0d43c97f_15 f :=
  opposed_iff _ _
example : probes check_de6d0d43c97f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十三条（节选）　人民法院作出人身安全保护令后，应当送达申请人、被申请人、公安机关以及居民委员会、村民委员会、被申请人所在单位等有关组织。
阶段义务
-/
def check_169c35ea7c19_43 : Clause := .duty "人民法院作出人身安全保护令后" "" "送达申请人、被申请人、公安机关以及居民委员会、村民委员会、被申请人所在单位等有关组织"
theorem rule_169c35ea7c19_43 (f : Key → Fact) :
    evaluate check_169c35ea7c19_43 f = .opposed ↔ Opposed check_169c35ea7c19_43 f :=
  opposed_iff _ _
example : probes check_169c35ea7c19_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十条（节选）　专项发展规划批准后，编制机关应当将该规划文本抄送同级发展改革部门。
阶段义务
-/
def check_d41f376829e3_20 : Clause := .duty "专项发展规划批准后" "编制机关" "将该规划文本抄送同级发展改革部门"
theorem rule_d41f376829e3_20 (f : Key → Fact) :
    evaluate check_d41f376829e3_20 f = .opposed ↔ Opposed check_d41f376829e3_20 f :=
  opposed_iff _ _
example : probes check_d41f376829e3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第十一条（节选）　古茶树保护范围划定后，应当报上一级林业草原主管部门备案。
阶段义务
-/
def check_7728ff36266a_11 : Clause := .duty "古茶树保护范围划定后" "" "报上一级林业草原主管部门备案"
theorem rule_7728ff36266a_11 (f : Key → Fact) :
    evaluate check_7728ff36266a_11 f = .opposed ↔ Opposed check_7728ff36266a_11 f :=
  opposed_iff _ _
example : probes check_7728ff36266a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第二十八条（节选）　司法鉴定机构受理鉴定委托后，应当指派本机构两名以上具有该司法鉴定事项执业资格的司法鉴定人实施鉴定。
阶段义务
-/
def check_1e78d0a27883_28 : Clause := .duty "司法鉴定机构受理鉴定委托后" "" "指派本机构两名以上具有该司法鉴定事项执业资格的司法鉴定人实施鉴定"
theorem rule_1e78d0a27883_28 (f : Key → Fact) :
    evaluate check_1e78d0a27883_28 f = .opposed ↔ Opposed check_1e78d0a27883_28 f :=
  opposed_iff _ _
example : probes check_1e78d0a27883_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十三条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_82e591382a37_43 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果书面或者口头反馈审查要求、审查建议提起人"
theorem rule_82e591382a37_43 (f : Key → Fact) :
    evaluate check_82e591382a37_43 f = .opposed ↔ Opposed check_82e591382a37_43 f :=
  opposed_iff _ _
example : probes check_82e591382a37_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第十七条（节选）　州（市）、县（市、区）人民政府主要负责人述职时，应当报告本行政区域内组织开展国防教育工作的情况。
阶段义务
-/
def check_d16edf810fe1_17 : Clause := .duty "州（市）、县（市、区）人民政府主要负责人述职时" "" "报告本行政区域内组织开展国防教育工作的情况"
theorem rule_d16edf810fe1_17 (f : Key → Fact) :
    evaluate check_d16edf810fe1_17 f = .opposed ↔ Opposed check_d16edf810fe1_17 f :=
  opposed_iff _ _
example : probes check_d16edf810fe1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十四条（节选）　村庄规划报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_bba0e05a6b9b_14 : Clause := .duty "村庄规划报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_bba0e05a6b9b_14 (f : Key → Fact) :
    evaluate check_bba0e05a6b9b_14 f = .opposed ↔ Opposed check_bba0e05a6b9b_14 f :=
  opposed_iff _ _
example : probes check_bba0e05a6b9b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第二十九条（节选）　城市、县级人民政府城乡规划主管部门对申请材料进行审查后，应当在20日内作出决定。
阶段义务
-/
def check_bba0e05a6b9b_29 : Clause := .duty "城市、县级人民政府城乡规划主管部门对申请材料进行审查后" "" "在20日内作出决定"
theorem rule_bba0e05a6b9b_29 (f : Key → Fact) :
    evaluate check_bba0e05a6b9b_29 f = .opposed ↔ Opposed check_bba0e05a6b9b_29 f :=
  opposed_iff _ _
example : probes check_bba0e05a6b9b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十六条（节选）　有关部门在办理外来投资企业按照规定申请专项资金时，应当与本省同类企业同等对待。
阶段义务
-/
def check_29ddc9b31494_26 : Clause := .duty "有关部门在办理外来投资企业按照规定申请专项资金时" "" "与本省同类企业同等对待"
theorem rule_29ddc9b31494_26 (f : Key → Fact) :
    evaluate check_29ddc9b31494_26 f = .opposed ↔ Opposed check_29ddc9b31494_26 f :=
  opposed_iff _ _
example : probes check_29ddc9b31494_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十六条（节选）　生态环境主管部门或者其他负有大气环境保护监督管理职责的部门接到大气污染违法行为举报后，应当按照规定进行登记、核实并处理。
阶段义务
-/
def check_7174976d2d29_16 : Clause := .duty "生态环境主管部门或者其他负有大气环境保护监督管理职责的部门接到大气污染违法行为举报后" "" "按照规定进行登记、核实并处理"
theorem rule_7174976d2d29_16 (f : Key → Fact) :
    evaluate check_7174976d2d29_16 f = .opposed ↔ Opposed check_7174976d2d29_16 f :=
  opposed_iff _ _
example : probes check_7174976d2d29_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十二条（节选）　建设项目设计单位在编制项目设计文件时，应当同时编制安全设施设计文件或者在设计文件中包含安全设施设计内容。
阶段义务
-/
def check_2f23ad7f1a9c_22 : Clause := .duty "建设项目设计单位在编制项目设计文件时" "" "同时编制安全设施设计文件或者在设计文件中包含安全设施设计内容"
theorem rule_2f23ad7f1a9c_22 (f : Key → Fact) :
    evaluate check_2f23ad7f1a9c_22 f = .opposed ↔ Opposed check_2f23ad7f1a9c_22 f :=
  opposed_iff _ _
example : probes check_2f23ad7f1a9c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十一条（节选）　负有安全生产监督管理职责的部门接到事故报告后，应当立即按照国家有关规定上报事故情况。
阶段义务
-/
def check_2f23ad7f1a9c_51 : Clause := .duty "负有安全生产监督管理职责的部门接到事故报告后" "" "立即按照国家有关规定上报事故情况"
theorem rule_2f23ad7f1a9c_51 (f : Key → Fact) :
    evaluate check_2f23ad7f1a9c_51 f = .opposed ↔ Opposed check_2f23ad7f1a9c_51 f :=
  opposed_iff _ _
example : probes check_2f23ad7f1a9c_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十七条（节选）　未经省级以上人民政府宗教事务部门或者省级以上人民政府批准，任何组织或者个人不得寻访、认定活佛转世灵童。
批准或同意等前提
-/
def check_e4e4c62831a2_27 : Clause := .ban "未经省级以上人民政府宗教事务部门或者省级以上人民政府批准" "任何组织或者个人" "寻访、认定活佛转世灵童"
theorem rule_e4e4c62831a2_27 (f : Key → Fact) :
    evaluate check_e4e4c62831a2_27 f = .opposed ↔ Opposed check_e4e4c62831a2_27 f :=
  opposed_iff _ _
example : probes check_e4e4c62831a2_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十一条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_45c62a798ac7_41 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_45c62a798ac7_41 (f : Key → Fact) :
    evaluate check_45c62a798ac7_41 f = .opposed ↔ Opposed check_45c62a798ac7_41 f :=
  opposed_iff _ _
example : probes check_45c62a798ac7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二十三条（节选）　国民经济计划执行情况和预算执行情况发生重大变化时，县级以上人民政府有关部门应当及时向本级人民代表大会有关专门委员会和常务委员会有关工作机构通报具体情况和应对措施。
阶段义务
-/
def check_3bc990566fe4_23 : Clause := .duty "国民经济计划执行情况和预算执行情况发生重大变化时" "县级以上人民政府有关部门" "及时向本级人民代表大会有关专门委员会和常务委员会有关工作机构通报具体情况和应对措施"
theorem rule_3bc990566fe4_23 (f : Key → Fact) :
    evaluate check_3bc990566fe4_23 f = .opposed ↔ Opposed check_3bc990566fe4_23 f :=
  opposed_iff _ _
example : probes check_3bc990566fe4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十八条（节选）　新建住宅小区和实施旧城改造工程时，土地、规划、城市建设等有关部门应当把居民委员会的办公用房列为公共服务性配套设施。
阶段义务
-/
def check_ec663dc1983d_18 : Clause := .duty "新建住宅小区和实施旧城改造工程时" "土地、规划、城市建设等有关部门" "把居民委员会的办公用房列为公共服务性配套设施"
theorem rule_ec663dc1983d_18 (f : Key → Fact) :
    evaluate check_ec663dc1983d_18 f = .opposed ↔ Opposed check_ec663dc1983d_18 f :=
  opposed_iff _ _
example : probes check_ec663dc1983d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十八条（节选）　公安机关、人民检察院、人民法院在侦查、起诉、审判性侵害案件时，应当采取措施保护受害妇女的隐私权和名誉权。
阶段义务
-/
def check_8db231baf677_38 : Clause := .duty "公安机关、人民检察院、人民法院在侦查、起诉、审判性侵害案件时" "" "采取措施保护受害妇女的隐私权和名誉权"
theorem rule_8db231baf677_38 (f : Key → Fact) :
    evaluate check_8db231baf677_38 f = .opposed ↔ Opposed check_8db231baf677_38 f :=
  opposed_iff _ _
example : probes check_8db231baf677_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第七条（节选）　县级以上人民政府有关部门在对企业、事业单位、社会组织监督检查时，应当引导其依法组建工会。
阶段义务
-/
def check_422f3b11db0d_7 : Clause := .duty "县级以上人民政府有关部门在对企业、事业单位、社会组织监督检查时" "" "引导其依法组建工会"
theorem rule_422f3b11db0d_7 (f : Key → Fact) :
    evaluate check_422f3b11db0d_7 f = .opposed ↔ Opposed check_422f3b11db0d_7 f :=
  opposed_iff _ _
example : probes check_422f3b11db0d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十四条（节选）　政府有关部门和企业、事业单位、社会组织在起草、修改劳动合同文本或者条款时，应当听取工会的意见。
阶段义务
-/
def check_422f3b11db0d_14 : Clause := .duty "政府有关部门和企业、事业单位、社会组织在起草、修改劳动合同文本或者条款时" "" "听取工会的意见"
theorem rule_422f3b11db0d_14 (f : Key → Fact) :
    evaluate check_422f3b11db0d_14 f = .opposed ↔ Opposed check_422f3b11db0d_14 f :=
  opposed_iff _ _
example : probes check_422f3b11db0d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十七条（节选）　上级工会及劳动保护监督检查员依法对安全生产进行监督检查时，企业、事业单位、社会组织应当给予必要支持。
阶段义务
-/
def check_422f3b11db0d_17 : Clause := .duty "上级工会及劳动保护监督检查员依法对安全生产进行监督检查时" "企业、事业单位、社会组织" "给予必要支持"
theorem rule_422f3b11db0d_17 (f : Key → Fact) :
    evaluate check_422f3b11db0d_17 f = .opposed ↔ Opposed check_422f3b11db0d_17 f :=
  opposed_iff _ _
example : probes check_422f3b11db0d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十二条（节选）　因工作调动、参加工作或者升学而迁离农场、林场时，应当按照城镇居民户口办理迁移手续。
阶段义务
-/
def check_e50a3e8d0d6a_12 : Clause := .duty "因工作调动、参加工作或者升学而迁离农场、林场时" "" "按照城镇居民户口办理迁移手续"
theorem rule_e50a3e8d0d6a_12 (f : Key → Fact) :
    evaluate check_e50a3e8d0d6a_12 f = .opposed ↔ Opposed check_e50a3e8d0d6a_12 f :=
  opposed_iff _ _
example : probes check_e50a3e8d0d6a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十七条（节选）　在办理手续期间，不得强令其辞职、退职或者退学。
阶段禁止
-/
def check_e50a3e8d0d6a_27 : Clause := .ban "在办理手续期间" "" "强令其辞职、退职或者退学"
theorem rule_e50a3e8d0d6a_27 (f : Key → Fact) :
    evaluate check_e50a3e8d0d6a_27 f = .opposed ↔ Opposed check_e50a3e8d0d6a_27 f :=
  opposed_iff _ _
example : probes check_e50a3e8d0d6a_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第二十七条（节选）　上级林业行政部门在安排年度商品木材采伐指标时，应当根据民族自治地方的资源状况和实际需要适当增加。
阶段义务
-/
def check_f6470282491c_27 : Clause := .duty "上级林业行政部门在安排年度商品木材采伐指标时" "" "根据民族自治地方的资源状况和实际需要适当增加"
theorem rule_f6470282491c_27 (f : Key → Fact) :
    evaluate check_f6470282491c_27 f = .opposed ↔ Opposed check_f6470282491c_27 f :=
  opposed_iff _ _
example : probes check_f6470282491c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第九条（节选）　经批准的水资源规划需要修改时，应当按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_69744c08ff10_9 : Clause := .duty "经批准的水资源规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_69744c08ff10_9 (f : Key → Fact) :
    evaluate check_69744c08ff10_9 f = .opposed ↔ Opposed check_69744c08ff10_9 f :=
  opposed_iff _ _
example : probes check_69744c08ff10_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十七条（节选）　人民法院在审理离婚案件时，应当对有未成年子女的夫妻双方提供家庭教育指导。
阶段义务
-/
def check_d0a85bb772f3_37 : Clause := .duty "人民法院在审理离婚案件时" "" "对有未成年子女的夫妻双方提供家庭教育指导"
theorem rule_d0a85bb772f3_37 (f : Key → Fact) :
    evaluate check_d0a85bb772f3_37 f = .opposed ↔ Opposed check_d0a85bb772f3_37 f :=
  opposed_iff _ _
example : probes check_d0a85bb772f3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十五条（节选）　工程通过验收后，承包方应当开具工程质量保修书。
阶段义务
-/
def check_5ef6de54a6c4_35 : Clause := .duty "工程通过验收后" "承包方" "开具工程质量保修书"
theorem rule_5ef6de54a6c4_35 (f : Key → Fact) :
    evaluate check_5ef6de54a6c4_35 f = .opposed ↔ Opposed check_5ef6de54a6c4_35 f :=
  opposed_iff _ _
example : probes check_5ef6de54a6c4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十七条（节选）　大、中型建设工程和技术复杂的小型建设工程项目的初步设计文件编制完成后，建设单位应当按照项目隶属关系向住房城乡建设行政主管部门或者有关主管部门申请初步设计审查。
阶段义务
-/
def check_15849bb47fa9_27 : Clause := .duty "大、中型建设工程和技术复杂的小型建设工程项目的初步设计文件编制完成后" "建设单位" "按照项目隶属关系向住房城乡建设行政主管部门或者有关主管部门申请初步设计审查"
theorem rule_15849bb47fa9_27 (f : Key → Fact) :
    evaluate check_15849bb47fa9_27 f = .opposed ↔ Opposed check_15849bb47fa9_27 f :=
  opposed_iff _ _
example : probes check_15849bb47fa9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十二条（节选）　项目审批部门审查项目立项、可行性研究、初步设计时，应当就抗震设防要求征求地震工作主管部门的意见。
阶段义务
-/
def check_6f45621a6835_12 : Clause := .duty "项目审批部门审查项目立项、可行性研究、初步设计时" "" "就抗震设防要求征求地震工作主管部门的意见"
theorem rule_6f45621a6835_12 (f : Key → Fact) :
    evaluate check_6f45621a6835_12 f = .opposed ↔ Opposed check_6f45621a6835_12 f :=
  opposed_iff _ _
example : probes check_6f45621a6835_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第四十一条（节选）　在监督检查或者抽查中发现建设工程未依法进行抗震设防时，应当责令其改正。
阶段义务
-/
def check_6f45621a6835_41 : Clause := .duty "在监督检查或者抽查中发现建设工程未依法进行抗震设防时" "" "责令其改正"
theorem rule_6f45621a6835_41 (f : Key → Fact) :
    evaluate check_6f45621a6835_41 f = .opposed ↔ Opposed check_6f45621a6835_41 f :=
  opposed_iff _ _
example : probes check_6f45621a6835_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十一条（节选）　未经设计单位同意和原审批部门批准，任何单位和个人不得擅自修改设计文件。
批准或同意等前提
-/
def check_4b13c7f8c6f2_21 : Clause := .ban "未经设计单位同意和原审批部门批准" "任何单位和个人" "擅自修改设计文件"
theorem rule_4b13c7f8c6f2_21 (f : Key → Fact) :
    evaluate check_4b13c7f8c6f2_21 f = .opposed ↔ Opposed check_4b13c7f8c6f2_21 f :=
  opposed_iff _ _
example : probes check_4b13c7f8c6f2_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十八条（节选）　建设工程发生质量事故时，施工单位应当按规定上报有关部门。
阶段义务
-/
def check_4b13c7f8c6f2_28 : Clause := .duty "建设工程发生质量事故时" "施工单位" "按规定上报有关部门"
theorem rule_4b13c7f8c6f2_28 (f : Key → Fact) :
    evaluate check_4b13c7f8c6f2_28 f = .opposed ↔ Opposed check_4b13c7f8c6f2_28 f :=
  opposed_iff _ _
example : probes check_4b13c7f8c6f2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十九条（节选）　施工单位在建设工程完工后，应当提供完整的建设工程质量档案和有关经济技术资料。
阶段义务
-/
def check_4b13c7f8c6f2_29 : Clause := .duty "施工单位在建设工程完工后" "" "提供完整的建设工程质量档案和有关经济技术资料"
theorem rule_4b13c7f8c6f2_29 (f : Key → Fact) :
    evaluate check_4b13c7f8c6f2_29 f = .opposed ↔ Opposed check_4b13c7f8c6f2_29 f :=
  opposed_iff _ _
example : probes check_4b13c7f8c6f2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十九条（节选）　技术贸易收入中包含非技术性贸易收入时，应当分项计算。
阶段义务
-/
def check_082ac1a05497_19 : Clause := .duty "技术贸易收入中包含非技术性贸易收入时" "" "分项计算"
theorem rule_082ac1a05497_19 (f : Key → Fact) :
    evaluate check_082ac1a05497_19 f = .opposed ↔ Opposed check_082ac1a05497_19 f :=
  opposed_iff _ _
example : probes check_082ac1a05497_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十三条（节选）　评标委员会完成评标后，应当提出书面评标报告。
阶段义务
-/
def check_9f542fa7761f_33 : Clause := .duty "评标委员会完成评标后" "" "提出书面评标报告"
theorem rule_9f542fa7761f_33 (f : Key → Fact) :
    evaluate check_9f542fa7761f_33 f = .opposed ↔ Opposed check_9f542fa7761f_33 f :=
  opposed_iff _ _
example : probes check_9f542fa7761f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第四十八条（节选）　有关行政主管部门在查阅、复制核实相关文件和调查、核实相关情况时，应当为被监督人保守商业秘密。
阶段义务
-/
def check_9f542fa7761f_48 : Clause := .duty "有关行政主管部门在查阅、复制核实相关文件和调查、核实相关情况时" "" "为被监督人保守商业秘密"
theorem rule_9f542fa7761f_48 (f : Key → Fact) :
    evaluate check_9f542fa7761f_48 f = .opposed ↔ Opposed check_9f542fa7761f_48 f :=
  opposed_iff _ _
example : probes check_9f542fa7761f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十三条（节选）　研制、生产和维修无线电发射设备时，应当采取有效措施抑制电波辐射。
阶段义务
-/
def check_7de1530649c5_23 : Clause := .duty "研制、生产和维修无线电发射设备时" "" "采取有效措施抑制电波辐射"
theorem rule_7de1530649c5_23 (f : Key → Fact) :
    evaluate check_7de1530649c5_23 f = .opposed ↔ Opposed check_7de1530649c5_23 f :=
  opposed_iff _ _
example : probes check_7de1530649c5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十九条（节选）　未经无线电管理机构批准，任何单位或者个人不得从事无线电监测工作。
批准或同意等前提
-/
def check_aeea00442006_29 : Clause := .ban "未经无线电管理机构批准" "任何单位或者个人" "从事无线电监测工作"
theorem rule_aeea00442006_29 (f : Key → Fact) :
    evaluate check_aeea00442006_29 f = .opposed ↔ Opposed check_aeea00442006_29 f :=
  opposed_iff _ _
example : probes check_aeea00442006_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第七条（节选）　县级以上人民政府在编制、修改、批准和公布城市规划时，应当按照法定权限、程序和技术规范、标准进行。
阶段义务
-/
def check_1b5e79f708cb_7 : Clause := .duty "县级以上人民政府在编制、修改、批准和公布城市规划时" "" "按照法定权限、程序和技术规范、标准进行"
theorem rule_1b5e79f708cb_7 (f : Key → Fact) :
    evaluate check_1b5e79f708cb_7 f = .opposed ↔ Opposed check_1b5e79f708cb_7 f :=
  opposed_iff _ _
example : probes check_1b5e79f708cb_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第五十条（节选）　在实施重大专项行动或者行政强制、行政处罚时，有关部门应当予以配合。
阶段义务
-/
def check_1b5e79f708cb_50 : Clause := .duty "在实施重大专项行动或者行政强制、行政处罚时" "有关部门" "予以配合"
theorem rule_1b5e79f708cb_50 (f : Key → Fact) :
    evaluate check_1b5e79f708cb_50 f = .opposed ↔ Opposed check_1b5e79f708cb_50 f :=
  opposed_iff _ _
example : probes check_1b5e79f708cb_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第七条（节选）　省机构编制管理机关在确定民族自治地方的机构编制时，应当考虑实行民族区域自治的实际需要。
阶段义务
-/
def check_9e3bf129cc3b_7 : Clause := .duty "省机构编制管理机关在确定民族自治地方的机构编制时" "" "考虑实行民族区域自治的实际需要"
theorem rule_9e3bf129cc3b_7 (f : Key → Fact) :
    evaluate check_9e3bf129cc3b_7 f = .opposed ↔ Opposed check_9e3bf129cc3b_7 f :=
  opposed_iff _ _
example : probes check_9e3bf129cc3b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三条（节选）　村民委员会5年任期届满后，应当在3个月内进行换届选举。
阶段义务
-/
def check_b17795a7fa49_3 : Clause := .duty "村民委员会5年任期届满后" "" "在3个月内进行换届选举"
theorem rule_b17795a7fa49_3 (f : Key → Fact) :
    evaluate check_b17795a7fa49_3 f = .opposed ↔ Opposed check_b17795a7fa49_3 f :=
  opposed_iff _ _
example : probes check_b17795a7fa49_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十四条（节选）　因工作需要外借时，应当按照规定进行审批。
阶段义务
-/
def check_771023c484ae_34 : Clause := .duty "因工作需要外借时" "" "按照规定进行审批"
theorem rule_771023c484ae_34 (f : Key → Fact) :
    evaluate check_771023c484ae_34 f = .opposed ↔ Opposed check_771023c484ae_34 f :=
  opposed_iff _ _
example : probes check_771023c484ae_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十四条（节选）　护林员在执行森林防火任务时，应当佩戴森林防火标志。
阶段义务
-/
def check_329dec0875f5_24 : Clause := .duty "护林员在执行森林防火任务时" "" "佩戴森林防火标志"
theorem rule_329dec0875f5_24 (f : Key → Fact) :
    evaluate check_329dec0875f5_24 f = .opposed ↔ Opposed check_329dec0875f5_24 f :=
  opposed_iff _ _
example : probes check_329dec0875f5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第八条（节选）　医疗保健机构及其工作人员在开展婚前医学检查时，不得擅自增加或减少检查项目。
阶段禁止
-/
def check_edad8907ec2f_8 : Clause := .ban "医疗保健机构及其工作人员在开展婚前医学检查时" "" "擅自增加或减少检查项目"
theorem rule_edad8907ec2f_8 (f : Key → Fact) :
    evaluate check_edad8907ec2f_8 f = .opposed ↔ Opposed check_edad8907ec2f_8 f :=
  opposed_iff _ _
example : probes check_edad8907ec2f_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十九条（节选）　公安机关在办理出生婴儿户口登记时，应当查验医疗保健机构出具的《出生医学证明》。
阶段义务
-/
def check_edad8907ec2f_29 : Clause := .duty "公安机关在办理出生婴儿户口登记时" "" "查验医疗保健机构出具的《出生医学证明》"
theorem rule_edad8907ec2f_29 (f : Key → Fact) :
    evaluate check_edad8907ec2f_29 f = .opposed ↔ Opposed check_edad8907ec2f_29 f :=
  opposed_iff _ _
example : probes check_edad8907ec2f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十六条（节选）　民办学校存续期间，不得变更教育用地性质。
阶段禁止
-/
def check_3235798723b2_16 : Clause := .ban "民办学校存续期间" "" "变更教育用地性质"
theorem rule_3235798723b2_16 (f : Key → Fact) :
    evaluate check_3235798723b2_16 f = .opposed ↔ Opposed check_3235798723b2_16 f :=
  opposed_iff _ _
example : probes check_3235798723b2_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十三条（节选）　国家机关、企业事业单位在招聘工作人员时，应当将民办学校毕业生和公办学校毕业生同等对待。
阶段义务
-/
def check_3235798723b2_23 : Clause := .duty "国家机关、企业事业单位在招聘工作人员时" "" "将民办学校毕业生和公办学校毕业生同等对待"
theorem rule_3235798723b2_23 (f : Key → Fact) :
    evaluate check_3235798723b2_23 f = .opposed ↔ Opposed check_3235798723b2_23 f :=
  opposed_iff _ _
example : probes check_3235798723b2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十五条（节选）　民办学校存续期间，任何组织和个人不得截留、挪用或者侵占民办学校的合法财产。
阶段禁止
-/
def check_3235798723b2_25 : Clause := .ban "民办学校存续期间" "任何组织和个人" "截留、挪用或者侵占民办学校的合法财产"
theorem rule_3235798723b2_25 (f : Key → Fact) :
    evaluate check_3235798723b2_25 f = .opposed ↔ Opposed check_3235798723b2_25 f :=
  opposed_iff _ _
example : probes check_3235798723b2_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二十四条（节选）　县人民政府在安排教育事业费、基础设施建设费、专项民族教育补助费和师资培训费时，应当对民族乡给予照顾。
阶段义务
-/
def check_31b103bfedbe_24 : Clause := .duty "县人民政府在安排教育事业费、基础设施建设费、专项民族教育补助费和师资培训费时" "" "对民族乡给予照顾"
theorem rule_31b103bfedbe_24 (f : Key → Fact) :
    evaluate check_31b103bfedbe_24 f = .opposed ↔ Opposed check_31b103bfedbe_24 f :=
  opposed_iff _ _
example : probes check_31b103bfedbe_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二十六条（节选）　省级有关部门在安排职业技术教育专项资金时，应当对民族乡给予照顾。
阶段义务
-/
def check_31b103bfedbe_26 : Clause := .duty "省级有关部门在安排职业技术教育专项资金时" "" "对民族乡给予照顾"
theorem rule_31b103bfedbe_26 (f : Key → Fact) :
    evaluate check_31b103bfedbe_26 f = .opposed ↔ Opposed check_31b103bfedbe_26 f :=
  opposed_iff _ _
example : probes check_31b103bfedbe_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十三条（节选）　建设规划行政主管部门审批该区域内的建设项目时，应当书面征求机场管理机构、民航云南空管机构、民航云南安全监管机构的意见。
阶段义务
-/
def check_bbc689f75d0d_13 : Clause := .duty "建设规划行政主管部门审批该区域内的建设项目时" "" "书面征求机场管理机构、民航云南空管机构、民航云南安全监管机构的意见"
theorem rule_bbc689f75d0d_13 (f : Key → Fact) :
    evaluate check_bbc689f75d0d_13 f = .opposed ↔ Opposed check_bbc689f75d0d_13 f :=
  opposed_iff _ _
example : probes check_bbc689f75d0d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十条（节选）　重要设施设备遭到破坏、损毁时，应当及时修复并报告当地公安机关。
阶段义务
-/
def check_bbc689f75d0d_30 : Clause := .duty "重要设施设备遭到破坏、损毁时" "" "及时修复并报告当地公安机关"
theorem rule_bbc689f75d0d_30 (f : Key → Fact) :
    evaluate check_bbc689f75d0d_30 f = .opposed ↔ Opposed check_bbc689f75d0d_30 f :=
  opposed_iff _ _
example : probes check_bbc689f75d0d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十三条（节选）　建设规划主管部门在审批航油油库安全距离和航油管道保护区域内的建设项目时，应当书面征求航油设施管理者的意见。
阶段义务
-/
def check_bbc689f75d0d_33 : Clause := .duty "建设规划主管部门在审批航油油库安全距离和航油管道保护区域内的建设项目时" "" "书面征求航油设施管理者的意见"
theorem rule_bbc689f75d0d_33 (f : Key → Fact) :
    evaluate check_bbc689f75d0d_33 f = .opposed ↔ Opposed check_bbc689f75d0d_33 f :=
  opposed_iff _ _
example : probes check_bbc689f75d0d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第二十一条（节选）　目录中的规划和建设项目在立项审查时，应当有气候可行性论证报告。
阶段义务
-/
def check_4ee527aa9bcb_21 : Clause := .duty "目录中的规划和建设项目在立项审查时" "" "有气候可行性论证报告"
theorem rule_4ee527aa9bcb_21 (f : Key → Fact) :
    evaluate check_4ee527aa9bcb_21 f = .opposed ↔ Opposed check_4ee527aa9bcb_21 f :=
  opposed_iff _ _
example : probes check_4ee527aa9bcb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十四条（节选）　具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
阶段义务
-/
def check_c062fce615cc_24 : Clause := .duty "具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时" "" "使用符合国家气象技术标准的气象资料"
theorem rule_c062fce615cc_24 (f : Key → Fact) :
    evaluate check_c062fce615cc_24 f = .opposed ↔ Opposed check_c062fce615cc_24 f :=
  opposed_iff _ _
example : probes check_c062fce615cc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十条（节选）　遇到重大险情征兆时，水行政主管部门应当及时向本级人民政府报告。
阶段义务
-/
def check_9b95c1a0a03f_20 : Clause := .duty "遇到重大险情征兆时" "水行政主管部门" "及时向本级人民政府报告"
theorem rule_9b95c1a0a03f_20 (f : Key → Fact) :
    evaluate check_9b95c1a0a03f_20 f = .opposed ↔ Opposed check_9b95c1a0a03f_20 f :=
  opposed_iff _ _
example : probes check_9b95c1a0a03f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十六条（节选）　划定水利工程管理范围时，应当与各类保护区、保护地相衔接。
阶段义务
-/
def check_9b95c1a0a03f_26 : Clause := .duty "划定水利工程管理范围时" "" "与各类保护区、保护地相衔接"
theorem rule_9b95c1a0a03f_26 (f : Key → Fact) :
    evaluate check_9b95c1a0a03f_26 f = .opposed ↔ Opposed check_9b95c1a0a03f_26 f :=
  opposed_iff _ _
example : probes check_9b95c1a0a03f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十八条（节选）　测绘人员从事测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_b472300564e1_18 : Clause := .duty "测绘人员从事测绘活动时" "" "持有测绘作业证件"
theorem rule_b472300564e1_18 (f : Key → Fact) :
    evaluate check_b472300564e1_18 f = .opposed ↔ Opposed check_b472300564e1_18 f :=
  opposed_iff _ _
example : probes check_b472300564e1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十一条（节选）　未经患者或者家属同意，医疗机构不得向社会公开患者病情。
批准或同意等前提
-/
def check_213c6e873c81_21 : Clause := .ban "未经患者或者家属同意" "医疗机构" "向社会公开患者病情"
theorem rule_213c6e873c81_21 (f : Key → Fact) :
    evaluate check_213c6e873c81_21 f = .opposed ↔ Opposed check_213c6e873c81_21 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十六条（节选）　经营者提供商品或者服务时，不得要求消费者提供与消费无关的个人信息。
阶段禁止
-/
def check_213c6e873c81_36 : Clause := .ban "经营者提供商品或者服务时" "" "要求消费者提供与消费无关的个人信息"
theorem rule_213c6e873c81_36 (f : Key → Fact) :
    evaluate check_213c6e873c81_36 f = .opposed ↔ Opposed check_213c6e873c81_36 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十九条（节选）　有关行政部门在查处损害消费者权益案件时，应当实行先赔偿后处罚的原则。
阶段义务
-/
def check_213c6e873c81_39 : Clause := .duty "有关行政部门在查处损害消费者权益案件时" "" "实行先赔偿后处罚的原则"
theorem rule_213c6e873c81_39 (f : Key → Fact) :
    evaluate check_213c6e873c81_39 f = .opposed ↔ Opposed check_213c6e873c81_39 f :=
  opposed_iff _ _
example : probes check_213c6e873c81_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第三十条（节选）　托儿所、幼儿园、学校、养老院、福利院、医院等单位应急疏散时，应当对婴幼儿、学生、老人、残疾人和病人等采取优先保护措施。
阶段义务
-/
def check_0495550ab552_30 : Clause := .duty "托儿所、幼儿园、学校、养老院、福利院、医院等单位应急疏散时" "" "对婴幼儿、学生、老人、残疾人和病人等采取优先保护措施"
theorem rule_0495550ab552_30 (f : Key → Fact) :
    evaluate check_0495550ab552_30 f = .opposed ↔ Opposed check_0495550ab552_30 f :=
  opposed_iff _ _
example : probes check_0495550ab552_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十四条（节选）　省人民政府林业草原主管部门在批准修复方案前，应当征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见。
阶段义务
-/
def check_bef07a7c59a9_34 : Clause := .duty "省人民政府林业草原主管部门在批准修复方案前" "" "征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见"
theorem rule_bef07a7c59a9_34 (f : Key → Fact) :
    evaluate check_bef07a7c59a9_34 f = .opposed ↔ Opposed check_bef07a7c59a9_34 f :=
  opposed_iff _ _
example : probes check_bef07a7c59a9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第三十条（节选）　排污单位在向污水集中处理设施排放污水时，应当符合相应的水污染物排放标准和重点水污染物排放总量控制指标。
阶段义务
-/
def check_2acda9c27ecf_30 : Clause := .duty "排污单位在向污水集中处理设施排放污水时" "" "符合相应的水污染物排放标准和重点水污染物排放总量控制指标"
theorem rule_2acda9c27ecf_30 (f : Key → Fact) :
    evaluate check_2acda9c27ecf_30 f = .opposed ↔ Opposed check_2acda9c27ecf_30 f :=
  opposed_iff _ _
example : probes check_2acda9c27ecf_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第八条（节选）　编制专项规划时，应当征求城乡规划及相关行政主管部门的意见。
阶段义务
-/
def check_b9e686adc1df_8 : Clause := .duty "编制专项规划时" "" "征求城乡规划及相关行政主管部门的意见"
theorem rule_b9e686adc1df_8 (f : Key → Fact) :
    evaluate check_b9e686adc1df_8 f = .opposed ↔ Opposed check_b9e686adc1df_8 f :=
  opposed_iff _ _
example : probes check_b9e686adc1df_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十四条（节选）　相应的地方标准发布后，省人民政府或者其委托的生态环境主管部门应当依法报国务院生态环境主管部门备案。
阶段义务
-/
def check_7c44ac69deaa_14 : Clause := .duty "相应的地方标准发布后" "省人民政府或者其委托的生态环境主管部门" "依法报国务院生态环境主管部门备案"
theorem rule_7c44ac69deaa_14 (f : Key → Fact) :
    evaluate check_7c44ac69deaa_14 f = .opposed ↔ Opposed check_7c44ac69deaa_14 f :=
  opposed_iff _ _
example : probes check_7c44ac69deaa_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第二十条（节选）　公安机关和检察机关办理污染环境案件时，生态环境主管部门应当支持和配合。
阶段义务
-/
def check_7c44ac69deaa_20 : Clause := .duty "公安机关和检察机关办理污染环境案件时" "生态环境主管部门" "支持和配合"
theorem rule_7c44ac69deaa_20 (f : Key → Fact) :
    evaluate check_7c44ac69deaa_20 f = .opposed ↔ Opposed check_7c44ac69deaa_20 f :=
  opposed_iff _ _
example : probes check_7c44ac69deaa_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十三条（节选）　架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行建设时，应当符合国家规定的间隔距离。
阶段义务
-/
def check_8c89f888c171_23 : Clause := .duty "架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行建设时" "" "符合国家规定的间隔距离"
theorem rule_8c89f888c171_23 (f : Key → Fact) :
    evaluate check_8c89f888c171_23 f = .opposed ↔ Opposed check_8c89f888c171_23 f :=
  opposed_iff _ _
example : probes check_8c89f888c171_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第九条（节选）　县级以上自然资源主管部门在编制国土空间规划时，应当听取电力行政主管部门的意见。
阶段义务
-/
def check_b5cedd6ce132_9 : Clause := .duty "县级以上自然资源主管部门在编制国土空间规划时" "" "听取电力行政主管部门的意见"
theorem rule_b5cedd6ce132_9 (f : Key → Fact) :
    evaluate check_b5cedd6ce132_9 f = .opposed ↔ Opposed check_b5cedd6ce132_9 f :=
  opposed_iff _ _
example : probes check_b5cedd6ce132_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十七条（节选）　矛盾纠纷化解主体在受理矛盾纠纷时，应当依法向当事人告知矛盾纠纷化解方式、途径、成本和风险。
阶段义务
-/
def check_107e7062defb_27 : Clause := .duty "矛盾纠纷化解主体在受理矛盾纠纷时" "" "依法向当事人告知矛盾纠纷化解方式、途径、成本和风险"
theorem rule_107e7062defb_27 (f : Key → Fact) :
    evaluate check_107e7062defb_27 f = .opposed ↔ Opposed check_107e7062defb_27 f :=
  opposed_iff _ _
example : probes check_107e7062defb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第八条（节选）　探矿权申请人申请办理勘查登记时，应当按国家有关规定向勘查登记管理机关提出申请。
阶段义务
-/
def check_6f9021159113_8 : Clause := .duty "探矿权申请人申请办理勘查登记时" "" "按国家有关规定向勘查登记管理机关提出申请"
theorem rule_6f9021159113_8 (f : Key → Fact) :
    evaluate check_6f9021159113_8 f = .opposed ↔ Opposed check_6f9021159113_8 f :=
  opposed_iff _ _
example : probes check_6f9021159113_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第二十六条（节选）　审批机关批准探矿权、采矿权转让申请之后，应当及时通知原发证机关办理勘查许可证、采矿许可证变更登记。
阶段义务
-/
def check_6f9021159113_26 : Clause := .duty "审批机关批准探矿权、采矿权转让申请之后" "" "及时通知原发证机关办理勘查许可证、采矿许可证变更登记"
theorem rule_6f9021159113_26 (f : Key → Fact) :
    evaluate check_6f9021159113_26 f = .opposed ↔ Opposed check_6f9021159113_26 f :=
  opposed_iff _ _
example : probes check_6f9021159113_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十三条（节选）　地质矿产行政主管部门的执法人员在执行公务时，应当出示省人民政府统一制发的行政执法证件。
阶段义务
-/
def check_6f9021159113_43 : Clause := .duty "地质矿产行政主管部门的执法人员在执行公务时" "" "出示省人民政府统一制发的行政执法证件"
theorem rule_6f9021159113_43 (f : Key → Fact) :
    evaluate check_6f9021159113_43 f = .opposed ↔ Opposed check_6f9021159113_43 f :=
  opposed_iff _ _
example : probes check_6f9021159113_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十七条（节选）　缴费单位因解散、破产、撤销等进行资产变现、土地处置和净资产分配时，应当依法清偿所欠的社会保险费。
阶段义务
-/
def check_86cf78450574_17 : Clause := .duty "缴费单位因解散、破产、撤销等进行资产变现、土地处置和净资产分配时" "" "依法清偿所欠的社会保险费"
theorem rule_86cf78450574_17 (f : Key → Fact) :
    evaluate check_86cf78450574_17 f = .opposed ↔ Opposed check_86cf78450574_17 f :=
  opposed_iff _ _
example : probes check_86cf78450574_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十一条（节选）　执行地乡镇人民政府、街道办事处将上述人员送交戒毒康复场所或者戒毒康复人员集中就业基地前，应当征求本人或者其父母、其他监护人同意并签订戒毒（康复）协议。
阶段义务
-/
def check_0b7bf317dc4a_41 : Clause := .duty "执行地乡镇人民政府、街道办事处将上述人员送交戒毒康复场所或者戒毒康复人员集中就业基地前" "" "征求本人或者其父母、其他监护人同意并签订戒毒（康复）协议"
theorem rule_0b7bf317dc4a_41 (f : Key → Fact) :
    evaluate check_0b7bf317dc4a_41 f = .opposed ↔ Opposed check_0b7bf317dc4a_41 f :=
  opposed_iff _ _
example : probes check_0b7bf317dc4a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十一条（节选）　县级以上有关部门在制定与科学技术有关的计划、政策和措施时，应当征求科学技术行政部门和有关研究机构、企业、行业协会及科技人员的意见。
阶段义务
-/
def check_44be6c3b5df0_31 : Clause := .duty "县级以上有关部门在制定与科学技术有关的计划、政策和措施时" "" "征求科学技术行政部门和有关研究机构、企业、行业协会及科技人员的意见"
theorem rule_44be6c3b5df0_31 (f : Key → Fact) :
    evaluate check_44be6c3b5df0_31 f = .opposed ↔ Opposed check_44be6c3b5df0_31 f :=
  opposed_iff _ _
example : probes check_44be6c3b5df0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十六条（节选）　突发事件发生后，发生地的县级人民政府主要负责人应当及时赶赴现场。
阶段义务
-/
def check_52075afc5d6d_26 : Clause := .duty "突发事件发生后" "发生地的县级人民政府主要负责人" "及时赶赴现场"
theorem rule_52075afc5d6d_26 (f : Key → Fact) :
    evaluate check_52075afc5d6d_26 f = .opposed ↔ Opposed check_52075afc5d6d_26 f :=
  opposed_iff _ _
example : probes check_52075afc5d6d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十二条（节选）　统计人员在进行调查活动时，应当向调查对象出示国家统计局或者省人民政府统计机构颁发的统计调查证。
阶段义务
-/
def check_db7f0d5d78cf_12 : Clause := .duty "统计人员在进行调查活动时" "" "向调查对象出示国家统计局或者省人民政府统计机构颁发的统计调查证"
theorem rule_db7f0d5d78cf_12 (f : Key → Fact) :
    evaluate check_db7f0d5d78cf_12 f = .opposed ↔ Opposed check_db7f0d5d78cf_12 f :=
  opposed_iff _ _
example : probes check_db7f0d5d78cf_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十四条（节选）　县级以上人民政府各部门、中央驻滇机构和其他单位向上级主管部门报送统计资料时，应当按照规定同时向所在地人民政府统计机构报送。
阶段义务
-/
def check_db7f0d5d78cf_14 : Clause := .duty "县级以上人民政府各部门、中央驻滇机构和其他单位向上级主管部门报送统计资料时" "" "按照规定同时向所在地人民政府统计机构报送"
theorem rule_db7f0d5d78cf_14 (f : Key → Fact) :
    evaluate check_db7f0d5d78cf_14 f = .opposed ↔ Opposed check_db7f0d5d78cf_14 f :=
  opposed_iff _ _
example : probes check_db7f0d5d78cf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十五条（节选）　老年人丧失或者部分丧失民事行为能力时，村（居）民委员会或者老年人组织应当督促监护人履行监护职责。
阶段义务
-/
def check_7f478852bd49_15 : Clause := .duty "老年人丧失或者部分丧失民事行为能力时" "村（居）民委员会或者老年人组织" "督促监护人履行监护职责"
theorem rule_7f478852bd49_15 (f : Key → Fact) :
    evaluate check_7f478852bd49_15 f = .opposed ↔ Opposed check_7f478852bd49_15 f :=
  opposed_iff _ _
example : probes check_7f478852bd49_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第九条（节选）　用人单位和职业介绍机构发布招聘职业技能人员的信息时，应当注明对应聘人员职业资格的要求。
阶段义务
-/
def check_e4a7f96d9fec_9 : Clause := .duty "用人单位和职业介绍机构发布招聘职业技能人员的信息时" "" "注明对应聘人员职业资格的要求"
theorem rule_e4a7f96d9fec_9 (f : Key → Fact) :
    evaluate check_e4a7f96d9fec_9 f = .opposed ↔ Opposed check_e4a7f96d9fec_9 f :=
  opposed_iff _ _
example : probes check_e4a7f96d9fec_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十一条（节选）　未经本人或者其监护人同意，不得告知无关人员、单位或者组织。
批准或同意等前提
-/
def check_e18947a3f914_21 : Clause := .ban "未经本人或者其监护人同意" "" "告知无关人员、单位或者组织"
theorem rule_e18947a3f914_21 (f : Key → Fact) :
    evaluate check_e18947a3f914_21 f = .opposed ↔ Opposed check_e18947a3f914_21 f :=
  opposed_iff _ _
example : probes check_e18947a3f914_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十九条（节选）　城镇进行新区建设、旧城改造和市政基础设施建设时，应当推广建设渗水地面和雨水蓄集利用工程。
阶段义务
-/
def check_61bb90e5f8bb_19 : Clause := .duty "城镇进行新区建设、旧城改造和市政基础设施建设时" "" "推广建设渗水地面和雨水蓄集利用工程"
theorem rule_61bb90e5f8bb_19 (f : Key → Fact) :
    evaluate check_61bb90e5f8bb_19 f = .opposed ↔ Opposed check_61bb90e5f8bb_19 f :=
  opposed_iff _ _
example : probes check_61bb90e5f8bb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十七条（节选）　花卉生产者和经营者获得授权或者许可使用花卉新品种时，不得侵犯品种权人、注册登记人的合法权益。
阶段禁止
-/
def check_a9c82b6ba4c4_27 : Clause := .ban "花卉生产者和经营者获得授权或者许可使用花卉新品种时" "" "侵犯品种权人、注册登记人的合法权益"
theorem rule_a9c82b6ba4c4_27 (f : Key → Fact) :
    evaluate check_a9c82b6ba4c4_27 f = .opposed ↔ Opposed check_a9c82b6ba4c4_27 f :=
  opposed_iff _ _
example : probes check_a9c82b6ba4c4_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第十一条（节选）　收费单位在实施行政事业性收费时，应当使用财政部门统一制发的收费票据。
阶段义务
-/
def check_fc47210bdaa4_11 : Clause := .duty "收费单位在实施行政事业性收费时" "" "使用财政部门统一制发的收费票据"
theorem rule_fc47210bdaa4_11 (f : Key → Fact) :
    evaluate check_fc47210bdaa4_11 f = .opposed ↔ Opposed check_fc47210bdaa4_11 f :=
  opposed_iff _ _
example : probes check_fc47210bdaa4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第六条（节选）　县级以上各级人民代表大会及其常务委员会在补选上一级人民代表大会代表时，应当依法制定选举办法。
阶段义务
-/
def check_e154f41831cd_6 : Clause := .duty "县级以上各级人民代表大会及其常务委员会在补选上一级人民代表大会代表时" "" "依法制定选举办法"
theorem rule_e154f41831cd_6 (f : Key → Fact) :
    evaluate check_e154f41831cd_6 f = .opposed ↔ Opposed check_e154f41831cd_6 f :=
  opposed_iff _ _
example : probes check_e154f41831cd_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第五十四条（节选）　省、昭通市制定涉及赤水河流域的地方性法规、政府规章时，应当加强与邻省有关方面在立项、起草、调研、论证和实施等各个环节的沟通与协作。
阶段义务
-/
def check_b8ffb56a6d1d_54 : Clause := .duty "省、昭通市制定涉及赤水河流域的地方性法规、政府规章时" "" "加强与邻省有关方面在立项、起草、调研、论证和实施等各个环节的沟通与协作"
theorem rule_b8ffb56a6d1d_54 (f : Key → Fact) :
    evaluate check_b8ffb56a6d1d_54 f = .opposed ↔ Opposed check_b8ffb56a6d1d_54 f :=
  opposed_iff _ _
example : probes check_b8ffb56a6d1d_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第九条（节选）　在国界线附近发现无主物体或者不明来源的飞行器、空飘物、漂流物等进入我国境内时，应当及时报告当地公安边防部门或者有关部门处理。
阶段义务
-/
def check_7c834a18e29e_9 : Clause := .duty "在国界线附近发现无主物体或者不明来源的飞行器、空飘物、漂流物等进入我国境内时" "" "及时报告当地公安边防部门或者有关部门处理"
theorem rule_7c834a18e29e_9 (f : Key → Fact) :
    evaluate check_7c834a18e29e_9 f = .opposed ↔ Opposed check_7c834a18e29e_9 f :=
  opposed_iff _ _
example : probes check_7c834a18e29e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十五条（节选）　公安机关交通管理部门接到事故报警后，应当及时到现场处理。
阶段义务
-/
def check_3448b42a8954_55 : Clause := .duty "公安机关交通管理部门接到事故报警后" "" "及时到现场处理"
theorem rule_3448b42a8954_55 (f : Key → Fact) :
    evaluate check_3448b42a8954_55 f = .opposed ↔ Opposed check_3448b42a8954_55 f :=
  opposed_iff _ _
example : probes check_3448b42a8954_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十七条（节选）　国际道路运输经营者办理运输车辆、人员的出境手续时，应当出具道路运输管理机构的批准文件。
阶段义务
-/
def check_6110da471c08_27 : Clause := .duty "国际道路运输经营者办理运输车辆、人员的出境手续时" "" "出具道路运输管理机构的批准文件"
theorem rule_6110da471c08_27 (f : Key → Fact) :
    evaluate check_6110da471c08_27 f = .opposed ↔ Opposed check_6110da471c08_27 f :=
  opposed_iff _ _
example : probes check_6110da471c08_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第三十七条（节选）　未经省邮政管理机构批准，邮政企业不得擅自撤销提供邮政普遍服务的邮政营业场所和邮政服务网点。
批准或同意等前提
-/
def check_5332dcce0624_37 : Clause := .ban "未经省邮政管理机构批准" "邮政企业" "擅自撤销提供邮政普遍服务的邮政营业场所和邮政服务网点"
theorem rule_5332dcce0624_37 (f : Key → Fact) :
    evaluate check_5332dcce0624_37 f = .opposed ↔ Opposed check_5332dcce0624_37 f :=
  opposed_iff _ _
example : probes check_5332dcce0624_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十条（节选）　水库、水电站和湖泊的管理机构执行汛期调度运用计划时，必须服从有管辖权的防汛指挥机构的统一调度、指挥和监督。
阶段义务
-/
def check_2ad8874db37a_20 : Clause := .duty "水库、水电站和湖泊的管理机构执行汛期调度运用计划时" "" "服从有管辖权的防汛指挥机构的统一调度、指挥和监督"
theorem rule_2ad8874db37a_20 (f : Key → Fact) :
    evaluate check_2ad8874db37a_20 f = .opposed ↔ Opposed check_2ad8874db37a_20 f :=
  opposed_iff _ _
example : probes check_2ad8874db37a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十二条（节选）　江河和湖泊的水位超过保证水位、水库水位超过设计洪水位时，县级以上人民政府防汛指挥机构必须组织有关单位和个人投入抗洪抢险。
阶段义务
-/
def check_2ad8874db37a_22 : Clause := .duty "江河和湖泊的水位超过保证水位、水库水位超过设计洪水位时" "县级以上人民政府防汛指挥机构" "组织有关单位和个人投入抗洪抢险"
theorem rule_2ad8874db37a_22 (f : Key → Fact) :
    evaluate check_2ad8874db37a_22 f = .opposed ↔ Opposed check_2ad8874db37a_22 f :=
  opposed_iff _ _
example : probes check_2ad8874db37a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十七条（节选）　地震灾害发生后，省和灾区的各级人民政府抗震救灾指挥机构和有关单位应当视震级迅速启动地震应急预案。
阶段义务
-/
def check_d4cbab675a47_37 : Clause := .duty "地震灾害发生后" "省和灾区的各级人民政府抗震救灾指挥机构和有关单位" "视震级迅速启动地震应急预案"
theorem rule_d4cbab675a47_37 (f : Key → Fact) :
    evaluate check_d4cbab675a47_37 f = .opposed ↔ Opposed check_d4cbab675a47_37 f :=
  opposed_iff _ _
example : probes check_d4cbab675a47_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十四条（节选）　调查结束后，应当向省文化行政主管部门如实提交调查报告副本和调查中取得的实物图片、资料复制件。
阶段义务
-/
def check_f5ea3bef7e3b_14 : Clause := .duty "调查结束后" "" "向省文化行政主管部门如实提交调查报告副本和调查中取得的实物图片、资料复制件"
theorem rule_f5ea3bef7e3b_14 (f : Key → Fact) :
    evaluate check_f5ea3bef7e3b_14 f = .opposed ↔ Opposed check_f5ea3bef7e3b_14 f :=
  opposed_iff _ _
example : probes check_f5ea3bef7e3b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十五条（节选）　修正案通过后，本级人民政府应当按照决议修改预算。
阶段义务
-/
def check_e7cdf2e70fbc_25 : Clause := .duty "修正案通过后" "本级人民政府" "按照决议修改预算"
theorem rule_e7cdf2e70fbc_25 (f : Key → Fact) :
    evaluate check_e7cdf2e70fbc_25 f = .opposed ↔ Opposed check_e7cdf2e70fbc_25 f :=
  opposed_iff _ _
example : probes check_e7cdf2e70fbc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十一条（节选）　审计部门在编制年度预算执行审计项目计划时，应当听取本级人大财经委、人大常委会预算工委的意见。
阶段义务
-/
def check_e7cdf2e70fbc_31 : Clause := .duty "审计部门在编制年度预算执行审计项目计划时" "" "听取本级人大财经委、人大常委会预算工委的意见"
theorem rule_e7cdf2e70fbc_31 (f : Key → Fact) :
    evaluate check_e7cdf2e70fbc_31 f = .opposed ↔ Opposed check_e7cdf2e70fbc_31 f :=
  opposed_iff _ _
example : probes check_e7cdf2e70fbc_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
