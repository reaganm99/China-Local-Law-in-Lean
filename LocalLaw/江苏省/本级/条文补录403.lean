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

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十四条（节选）　公共信用信息存在错误、遗漏或者侵犯信用主体商业秘密、个人隐私等合法权益的，应当及时予以更正、删除。
条件义务
-/
def check_1e7b9c7ee0a1_64 : Clause := .duty "公共信用信息存在错误、遗漏或者侵犯信用主体商业秘密、个人隐私等合法权益的" "" "及时予以更正、删除"
theorem rule_1e7b9c7ee0a1_64 (f : Key → Fact) :
    evaluate check_1e7b9c7ee0a1_64 f = .opposed ↔ Opposed check_1e7b9c7ee0a1_64 f :=
  opposed_iff _ _
example : probes check_1e7b9c7ee0a1_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十六条（节选）　符合信用修复规定的，失信行为认定单位应当作出信用修复决定。
条件义务
-/
def check_1e7b9c7ee0a1_66 : Clause := .duty "符合信用修复规定的" "失信行为认定单位" "作出信用修复决定"
theorem rule_1e7b9c7ee0a1_66 (f : Key → Fact) :
    evaluate check_1e7b9c7ee0a1_66 f = .opposed ↔ Opposed check_1e7b9c7ee0a1_66 f :=
  opposed_iff _ _
example : probes check_1e7b9c7ee0a1_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三十条（节选）　公民因同违法犯罪行为作斗争致伤需立即就诊的，医疗单位应当无条件先予救治。
条件义务
-/
def check_04dab6aed38c_30 : Clause := .duty "公民因同违法犯罪行为作斗争致伤需立即就诊的" "医疗单位" "无条件先予救治"
theorem rule_04dab6aed38c_30 (f : Key → Fact) :
    evaluate check_04dab6aed38c_30 f = .opposed ↔ Opposed check_04dab6aed38c_30 f :=
  opposed_iff _ _
example : probes check_04dab6aed38c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十七条（节选）　社区矫正机构应当记录社区矫正对象参加公益活动情况，并存入其矫正档案。
并列义务
-/
def check_a6691669b07e_27 : Clause := .both "社区矫正机构" "记录社区矫正对象参加公益活动情况" "存入其矫正档案"
theorem rule_a6691669b07e_27 (f : Key → Fact) :
    evaluate check_a6691669b07e_27 f = .opposed ↔ Opposed check_a6691669b07e_27 f :=
  opposed_iff _ _
example : probes check_a6691669b07e_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十一条（节选）　占用种质资源库（圃）、种质资源保护区（地）的，应当经原设立机关同意。
条件义务
-/
def check_29db3561825c_11 : Clause := .duty "占用种质资源库（圃）、种质资源保护区（地）的" "" "经原设立机关同意"
theorem rule_29db3561825c_11 (f : Key → Fact) :
    evaluate check_29db3561825c_11 f = .opposed ↔ Opposed check_29db3561825c_11 f :=
  opposed_iff _ _
example : probes check_29db3561825c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十六条（节选）　购买种子在品种适宜的生态区域外种植的，种子生产经营者应当提示跨适宜生态区域种植风险。
条件义务
-/
def check_29db3561825c_16 : Clause := .duty "购买种子在品种适宜的生态区域外种植的" "种子生产经营者" "提示跨适宜生态区域种植风险"
theorem rule_29db3561825c_16 (f : Key → Fact) :
    evaluate check_29db3561825c_16 f = .opposed ↔ Opposed check_29db3561825c_16 f :=
  opposed_iff _ _
example : probes check_29db3561825c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十四条（节选）　生产经营农作物无性繁殖的器官和组织、种苗、种薯以及不宜包装的非籽粒种子的，应当具有与生产经营相适应的设施、设备、品种、专业技术人员和国家规定的其他条件。
条件义务
-/
def check_29db3561825c_24 : Clause := .duty "生产经营农作物无性繁殖的器官和组织、种苗、种薯以及不宜包装的非籽粒种子的" "" "具有与生产经营相适应的设施、设备、品种、专业技术人员和国家规定的其他条件"
theorem rule_29db3561825c_24 (f : Key → Fact) :
    evaluate check_29db3561825c_24 f = .opposed ↔ Opposed check_29db3561825c_24 f :=
  opposed_iff _ _
example : probes check_29db3561825c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十五条（节选）　种子生产经营者在种子生产经营许可证载明的有效区域设立分支机构的、专门经营不再分装的包装种子的或者受具有种子生产经营许可证的种子生产经营者书面委托生产、代销其种子的，应当向当地农业、林业主管部门备案。
条件义务
-/
def check_29db3561825c_25 : Clause := .duty "种子生产经营者在种子生产经营许可证载明的有效区域设立分支机构的、专门经营不再分装的包装种子的或者受具有种子生产经营许可证的种子生产经营者书面委托生产、代销其种子的" "" "向当地农业、林业主管部门备案"
theorem rule_29db3561825c_25 (f : Key → Fact) :
    evaluate check_29db3561825c_25 f = .opposed ↔ Opposed check_29db3561825c_25 f :=
  opposed_iff _ _
example : probes check_29db3561825c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十条（节选）　强迫种子使用者违背自己的意愿购买、使用种子造成损失的，应当承担赔偿责任。
条件义务
-/
def check_29db3561825c_30 : Clause := .duty "强迫种子使用者违背自己的意愿购买、使用种子造成损失的" "" "承担赔偿责任"
theorem rule_29db3561825c_30 (f : Key → Fact) :
    evaluate check_29db3561825c_30 f = .opposed ↔ Opposed check_29db3561825c_30 f :=
  opposed_iff _ _
example : probes check_29db3561825c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第十九条（节选）　粮食部门、市场监管部门发现粮食质量不符合国家食品安全标准的，应当责令经营主体立即停止销售、召回已售粮食。
条件义务
-/
def check_41ab8e815aa6_19 : Clause := .duty "粮食部门、市场监管部门发现粮食质量不符合国家食品安全标准的" "" "责令经营主体立即停止销售、召回已售粮食"
theorem rule_41ab8e815aa6_19 (f : Key → Fact) :
    evaluate check_41ab8e815aa6_19 f = .opposed ↔ Opposed check_41ab8e815aa6_19 f :=
  opposed_iff _ _
example : probes check_41ab8e815aa6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十九条（节选）　确需拆除、迁移或者改变其用途的，应当经设施所在地粮食部门逐级报告至省粮食部门批准。
条件义务
-/
def check_41ab8e815aa6_39 : Clause := .duty "确需拆除、迁移或者改变其用途的" "" "经设施所在地粮食部门逐级报告至省粮食部门批准"
theorem rule_41ab8e815aa6_39 (f : Key → Fact) :
    evaluate check_41ab8e815aa6_39 f = .opposed ↔ Opposed check_41ab8e815aa6_39 f :=
  opposed_iff _ _
example : probes check_41ab8e815aa6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第四十四条（节选）　有关单位和粮食生产主体、经营主体因承担粮食应急任务遭受损失的，下达粮食应急任务的人民政府应当依法给予相应补偿。
条件义务
-/
def check_41ab8e815aa6_44 : Clause := .duty "有关单位和粮食生产主体、经营主体因承担粮食应急任务遭受损失的" "下达粮食应急任务的人民政府" "依法给予相应补偿"
theorem rule_41ab8e815aa6_44 (f : Key → Fact) :
    evaluate check_41ab8e815aa6_44 f = .opposed ↔ Opposed check_41ab8e815aa6_44 f :=
  opposed_iff _ _
example : probes check_41ab8e815aa6_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第二十条（节选）　心理咨询机构以及心理咨询人员发现接受咨询的人员需要心理治疗或者可能患有精神障碍的，应当建议其到符合规定的医疗机构就诊。
条件义务
-/
def check_ac36e71ba5c1_20 : Clause := .duty "心理咨询机构以及心理咨询人员发现接受咨询的人员需要心理治疗或者可能患有精神障碍的" "" "建议其到符合规定的医疗机构就诊"
theorem rule_ac36e71ba5c1_20 (f : Key → Fact) :
    evaluate check_ac36e71ba5c1_20 f = .opposed ↔ Opposed check_ac36e71ba5c1_20 f :=
  opposed_iff _ _
example : probes check_ac36e71ba5c1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十三条（节选）　县级以上地方人民政府应当通过以奖代补等方式推动严重精神障碍患者的监护人履行监护责任，并保障所需经费。
并列义务
-/
def check_ac36e71ba5c1_43 : Clause := .both "县级以上地方人民政府" "通过以奖代补等方式推动严重精神障碍患者的监护人履行监护责任" "保障所需经费"
theorem rule_ac36e71ba5c1_43 (f : Key → Fact) :
    evaluate check_ac36e71ba5c1_43 f = .opposed ↔ Opposed check_ac36e71ba5c1_43 f :=
  opposed_iff _ _
example : probes check_ac36e71ba5c1_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十六条（节选）　捐赠人匿名或者放弃接受捐赠票据的，应当开具票据并做好相关记录。
条件义务
-/
def check_b65dfe32da79_26 : Clause := .duty "捐赠人匿名或者放弃接受捐赠票据的" "" "开具票据并做好相关记录"
theorem rule_b65dfe32da79_26 (f : Key → Fact) :
    evaluate check_b65dfe32da79_26 f = .opposed ↔ Opposed check_b65dfe32da79_26 f :=
  opposed_iff _ _
example : probes check_b65dfe32da79_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十一条（节选）　新建、改建、扩建不可移动红色物质资源涉及重大革命历史题材等纪念设施的，应当按照国家有关规定履行报批手续。
条件义务
-/
def check_0b778cd6cc46_21 : Clause := .duty "新建、改建、扩建不可移动红色物质资源涉及重大革命历史题材等纪念设施的" "" "按照国家有关规定履行报批手续"
theorem rule_0b778cd6cc46_21 (f : Key → Fact) :
    evaluate check_0b778cd6cc46_21 f = .opposed ↔ Opposed check_0b778cd6cc46_21 f :=
  opposed_iff _ _
example : probes check_0b778cd6cc46_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十六条（节选）　保护责任人不具备日常维护、修缮、修复能力的，红色资源所在地县（市、区）人民政府应当给予帮助。
条件义务
-/
def check_0b778cd6cc46_26 : Clause := .duty "保护责任人不具备日常维护、修缮、修复能力的" "红色资源所在地县（市、区）人民政府" "给予帮助"
theorem rule_0b778cd6cc46_26 (f : Key → Fact) :
    evaluate check_0b778cd6cc46_26 f = .opposed ↔ Opposed check_0b778cd6cc46_26 f :=
  opposed_iff _ _
example : probes check_0b778cd6cc46_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十条（节选）　变更统计调查制度内容的，应当报经原审批机关批准。
条件义务
-/
def check_b2af5621c42d_10 : Clause := .duty "变更统计调查制度内容的" "" "报经原审批机关批准"
theorem rule_b2af5621c42d_10 (f : Key → Fact) :
    evaluate check_b2af5621c42d_10 f = .opposed ↔ Opposed check_b2af5621c42d_10 f :=
  opposed_iff _ _
example : probes check_b2af5621c42d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十二条（节选）　地方统计调查项目及其统计调查制度未经批准或者虽经批准但未依法公布的，不得组织实施。
条件禁止
-/
def check_b2af5621c42d_12 : Clause := .ban "地方统计调查项目及其统计调查制度未经批准或者虽经批准但未依法公布的" "" "组织实施"
theorem rule_b2af5621c42d_12 (f : Key → Fact) :
    evaluate check_b2af5621c42d_12 f = .opposed ↔ Opposed check_b2af5621c42d_12 f :=
  opposed_iff _ _
example : probes check_b2af5621c42d_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第十六条（节选）　政府统计调查对象未按照统计调查制度规定时间报送统计资料的，政府统计机构和有关部门应当书面催报。
条件义务
-/
def check_b2af5621c42d_16 : Clause := .duty "政府统计调查对象未按照统计调查制度规定时间报送统计资料的" "政府统计机构和有关部门" "书面催报"
theorem rule_b2af5621c42d_16 (f : Key → Fact) :
    evaluate check_b2af5621c42d_16 f = .opposed ↔ Opposed check_b2af5621c42d_16 f :=
  opposed_iff _ _
example : probes check_b2af5621c42d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第二十三条（节选）　不符合绿色建筑标准的，不得通过竣工验收。
条件禁止
-/
def check_8714c60de370_23 : Clause := .ban "不符合绿色建筑标准的" "" "通过竣工验收"
theorem rule_8714c60de370_23 (f : Key → Fact) :
    evaluate check_8714c60de370_23 f = .opposed ↔ Opposed check_8714c60de370_23 f :=
  opposed_iff _ _
example : probes check_8714c60de370_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第二十四条（节选）　测评结果不符合设计要求的，不得通过竣工验收。
条件禁止
-/
def check_8714c60de370_24 : Clause := .ban "测评结果不符合设计要求的" "" "通过竣工验收"
theorem rule_8714c60de370_24 (f : Key → Fact) :
    evaluate check_8714c60de370_24 f = .opposed ↔ Opposed check_8714c60de370_24 f :=
  opposed_iff _ _
example : probes check_8714c60de370_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十条（节选）　已经安装建筑能耗分项计量装置的，应当将所采集的能耗情况连续实时上传至市级建筑能耗监测平台。
条件义务
-/
def check_8714c60de370_30 : Clause := .duty "已经安装建筑能耗分项计量装置的" "" "将所采集的能耗情况连续实时上传至市级建筑能耗监测平台"
theorem rule_8714c60de370_30 (f : Key → Fact) :
    evaluate check_8714c60de370_30 f = .opposed ↔ Opposed check_8714c60de370_30 f :=
  opposed_iff _ _
example : probes check_8714c60de370_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第二十一条（节选）　符合医疗救助条件的特殊困难老年人患病的，县级以上地方人民政府应当按照有关规定提供医疗救助。
条件义务
-/
def check_a0eebf2a4b94_21 : Clause := .duty "符合医疗救助条件的特殊困难老年人患病的" "县级以上地方人民政府" "按照有关规定提供医疗救助"
theorem rule_a0eebf2a4b94_21 (f : Key → Fact) :
    evaluate check_a0eebf2a4b94_21 f = .opposed ↔ Opposed check_a0eebf2a4b94_21 f :=
  opposed_iff _ _
example : probes check_a0eebf2a4b94_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第二十六条（节选）　经济困难的老年人申请办理公证的，公证机构应当按照规定减免公证费。
条件义务
-/
def check_a0eebf2a4b94_26 : Clause := .duty "经济困难的老年人申请办理公证的" "公证机构" "按照规定减免公证费"
theorem rule_a0eebf2a4b94_26 (f : Key → Fact) :
    evaluate check_a0eebf2a4b94_26 f = .opposed ↔ Opposed check_a0eebf2a4b94_26 f :=
  opposed_iff _ _
example : probes check_a0eebf2a4b94_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十二条（节选）　耕地质量建设项目的主管部门应当加强项目实施的监督管理，并组织农业、国土资源、环境保护、水利等行政主管部门参加可行性论证和项目验收。
并列义务
-/
def check_997d26a5c758_12 : Clause := .both "耕地质量建设项目的主管部门" "加强项目实施的监督管理" "组织农业、国土资源、环境保护、水利等行政主管部门参加可行性论证和项目验收"
theorem rule_997d26a5c758_12 (f : Key → Fact) :
    evaluate check_997d26a5c758_12 f = .opposed ↔ Opposed check_997d26a5c758_12 f :=
  opposed_iff _ _
example : probes check_997d26a5c758_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十八条（节选）　建设项目经批准占用耕地的，耕地占用单位应当按照设区的市、县（市、区）人民政府提出的要求剥离耕作层土壤。
条件义务
-/
def check_997d26a5c758_18 : Clause := .duty "建设项目经批准占用耕地的" "耕地占用单位" "按照设区的市、县（市、区）人民政府提出的要求剥离耕作层土壤"
theorem rule_997d26a5c758_18 (f : Key → Fact) :
    evaluate check_997d26a5c758_18 f = .opposed ↔ Opposed check_997d26a5c758_18 f :=
  opposed_iff _ _
example : probes check_997d26a5c758_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府应当组织农业、国土资源等有关部门制定补充耕地质量后续提升方案，并组织实施。
并列义务
-/
def check_997d26a5c758_29 : Clause := .both "设区的市、县（市、区）人民政府" "组织农业、国土资源等有关部门制定补充耕地质量后续提升方案" "组织实施"
theorem rule_997d26a5c758_29 (f : Key → Fact) :
    evaluate check_997d26a5c758_29 f = .opposed ↔ Opposed check_997d26a5c758_29 f :=
  opposed_iff _ _
example : probes check_997d26a5c758_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十五条（节选）　用人单位分立、合并的，承继权利的单位应当承担原用人单位的职业卫生档案和劳动者职业健康监护档案的管理责任。
条件义务
-/
def check_c8722aaca1a0_25 : Clause := .duty "用人单位分立、合并的" "承继权利的单位" "承担原用人单位的职业卫生档案和劳动者职业健康监护档案的管理责任"
theorem rule_c8722aaca1a0_25 (f : Key → Fact) :
    evaluate check_c8722aaca1a0_25 f = .opposed ↔ Opposed check_c8722aaca1a0_25 f :=
  opposed_iff _ _
example : probes check_c8722aaca1a0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十七条（节选）　劳动者依法要求进行职业病诊断的，职业病诊断机构不得拒绝。
条件禁止
-/
def check_c8722aaca1a0_27 : Clause := .ban "劳动者依法要求进行职业病诊断的" "职业病诊断机构" "拒绝"
theorem rule_c8722aaca1a0_27 (f : Key → Fact) :
    evaluate check_c8722aaca1a0_27 f = .opposed ↔ Opposed check_c8722aaca1a0_27 f :=
  opposed_iff _ _
example : probes check_c8722aaca1a0_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十五条（节选）　已建公共建筑未安装使用节水型器具的，应当限期更换。
条件义务
-/
def check_9398348b5efe_25 : Clause := .duty "已建公共建筑未安装使用节水型器具的" "" "限期更换"
theorem rule_9398348b5efe_25 (f : Key → Fact) :
    evaluate check_9398348b5efe_25 f = .opposed ↔ Opposed check_9398348b5efe_25 f :=
  opposed_iff _ _
example : probes check_9398348b5efe_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十一条（节选）　政府及其有关部门委托行业协会开展业务活动或者提供服务的，应当支付相应费用。
条件义务
-/
def check_13a0435d95ff_21 : Clause := .duty "政府及其有关部门委托行业协会开展业务活动或者提供服务的" "" "支付相应费用"
theorem rule_13a0435d95ff_21 (f : Key → Fact) :
    evaluate check_13a0435d95ff_21 f = .opposed ↔ Opposed check_13a0435d95ff_21 f :=
  opposed_iff _ _
example : probes check_13a0435d95ff_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十四条（节选）　服务收费实行政府定价或者政府指导价的，应当报经所在地发展改革部门制定。
条件义务
-/
def check_13a0435d95ff_24 : Clause := .duty "服务收费实行政府定价或者政府指导价的" "" "报经所在地发展改革部门制定"
theorem rule_13a0435d95ff_24 (f : Key → Fact) :
    evaluate check_13a0435d95ff_24 f = .opposed ↔ Opposed check_13a0435d95ff_24 f :=
  opposed_iff _ _
example : probes check_13a0435d95ff_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第十一条（节选）　法律、法规、规章对上下级行政机关之间的职权分工未作明确规定的，上级行政机关应当按照有利于发挥行政效能、事权与支出相适应、权力与责任相一致、管理重心适当下移等原则确定。
条件义务
-/
def check_9058c6e11002_11 : Clause := .duty "法律、法规、规章对上下级行政机关之间的职权分工未作明确规定的" "上级行政机关" "按照有利于发挥行政效能、事权与支出相适应、权力与责任相一致、管理重心适当下移等原则确定"
theorem rule_9058c6e11002_11 (f : Key → Fact) :
    evaluate check_9058c6e11002_11 f = .opposed ↔ Opposed check_9058c6e11002_11 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十二条（节选）　法律、法规、规章对管辖未作明确规定的，县级以上地方人民政府应当予以确定。
条件义务
-/
def check_9058c6e11002_22 : Clause := .duty "法律、法规、规章对管辖未作明确规定的" "县级以上地方人民政府" "予以确定"
theorem rule_9058c6e11002_22 (f : Key → Fact) :
    evaluate check_9058c6e11002_22 f = .opposed ↔ Opposed check_9058c6e11002_22 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十九条（节选）　不在职权范围内或者因特殊情况不能提供协助的，应当以书面形式及时告知请求机关并说明理由。
条件义务
-/
def check_9058c6e11002_29 : Clause := .duty "不在职权范围内或者因特殊情况不能提供协助的" "" "以书面形式及时告知请求机关并说明理由"
theorem rule_9058c6e11002_29 (f : Key → Fact) :
    evaluate check_9058c6e11002_29 f = .opposed ↔ Opposed check_9058c6e11002_29 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十五条（节选）　不予受理的，应当说明理由。
条件义务
-/
def check_9058c6e11002_35 : Clause := .duty "不予受理的" "" "说明理由"
theorem rule_9058c6e11002_35 (f : Key → Fact) :
    evaluate check_9058c6e11002_35 f = .opposed ↔ Opposed check_9058c6e11002_35 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十九条（节选）　当事人、利害关系人在行政机关依法告知听证权利后申请听证的，应当在规定期限内提出申请。
条件义务
-/
def check_9058c6e11002_39 : Clause := .duty "当事人、利害关系人在行政机关依法告知听证权利后申请听证的" "" "在规定期限内提出申请"
theorem rule_9058c6e11002_39 (f : Key → Fact) :
    evaluate check_9058c6e11002_39 f = .opposed ↔ Opposed check_9058c6e11002_39 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十条（节选）　行政机关对作出行政行为的办理期限有明确承诺的，应当在承诺期限内办结。
条件义务
-/
def check_9058c6e11002_50 : Clause := .duty "行政机关对作出行政行为的办理期限有明确承诺的" "" "在承诺期限内办结"
theorem rule_9058c6e11002_50 (f : Key → Fact) :
    evaluate check_9058c6e11002_50 f = .opposed ↔ Opposed check_9058c6e11002_50 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十九条（节选）　公告送达的，应当在案件材料中载明原因和经过。
条件义务
-/
def check_9058c6e11002_59 : Clause := .duty "公告送达的" "" "在案件材料中载明原因和经过"
theorem rule_9058c6e11002_59 (f : Key → Fact) :
    evaluate check_9058c6e11002_59 f = .opposed ↔ Opposed check_9058c6e11002_59 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十六条（节选）　行政机关应当制定重大行政决策事项年度目录，并向社会公开。
并列义务
-/
def check_9058c6e11002_76 : Clause := .both "行政机关" "制定重大行政决策事项年度目录" "向社会公开"
theorem rule_9058c6e11002_76 (f : Key → Fact) :
    evaluate check_9058c6e11002_76 f = .opposed ↔ Opposed check_9058c6e11002_76 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_76 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零七条（节选）　检查发现问题的，应当告知整改要求。
条件义务
-/
def check_9058c6e11002_107 : Clause := .duty "检查发现问题的" "" "告知整改要求"
theorem rule_9058c6e11002_107 (f : Key → Fact) :
    evaluate check_9058c6e11002_107 f = .opposed ↔ Opposed check_9058c6e11002_107 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_107 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十三条（节选）　当事人要求采取书面形式的，行政机关应当采取书面形式。
条件义务
-/
def check_9058c6e11002_113 : Clause := .duty "当事人要求采取书面形式的" "行政机关" "采取书面形式"
theorem rule_9058c6e11002_113 (f : Key → Fact) :
    evaluate check_9058c6e11002_113 f = .opposed ↔ Opposed check_9058c6e11002_113 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_113 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十九条（节选）　民事纠纷或者行政争议经调解达成协议的，行政机关应当制作行政调解协议书。
条件义务
-/
def check_9058c6e11002_139 : Clause := .duty "民事纠纷或者行政争议经调解达成协议的" "行政机关" "制作行政调解协议书"
theorem rule_9058c6e11002_139 (f : Key → Fact) :
    evaluate check_9058c6e11002_139 f = .opposed ↔ Opposed check_9058c6e11002_139 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_139 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十七条（节选）　受理机关认为意见和建议的内容不明确的，应当通知提出人补正。
条件义务
-/
def check_9058c6e11002_157 : Clause := .duty "受理机关认为意见和建议的内容不明确的" "" "通知提出人补正"
theorem rule_9058c6e11002_157 (f : Key → Fact) :
    evaluate check_9058c6e11002_157 f = .opposed ↔ Opposed check_9058c6e11002_157 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_157 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百五十八条（节选）　公民、法人或者其他组织的意见和建议需要保密的，受理机关应当按照有关规定予以保密。
条件义务
-/
def check_9058c6e11002_158 : Clause := .duty "公民、法人或者其他组织的意见和建议需要保密的" "受理机关" "按照有关规定予以保密"
theorem rule_9058c6e11002_158 (f : Key → Fact) :
    evaluate check_9058c6e11002_158 f = .opposed ↔ Opposed check_9058c6e11002_158 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_158 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十二条（节选）　行政机关发现行政行为确有错误的，应当自行纠正。
条件义务
-/
def check_9058c6e11002_162 : Clause := .duty "行政机关发现行政行为确有错误的" "" "自行纠正"
theorem rule_9058c6e11002_162 (f : Key → Fact) :
    evaluate check_9058c6e11002_162 f = .opposed ↔ Opposed check_9058c6e11002_162 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_162 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第九条（节选）　接到举报的部门应当依法及时处理，并为举报人保密。
并列义务
-/
def check_4f7a9ca15ba2_9 : Clause := .both "接到举报的部门" "依法及时处理" "为举报人保密"
theorem rule_4f7a9ca15ba2_9 (f : Key → Fact) :
    evaluate check_4f7a9ca15ba2_9 f = .opposed ↔ Opposed check_4f7a9ca15ba2_9 f :=
  opposed_iff _ _
example : probes check_4f7a9ca15ba2_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第十四条（节选）　制售定量包装商品的，应当在包装的显著位置用中文、数值和法定计量单位清晰标注净含量。
条件义务
-/
def check_cd12087beec2_14 : Clause := .duty "制售定量包装商品的" "" "在包装的显著位置用中文、数值和法定计量单位清晰标注净含量"
theorem rule_cd12087beec2_14 (f : Key → Fact) :
    evaluate check_cd12087beec2_14 f = .opposed ↔ Opposed check_cd12087beec2_14 f :=
  opposed_iff _ _
example : probes check_cd12087beec2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第八条（节选）　省生态环境主管部门应当定期将有关监测结果报告省人民政府，并通报核设施所在地设区的市人民政府。
并列义务
-/
def check_b2882868ba6d_8 : Clause := .both "省生态环境主管部门" "定期将有关监测结果报告省人民政府" "通报核设施所在地设区的市人民政府"
theorem rule_b2882868ba6d_8 (f : Key → Fact) :
    evaluate check_b2882868ba6d_8 f = .opposed ↔ Opposed check_b2882868ba6d_8 f :=
  opposed_iff _ _
example : probes check_b2882868ba6d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十九条（节选）　拆除或者闲置电磁辐射污染防治设施的，应当报经所在地生态环境主管部门批准。
条件义务
-/
def check_b2882868ba6d_29 : Clause := .duty "拆除或者闲置电磁辐射污染防治设施的" "" "报经所在地生态环境主管部门批准"
theorem rule_b2882868ba6d_29 (f : Key → Fact) :
    evaluate check_b2882868ba6d_29 f = .opposed ↔ Opposed check_b2882868ba6d_29 f :=
  opposed_iff _ _
example : probes check_b2882868ba6d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第二十七条（节选）　生态环境等部门应当及时依法予以查处，并按照规定对举报者给予奖励。
并列义务
-/
def check_0da37261e464_27 : Clause := .both "生态环境等部门" "及时依法予以查处" "按照规定对举报者给予奖励"
theorem rule_0da37261e464_27 (f : Key → Fact) :
    evaluate check_0da37261e464_27 f = .opposed ↔ Opposed check_0da37261e464_27 f :=
  opposed_iff _ _
example : probes check_0da37261e464_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十条（节选）　发现有道路交通事故后逃逸嫌疑车辆的，应当立即报告并配合公安机关交通管理部门调查。
条件义务
-/
def check_ea992f929534_20 : Clause := .duty "发现有道路交通事故后逃逸嫌疑车辆的" "" "立即报告并配合公安机关交通管理部门调查"
theorem rule_ea992f929534_20 (f : Key → Fact) :
    evaluate check_ea992f929534_20 f = .opposed ↔ Opposed check_ea992f929534_20 f :=
  opposed_iff _ _
example : probes check_ea992f929534_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十七条（节选）　申请残疾人机动（道路型电动）轮椅车登记的，应当符合下肢残疾等国家规定的情形。
条件义务
-/
def check_ea992f929534_27 : Clause := .duty "申请残疾人机动（道路型电动）轮椅车登记的" "" "符合下肢残疾等国家规定的情形"
theorem rule_ea992f929534_27 (f : Key → Fact) :
    evaluate check_ea992f929534_27 f = .opposed ↔ Opposed check_ea992f929534_27 f :=
  opposed_iff _ _
example : probes check_ea992f929534_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第三十九条（节选）　现有城市道路机动车道挤占非机动车道、人行道的，应当进行优化。
条件义务
-/
def check_ea992f929534_39 : Clause := .duty "现有城市道路机动车道挤占非机动车道、人行道的" "" "进行优化"
theorem rule_ea992f929534_39 (f : Key → Fact) :
    evaluate check_ea992f929534_39 f = .opposed ↔ Opposed check_ea992f929534_39 f :=
  opposed_iff _ _
example : probes check_ea992f929534_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十八条（节选）　携带宠物在道路上行走的，应当步行牵领、注意看护。
条件义务
-/
def check_ea992f929534_58 : Clause := .duty "携带宠物在道路上行走的" "" "步行牵领、注意看护"
theorem rule_ea992f929534_58 (f : Key → Fact) :
    evaluate check_ea992f929534_58 f = .opposed ↔ Opposed check_ea992f929534_58 f :=
  opposed_iff _ _
example : probes check_ea992f929534_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七十三条（节选）　机动车登记或者驾驶证申领信息中联系电话、通信地址等发生变更的，机动车所有人、管理人或者驾驶人应当在变更后三十日内告知公安机关交通管理部门。
条件义务
-/
def check_ea992f929534_73 : Clause := .duty "机动车登记或者驾驶证申领信息中联系电话、通信地址等发生变更的" "机动车所有人、管理人或者驾驶人" "在变更后三十日内告知公安机关交通管理部门"
theorem rule_ea992f929534_73 (f : Key → Fact) :
    evaluate check_ea992f929534_73 f = .opposed ↔ Opposed check_ea992f929534_73 f :=
  opposed_iff _ _
example : probes check_ea992f929534_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第十九条（节选）　经营期限届满需要延续的，应当重新提出申请。
条件义务
-/
def check_11c787d5efb1_19 : Clause := .duty "经营期限届满需要延续的" "" "重新提出申请"
theorem rule_11c787d5efb1_19 (f : Key → Fact) :
    evaluate check_11c787d5efb1_19 f = .opposed ↔ Opposed check_11c787d5efb1_19 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十六条（节选）　公共汽车客运服务设施已经配套建成的，交通运输主管部门应当及时确定开行公共汽车客运线路。
条件义务
-/
def check_11c787d5efb1_26 : Clause := .duty "公共汽车客运服务设施已经配套建成的" "交通运输主管部门" "及时确定开行公共汽车客运线路"
theorem rule_11c787d5efb1_26 (f : Key → Fact) :
    evaluate check_11c787d5efb1_26 f = .opposed ↔ Opposed check_11c787d5efb1_26 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十八条（节选）　享受公共交通财政补贴和税费优惠的，应当执行公共汽车服务标准和票价政策。
条件义务
-/
def check_11c787d5efb1_28 : Clause := .duty "享受公共交通财政补贴和税费优惠的" "" "执行公共汽车服务标准和票价政策"
theorem rule_11c787d5efb1_28 (f : Key → Fact) :
    evaluate check_11c787d5efb1_28 f = .opposed ↔ Opposed check_11c787d5efb1_28 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十二条（节选）　巡游出租汽车客运经营者按照网络预约出租汽车计价规则收取运费的，应当按照网络预约出租汽车相关规定从事经营活动。
条件义务
-/
def check_11c787d5efb1_32 : Clause := .duty "巡游出租汽车客运经营者按照网络预约出租汽车计价规则收取运费的" "" "按照网络预约出租汽车相关规定从事经营活动"
theorem rule_11c787d5efb1_32 (f : Key → Fact) :
    evaluate check_11c787d5efb1_32 f = .opposed ↔ Opposed check_11c787d5efb1_32 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十七条（节选）　货运经营者运输大型物件涉及超限运输的，应当依法办理公路超限运输许可手续。
条件义务
-/
def check_11c787d5efb1_37 : Clause := .duty "货运经营者运输大型物件涉及超限运输的" "" "依法办理公路超限运输许可手续"
theorem rule_11c787d5efb1_37 (f : Key → Fact) :
    evaluate check_11c787d5efb1_37 f = .opposed ↔ Opposed check_11c787d5efb1_37 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十七条（节选）　因城乡建设需要征收邮政营业场所或者邮件处理场所的，应当原地重建。
条件义务
-/
def check_9bfbcb0f3f29_17 : Clause := .duty "因城乡建设需要征收邮政营业场所或者邮件处理场所的" "" "原地重建"
theorem rule_9bfbcb0f3f29_17 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_17 f = .opposed ↔ Opposed check_9bfbcb0f3f29_17 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第二十一条（节选）　单位收发人员、邮件代收人由于过错造成给据邮件丢失、损毁、内件短少或者延误而导致寄件人或者收件人损失的，应当依法承担赔偿责任。
条件义务
-/
def check_9bfbcb0f3f29_21 : Clause := .duty "单位收发人员、邮件代收人由于过错造成给据邮件丢失、损毁、内件短少或者延误而导致寄件人或者收件人损失的" "" "依法承担赔偿责任"
theorem rule_9bfbcb0f3f29_21 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_21 f = .opposed ↔ Opposed check_9bfbcb0f3f29_21 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第二十二条（节选）　书写不正确或者使用不符合标准的信封、明信片的，邮政企业应当给予指导更正。
条件义务
-/
def check_9bfbcb0f3f29_22 : Clause := .duty "书写不正确或者使用不符合标准的信封、明信片的" "邮政企业" "给予指导更正"
theorem rule_9bfbcb0f3f29_22 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_22 f = .opposed ↔ Opposed check_9bfbcb0f3f29_22 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三十三条（节选）　以商业特许经营模式经营快递业务的，应当符合有关法律、法规的规定并签订特许经营合同。
条件义务
-/
def check_9bfbcb0f3f29_33 : Clause := .duty "以商业特许经营模式经营快递业务的" "" "符合有关法律、法规的规定并签订特许经营合同"
theorem rule_9bfbcb0f3f29_33 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_33 f = .opposed ↔ Opposed check_9bfbcb0f3f29_33 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十九条（节选）　邮政管理部门应当依法处理用户的申诉、举报，并按照国务院邮政管理部门规定作出答复。
并列义务
-/
def check_9bfbcb0f3f29_49 : Clause := .both "邮政管理部门" "依法处理用户的申诉、举报" "按照国务院邮政管理部门规定作出答复"
theorem rule_9bfbcb0f3f29_49 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_49 f = .opposed ↔ Opposed check_9bfbcb0f3f29_49 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第十七条（节选）　国家和省重点保护野生动物对人身和财产安全可能造成危害的，有关单位和个人应当采取防范措施。
条件义务
-/
def check_cb938474e9d3_17 : Clause := .duty "国家和省重点保护野生动物对人身和财产安全可能造成危害的" "有关单位和个人" "采取防范措施"
theorem rule_cb938474e9d3_17 (f : Key → Fact) :
    evaluate check_cb938474e9d3_17 f = .opposed ↔ Opposed check_cb938474e9d3_17 f :=
  opposed_iff _ _
example : probes check_cb938474e9d3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十三条（节选）　发现擅自在铁路线路上铺设平交道口或者人行过道的，应当及时报告公安等有关部门依法予以处置。
条件义务
-/
def check_3dd2126df802_33 : Clause := .duty "发现擅自在铁路线路上铺设平交道口或者人行过道的" "" "及时报告公安等有关部门依法予以处置"
theorem rule_3dd2126df802_33 (f : Key → Fact) :
    evaluate check_3dd2126df802_33 f = .opposed ↔ Opposed check_3dd2126df802_33 f :=
  opposed_iff _ _
example : probes check_3dd2126df802_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十八条（节选）　监督检查涉及多个部门职责或者多个检查事项的，应当通过联合执法等方式进行。
条件义务
-/
def check_3dd2126df802_48 : Clause := .duty "监督检查涉及多个部门职责或者多个检查事项的" "" "通过联合执法等方式进行"
theorem rule_3dd2126df802_48 (f : Key → Fact) :
    evaluate check_3dd2126df802_48 f = .opposed ↔ Opposed check_3dd2126df802_48 f :=
  opposed_iff _ _
example : probes check_3dd2126df802_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第十一条（节选）　新设、改设、扩大入河排污口的，应当依法履行相关程序。
条件义务
-/
def check_d9f6219c5c9a_11 : Clause := .duty "新设、改设、扩大入河排污口的" "" "依法履行相关程序"
theorem rule_d9f6219c5c9a_11 (f : Key → Fact) :
    evaluate check_d9f6219c5c9a_11 f = .opposed ↔ Opposed check_d9f6219c5c9a_11 f :=
  opposed_iff _ _
example : probes check_d9f6219c5c9a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十九条（节选）　拟设置的取水口不符合省地表水功能区划和区域供水规划的，省水行政主管部门应当要求有关人民政府先行调整。
条件义务
-/
def check_d9f6219c5c9a_39 : Clause := .duty "拟设置的取水口不符合省地表水功能区划和区域供水规划的" "省水行政主管部门" "要求有关人民政府先行调整"
theorem rule_d9f6219c5c9a_39 (f : Key → Fact) :
    evaluate check_d9f6219c5c9a_39 f = .opposed ↔ Opposed check_d9f6219c5c9a_39 f :=
  opposed_iff _ _
example : probes check_d9f6219c5c9a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十四条（节选）　船舶发现码头、装卸站等船舶污染物接收能力不足或者拒绝接收的，应当将有关情况报告当地交通运输部门或者海事管理机构。
条件义务
-/
def check_f7c43b52ef60_24 : Clause := .duty "船舶发现码头、装卸站等船舶污染物接收能力不足或者拒绝接收的" "" "将有关情况报告当地交通运输部门或者海事管理机构"
theorem rule_f7c43b52ef60_24 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_24 f = .opposed ↔ Opposed check_f7c43b52ef60_24 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十二条（节选）　岸电设施、船舶受电设施发生故障的，应当及时检修并记录。
条件义务
-/
def check_f7c43b52ef60_32 : Clause := .duty "岸电设施、船舶受电设施发生故障的" "" "及时检修并记录"
theorem rule_f7c43b52ef60_32 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_32 f = .opposed ↔ Opposed check_f7c43b52ef60_32 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十一条（节选）　载运散装液体危险货物的内河船舶进行检修、拆解前需要洗舱的，应当在具备洗舱能力的洗舱站进行洗舱。
条件义务
-/
def check_f7c43b52ef60_41 : Clause := .duty "载运散装液体危险货物的内河船舶进行检修、拆解前需要洗舱的" "" "在具备洗舱能力的洗舱站进行洗舱"
theorem rule_f7c43b52ef60_41 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_41 f = .opposed ↔ Opposed check_f7c43b52ef60_41 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十三条（节选）　船舶燃油舱、液货舱中的污染物需要通过水上过驳方式交付储存的，应当遵守污染危害性货物过驳作业管理要求。
条件义务
-/
def check_f7c43b52ef60_43 : Clause := .duty "船舶燃油舱、液货舱中的污染物需要通过水上过驳方式交付储存的" "" "遵守污染危害性货物过驳作业管理要求"
theorem rule_f7c43b52ef60_43 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_43 f = .opposed ↔ Opposed check_f7c43b52ef60_43 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十八条（节选）　依法征用有关单位和个人的船舶、污染防治设施、设备、器材以及其他物资的，应当给予公平、合理的补偿。
条件义务
-/
def check_f7c43b52ef60_48 : Clause := .duty "依法征用有关单位和个人的船舶、污染防治设施、设备、器材以及其他物资的" "" "给予公平、合理的补偿"
theorem rule_f7c43b52ef60_48 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_48 f = .opposed ↔ Opposed check_f7c43b52ef60_48 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十五条（节选）　施工单位应当按照抗震设计进行施工，并对抗震施工质量负责。
并列义务
-/
def check_63d1cbdae674_25 : Clause := .both "施工单位" "按照抗震设计进行施工" "对抗震施工质量负责"
theorem rule_63d1cbdae674_25 (f : Key → Fact) :
    evaluate check_63d1cbdae674_25 f = .opposed ↔ Opposed check_63d1cbdae674_25 f :=
  opposed_iff _ _
example : probes check_63d1cbdae674_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十一条（节选）　应急程序协商达成一致意见的，应当通过会议纪要、备忘录等书面文件予以确定。
条件义务
-/
def check_7456336c1af2_21 : Clause := .duty "应急程序协商达成一致意见的" "" "通过会议纪要、备忘录等书面文件予以确定"
theorem rule_7456336c1af2_21 (f : Key → Fact) :
    evaluate check_7456336c1af2_21 f = .opposed ↔ Opposed check_7456336c1af2_21 f :=
  opposed_iff _ _
example : probes check_7456336c1af2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第十一条（节选）　高等学校、研究机构等吸收境外留学人员和境外访问学者参与在本省进行非物质文化遗产调查的，应当报省人民政府文化主管部门备案。
条件义务
-/
def check_3790a84de09f_11 : Clause := .duty "高等学校、研究机构等吸收境外留学人员和境外访问学者参与在本省进行非物质文化遗产调查的" "" "报省人民政府文化主管部门备案"
theorem rule_3790a84de09f_11 (f : Key → Fact) :
    evaluate check_3790a84de09f_11 f = .opposed ↔ Opposed check_3790a84de09f_11 f :=
  opposed_iff _ _
example : probes check_3790a84de09f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十一条（节选）　实行区域性整体保护涉及非物质文化遗产集中地村镇或者街区空间规划的，应当由当地城乡规划主管部门依法制定专项保护规划。
条件义务
-/
def check_3790a84de09f_51 : Clause := .duty "实行区域性整体保护涉及非物质文化遗产集中地村镇或者街区空间规划的" "" "由当地城乡规划主管部门依法制定专项保护规划"
theorem rule_3790a84de09f_51 (f : Key → Fact) :
    evaluate check_3790a84de09f_51 f = .opposed ↔ Opposed check_3790a84de09f_51 f :=
  opposed_iff _ _
example : probes check_3790a84de09f_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第二十九条（节选）　调解不成的，人民法院应当及时审理并作出裁判。
条件义务
-/
def check_bfddedf5b047_29 : Clause := .duty "调解不成的" "人民法院" "及时审理并作出裁判"
theorem rule_bfddedf5b047_29 (f : Key → Fact) :
    evaluate check_bfddedf5b047_29 f = .opposed ↔ Opposed check_bfddedf5b047_29 f :=
  opposed_iff _ _
example : probes check_bfddedf5b047_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十条（节选）　父母或者其他监护人发现未成年人有不良行为的，应当及时制止、批评管教。
条件义务
-/
def check_e484e80ff537_20 : Clause := .duty "父母或者其他监护人发现未成年人有不良行为的" "" "及时制止、批评管教"
theorem rule_e484e80ff537_20 (f : Key → Fact) :
    evaluate check_e484e80ff537_20 f = .opposed ↔ Opposed check_e484e80ff537_20 f :=
  opposed_iff _ _
example : probes check_e484e80ff537_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十四条（节选）　父母或者其他监护人、学校、居（村）民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当立即向公安机关报告。
条件义务
-/
def check_e484e80ff537_24 : Clause := .duty "父母或者其他监护人、学校、居（村）民委员会发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "立即向公安机关报告"
theorem rule_e484e80ff537_24 (f : Key → Fact) :
    evaluate check_e484e80ff537_24 f = .opposed ↔ Opposed check_e484e80ff537_24 f :=
  opposed_iff _ _
example : probes check_e484e80ff537_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十一条（节选）　法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的，公安机关、人民检察院、人民法院应当邀请其参加有关活动。
条件义务
-/
def check_e484e80ff537_31 : Clause := .duty "法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的" "公安机关、人民检察院、人民法院" "邀请其参加有关活动"
theorem rule_e484e80ff537_31 (f : Key → Fact) :
    evaluate check_e484e80ff537_31 f = .opposed ↔ Opposed check_e484e80ff537_31 f :=
  opposed_iff _ _
example : probes check_e484e80ff537_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十一条（节选）　举报人举报所在企业食品安全重大违法犯罪行为的，应当按照有关规定加大奖励力度。
条件义务
-/
def check_62d68ff1a1b0_11 : Clause := .duty "举报人举报所在企业食品安全重大违法犯罪行为的" "" "按照有关规定加大奖励力度"
theorem rule_62d68ff1a1b0_11 (f : Key → Fact) :
    evaluate check_62d68ff1a1b0_11 f = .opposed ↔ Opposed check_62d68ff1a1b0_11 f :=
  opposed_iff _ _
example : probes check_62d68ff1a1b0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十条（节选）　销售特殊食品的，应当设立专区或者专柜并在显著位置标示。
条件义务
-/
def check_62d68ff1a1b0_40 : Clause := .duty "销售特殊食品的" "" "设立专区或者专柜并在显著位置标示"
theorem rule_62d68ff1a1b0_40 (f : Key → Fact) :
    evaluate check_62d68ff1a1b0_40 f = .opposed ↔ Opposed check_62d68ff1a1b0_40 f :=
  opposed_iff _ _
example : probes check_62d68ff1a1b0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十九条（节选）　网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的，应当依法履行网络食品交易第三方平台提供者的义务。
条件义务
-/
def check_62d68ff1a1b0_49 : Clause := .duty "网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的" "" "依法履行网络食品交易第三方平台提供者的义务"
theorem rule_62d68ff1a1b0_49 (f : Key → Fact) :
    evaluate check_62d68ff1a1b0_49 f = .opposed ↔ Opposed check_62d68ff1a1b0_49 f :=
  opposed_iff _ _
example : probes check_62d68ff1a1b0_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十六条（节选）　采用非食品安全标准或者国家没有规定的检验方法的，应当遵循技术手段科学、先进、可靠的原则。
条件义务
-/
def check_62d68ff1a1b0_56 : Clause := .duty "采用非食品安全标准或者国家没有规定的检验方法的" "" "遵循技术手段科学、先进、可靠的原则"
theorem rule_62d68ff1a1b0_56 (f : Key → Fact) :
    evaluate check_62d68ff1a1b0_56 f = .opposed ↔ Opposed check_62d68ff1a1b0_56 f :=
  opposed_iff _ _
example : probes check_62d68ff1a1b0_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十七条（节选）　异议申请材料不符合要求或者相关材料不齐全的，食品安全监督管理部门应当一次性告知申请人需要补正的相关材料和合理期限。
条件义务
-/
def check_62d68ff1a1b0_57 : Clause := .duty "异议申请材料不符合要求或者相关材料不齐全的" "食品安全监督管理部门" "一次性告知申请人需要补正的相关材料和合理期限"
theorem rule_62d68ff1a1b0_57 (f : Key → Fact) :
    evaluate check_62d68ff1a1b0_57 f = .opposed ↔ Opposed check_62d68ff1a1b0_57 f :=
  opposed_iff _ _
example : probes check_62d68ff1a1b0_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十条（节选）　食品小作坊在登记证有效期内连续停产三个月以上的，应当在重新开业前七日内书面报告所在地县级市场监督管理部门。
条件义务
-/
def check_2a254412145f_20 : Clause := .duty "食品小作坊在登记证有效期内连续停产三个月以上的" "" "在重新开业前七日内书面报告所在地县级市场监督管理部门"
theorem rule_2a254412145f_20 (f : Key → Fact) :
    evaluate check_2a254412145f_20 f = .opposed ↔ Opposed check_2a254412145f_20 f :=
  opposed_iff _ _
example : probes check_2a254412145f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第三十五条（节选）　发生食物中毒的，应当及时送医疗机构救治。
条件义务
-/
def check_2a254412145f_35 : Clause := .duty "发生食物中毒的" "" "及时送医疗机构救治"
theorem rule_2a254412145f_35 (f : Key → Fact) :
    evaluate check_2a254412145f_35 f = .opposed ↔ Opposed check_2a254412145f_35 f :=
  opposed_iff _ _
example : probes check_2a254412145f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第十七条（节选）　高速公路养护作业需要占用行车道的，应当事先通报高速交警机构、省高速公路管理机构。
条件义务
-/
def check_c88e4faede7c_17 : Clause := .duty "高速公路养护作业需要占用行车道的" "" "事先通报高速交警机构、省高速公路管理机构"
theorem rule_c88e4faede7c_17 (f : Key → Fact) :
    evaluate check_c88e4faede7c_17 f = .opposed ↔ Opposed check_c88e4faede7c_17 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第二十七条（节选）　交通事故涉及高速公路路产损害的，高速交警机构应当及时通知省高速公路管理机构对路产损失赔偿部分依法进行处理。
条件义务
-/
def check_c88e4faede7c_27 : Clause := .duty "交通事故涉及高速公路路产损害的" "高速交警机构" "及时通知省高速公路管理机构对路产损失赔偿部分依法进行处理"
theorem rule_c88e4faede7c_27 (f : Key → Fact) :
    evaluate check_c88e4faede7c_27 f = .opposed ↔ Opposed check_c88e4faede7c_27 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第五十条（节选）　遇有人员受伤的，应当立即送往医院救治。
条件义务
-/
def check_c88e4faede7c_50 : Clause := .duty "遇有人员受伤的" "" "立即送往医院救治"
theorem rule_c88e4faede7c_50 (f : Key → Fact) :
    evaluate check_c88e4faede7c_50 f = .opposed ↔ Opposed check_c88e4faede7c_50 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第五十九条（节选）　超限运输车辆行驶高速公路造成高速公路损害的，应当依法承担赔偿责任。
条件义务
-/
def check_c88e4faede7c_59 : Clause := .duty "超限运输车辆行驶高速公路造成高速公路损害的" "" "依法承担赔偿责任"
theorem rule_c88e4faede7c_59 (f : Key → Fact) :
    evaluate check_c88e4faede7c_59 f = .opposed ↔ Opposed check_c88e4faede7c_59 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
