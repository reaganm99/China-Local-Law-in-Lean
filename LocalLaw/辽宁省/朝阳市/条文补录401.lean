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

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六条（节选）　规章实施满两年需要继续实施规章规定的行政措施的，市人民政府应当提请人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_a4c7a87c16d3_6 : Clause := .duty "规章实施满两年需要继续实施规章规定的行政措施的" "市人民政府" "提请人民代表大会或者常务委员会制定地方性法规"
theorem rule_a4c7a87c16d3_6 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_6 f = .opposed ↔ Opposed check_a4c7a87c16d3_6 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_a4c7a87c16d3_7 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_a4c7a87c16d3_7 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_7 f = .opposed ↔ Opposed check_a4c7a87c16d3_7 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a4c7a87c16d3_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a4c7a87c16d3_33 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_33 f = .opposed ↔ Opposed check_a4c7a87c16d3_33 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十二条（节选）　对有关专门委员会的主要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_a4c7a87c16d3_42 : Clause := .duty "对有关专门委员会的主要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_a4c7a87c16d3_42 (f : Key → Fact) :
    evaluate check_a4c7a87c16d3_42 f = .opposed ↔ Opposed check_a4c7a87c16d3_42 f :=
  opposed_iff _ _
example : probes check_a4c7a87c16d3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十六条（节选）　市、县（市）区人民政府应当制定历史建筑年度修缮计划，并向社会公布。
并列义务
-/
def check_5a7a2972cd09_26 : Clause := .both "市、县（市）区人民政府" "制定历史建筑年度修缮计划" "向社会公布"
theorem rule_5a7a2972cd09_26 (f : Key → Fact) :
    evaluate check_5a7a2972cd09_26 f = .opposed ↔ Opposed check_5a7a2972cd09_26 f :=
  opposed_iff _ _
example : probes check_5a7a2972cd09_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第九条（节选）　需要敷设供热管网的，供热主管部门应当根据供热专项规划组织供热单位同步敷设。
条件义务
-/
def check_61d3247671f5_9 : Clause := .duty "需要敷设供热管网的" "供热主管部门" "根据供热专项规划组织供热单位同步敷设"
theorem rule_61d3247671f5_9 (f : Key → Fact) :
    evaluate check_61d3247671f5_9 f = .opposed ↔ Opposed check_61d3247671f5_9 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十一条（节选）　新建、改建、扩建建筑增加供热面积的，建设单位应当按照国家有关规定缴纳城市基础设施配套费。
条件义务
-/
def check_61d3247671f5_11 : Clause := .duty "新建、改建、扩建建筑增加供热面积的" "建设单位" "按照国家有关规定缴纳城市基础设施配套费"
theorem rule_61d3247671f5_11 (f : Key → Fact) :
    evaluate check_61d3247671f5_11 f = .opposed ↔ Opposed check_61d3247671f5_11 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十六条（节选）　热用户发生变更的，应当与供热单位办理合同变更手续。
条件义务
-/
def check_61d3247671f5_16 : Clause := .duty "热用户发生变更的" "" "与供热单位办理合同变更手续"
theorem rule_61d3247671f5_16 (f : Key → Fact) :
    evaluate check_61d3247671f5_16 f = .opposed ↔ Opposed check_61d3247671f5_16 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十一条（节选）　已办理暂停供热的热用户需要恢复供热的，应当在供热期开始前或者按照供用热合同的约定及时交纳热费。
条件义务
-/
def check_61d3247671f5_21 : Clause := .duty "已办理暂停供热的热用户需要恢复供热的" "" "在供热期开始前或者按照供用热合同的约定及时交纳热费"
theorem rule_61d3247671f5_21 (f : Key → Fact) :
    evaluate check_61d3247671f5_21 f = .opposed ↔ Opposed check_61d3247671f5_21 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十二条（节选）　任何单位和个人发现供热安全事故、安全隐患或者造成供热设施损坏的，应当立即向供热单位报告。
条件义务
-/
def check_61d3247671f5_32 : Clause := .duty "任何单位和个人发现供热安全事故、安全隐患或者造成供热设施损坏的" "" "立即向供热单位报告"
theorem rule_61d3247671f5_32 (f : Key → Fact) :
    evaluate check_61d3247671f5_32 f = .opposed ↔ Opposed check_61d3247671f5_32 f :=
  opposed_iff _ _
example : probes check_61d3247671f5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第八条（节选）　变更内容不符合控制性详细规划的，行政审批部门不得批准。
条件禁止
-/
def check_40da93d32d88_8 : Clause := .ban "变更内容不符合控制性详细规划的" "行政审批部门" "批准"
theorem rule_40da93d32d88_8 (f : Key → Fact) :
    evaluate check_40da93d32d88_8 f = .opposed ↔ Opposed check_40da93d32d88_8 f :=
  opposed_iff _ _
example : probes check_40da93d32d88_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十二条（节选）　建设工程未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_40da93d32d88_12 : Clause := .ban "建设工程未经验收或者验收不合格的" "" "交付使用"
theorem rule_40da93d32d88_12 (f : Key → Fact) :
    evaluate check_40da93d32d88_12 f = .opposed ↔ Opposed check_40da93d32d88_12 f :=
  opposed_iff _ _
example : probes check_40da93d32d88_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第二十九条（节选）　政府投资建设的公共停车场用于经营的，应当依法采取公开招标、拍卖等方式确定经营者。
条件义务
-/
def check_5464e99e9e12_29 : Clause := .duty "政府投资建设的公共停车场用于经营的" "" "依法采取公开招标、拍卖等方式确定经营者"
theorem rule_5464e99e9e12_29 (f : Key → Fact) :
    evaluate check_5464e99e9e12_29 f = .opposed ↔ Opposed check_5464e99e9e12_29 f :=
  opposed_iff _ _
example : probes check_5464e99e9e12_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第三十五条（节选）　因采取不正确的方法拖车造成机动车损坏的，应当依法承担补偿责任。
条件义务
-/
def check_5464e99e9e12_35 : Clause := .duty "因采取不正确的方法拖车造成机动车损坏的" "" "依法承担补偿责任"
theorem rule_5464e99e9e12_35 (f : Key → Fact) :
    evaluate check_5464e99e9e12_35 f = .opposed ↔ Opposed check_5464e99e9e12_35 f :=
  opposed_iff _ _
example : probes check_5464e99e9e12_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第四条（节选）　市、县人民政府应当组织城市规划行政主管部门和城市绿化行政主管部门等共同编制城市绿地系统规划，并纳入城市总体规划。
并列义务
-/
def check_b64c880e607e_4 : Clause := .both "市、县人民政府" "组织城市规划行政主管部门和城市绿化行政主管部门等共同编制城市绿地系统规划" "纳入城市总体规划"
theorem rule_b64c880e607e_4 (f : Key → Fact) :
    evaluate check_b64c880e607e_4 f = .opposed ↔ Opposed check_b64c880e607e_4 f :=
  opposed_iff _ _
example : probes check_b64c880e607e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第十四条（节选）　利用交通工具车身设置户外广告的，应当符合法律、法规、规章以及国家设置技术规范的有关规定。
条件义务
-/
def check_7f7d1a29a307_14 : Clause := .duty "利用交通工具车身设置户外广告的" "" "符合法律、法规、规章以及国家设置技术规范的有关规定"
theorem rule_7f7d1a29a307_14 (f : Key → Fact) :
    evaluate check_7f7d1a29a307_14 f = .opposed ↔ Opposed check_7f7d1a29a307_14 f :=
  opposed_iff _ _
example : probes check_7f7d1a29a307_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十九条（节选）　市、县（市）区气象主管机构应当加强对雷电灾害防御工作的组织管理，并会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电灾害防护装置的检测工作。
并列义务
-/
def check_5f9258328499_19 : Clause := .both "市、县（市）区气象主管机构" "加强对雷电灾害防御工作的组织管理" "会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施安装的雷电灾害防护装置的检测工作"
theorem rule_5f9258328499_19 (f : Key → Fact) :
    evaluate check_5f9258328499_19 f = .opposed ↔ Opposed check_5f9258328499_19 f :=
  opposed_iff _ _
example : probes check_5f9258328499_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十七条（节选）　市、县（市）区人民政府应当建立以气象灾害预警为先导的部门应急联动机制和社会响应机制，并将气象灾害应对处置纳入本级突发事件应急指挥体系。
并列义务
-/
def check_5f9258328499_27 : Clause := .both "市、县（市）区人民政府" "建立以气象灾害预警为先导的部门应急联动机制和社会响应机制" "将气象灾害应对处置纳入本级突发事件应急指挥体系"
theorem rule_5f9258328499_27 (f : Key → Fact) :
    evaluate check_5f9258328499_27 f = .opposed ↔ Opposed check_5f9258328499_27 f :=
  opposed_iff _ _
example : probes check_5f9258328499_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十一条（节选）　市、县（市）区环境卫生主管部门应当根据生活垃圾分类专项规划制定生活垃圾分类设施、场所的年度建设计划，并组织实施。
并列义务
-/
def check_56f412c2b1ac_11 : Clause := .both "市、县（市）区环境卫生主管部门" "根据生活垃圾分类专项规划制定生活垃圾分类设施、场所的年度建设计划" "组织实施"
theorem rule_56f412c2b1ac_11 (f : Key → Fact) :
    evaluate check_56f412c2b1ac_11 f = .opposed ↔ Opposed check_56f412c2b1ac_11 f :=
  opposed_iff _ _
example : probes check_56f412c2b1ac_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十二条（节选）　已有的生活垃圾收集设施、场所不符合生活垃圾分类标准的，应当予以改造和升级。
条件义务
-/
def check_56f412c2b1ac_12 : Clause := .duty "已有的生活垃圾收集设施、场所不符合生活垃圾分类标准的" "" "予以改造和升级"
theorem rule_56f412c2b1ac_12 (f : Key → Fact) :
    evaluate check_56f412c2b1ac_12 f = .opposed ↔ Opposed check_56f412c2b1ac_12 f :=
  opposed_iff _ _
example : probes check_56f412c2b1ac_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十五条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，并承担生活垃圾产生者的责任。
并列义务
-/
def check_56f412c2b1ac_15 : Clause := .both "产生生活垃圾的单位、家庭和个人" "依法履行生活垃圾源头减量和分类投放义务" "承担生活垃圾产生者的责任"
theorem rule_56f412c2b1ac_15 (f : Key → Fact) :
    evaluate check_56f412c2b1ac_15 f = .opposed ↔ Opposed check_56f412c2b1ac_15 f :=
  opposed_iff _ _
example : probes check_56f412c2b1ac_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第二十九条（节选）　市、县（市）区人民政府应当建立生活垃圾分类管理监督评价制度，并将监督检查情况和查处结果向社会公开。
并列义务
-/
def check_56f412c2b1ac_29 : Clause := .both "市、县（市）区人民政府" "建立生活垃圾分类管理监督评价制度" "将监督检查情况和查处结果向社会公开"
theorem rule_56f412c2b1ac_29 (f : Key → Fact) :
    evaluate check_56f412c2b1ac_29 f = .opposed ↔ Opposed check_56f412c2b1ac_29 f :=
  opposed_iff _ _
example : probes check_56f412c2b1ac_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第十条（节选）　市、县人民政府自然资源主管部门应当会同有关部门定期开展矿山生态环境破坏情况调查，并将调查结果作为编制矿山生态修复专项规划的重要依据。
并列义务
-/
def check_727bdd820ceb_10 : Clause := .both "市、县人民政府自然资源主管部门" "会同有关部门定期开展矿山生态环境破坏情况调查" "将调查结果作为编制矿山生态修复专项规划的重要依据"
theorem rule_727bdd820ceb_10 (f : Key → Fact) :
    evaluate check_727bdd820ceb_10 f = .opposed ↔ Opposed check_727bdd820ceb_10 f :=
  opposed_iff _ _
example : probes check_727bdd820ceb_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十六条（节选）　市、县人民政府自然资源主管部门应当向社会公开投诉举报方式，并会同有关部门对投诉、举报事项及时进行处理。
并列义务
-/
def check_727bdd820ceb_26 : Clause := .both "市、县人民政府自然资源主管部门" "向社会公开投诉举报方式" "会同有关部门对投诉、举报事项及时进行处理"
theorem rule_727bdd820ceb_26 (f : Key → Fact) :
    evaluate check_727bdd820ceb_26 f = .opposed ↔ Opposed check_727bdd820ceb_26 f :=
  opposed_iff _ _
example : probes check_727bdd820ceb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
