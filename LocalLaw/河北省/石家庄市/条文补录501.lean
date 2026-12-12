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

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第九条（节选）　自然资源和规划部门出具规划条件前，应当征求同级供热主管部门意见。
阶段义务
-/
def check_9320edbd03ef_9 : Clause := .duty "自然资源和规划部门出具规划条件前" "" "征求同级供热主管部门意见"
theorem rule_9320edbd03ef_9 (f : Key → Fact) :
    evaluate check_9320edbd03ef_9 f = .opposed ↔ Opposed check_9320edbd03ef_9 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十四条（节选）　按照供热专项规划进行建设的供热工程需要穿越某一地段、空间或者建筑物、构筑物时，有关单位或者个人应当予以配合。
阶段义务
-/
def check_9320edbd03ef_14 : Clause := .duty "按照供热专项规划进行建设的供热工程需要穿越某一地段、空间或者建筑物、构筑物时" "有关单位或者个人" "予以配合"
theorem rule_9320edbd03ef_14 (f : Key → Fact) :
    evaluate check_9320edbd03ef_14 f = .opposed ↔ Opposed check_9320edbd03ef_14 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十五条（节选）　新建居住小区竣工联合验收时，验收牵头部门应当通知供热单位参与。
阶段义务
-/
def check_9320edbd03ef_15 : Clause := .duty "新建居住小区竣工联合验收时" "验收牵头部门" "通知供热单位参与"
theorem rule_9320edbd03ef_15 (f : Key → Fact) :
    evaluate check_9320edbd03ef_15 f = .opposed ↔ Opposed check_9320edbd03ef_15 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十一条（节选）　再生资源回收经营者在经营活动中发现有公安机关通报寻查的涉案赃物或者有赃物嫌疑的物品时，应当立即报告公安机关。
阶段义务
-/
def check_ec3a1caf3f7f_21 : Clause := .duty "再生资源回收经营者在经营活动中发现有公安机关通报寻查的涉案赃物或者有赃物嫌疑的物品时" "" "立即报告公安机关"
theorem rule_ec3a1caf3f7f_21 (f : Key → Fact) :
    evaluate check_ec3a1caf3f7f_21 f = .opposed ↔ Opposed check_ec3a1caf3f7f_21 f :=
  opposed_iff _ _
example : probes check_ec3a1caf3f7f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十五条（节选）　常务委员会制定立法计划时，应当征求省人民代表大会常务委员会有关工作机构的意见。
阶段义务
-/
def check_9c707c404940_15 : Clause := .duty "常务委员会制定立法计划时" "" "征求省人民代表大会常务委员会有关工作机构的意见"
theorem rule_9c707c404940_15 (f : Key → Fact) :
    evaluate check_9c707c404940_15 f = .opposed ↔ Opposed check_9c707c404940_15 f :=
  opposed_iff _ _
example : probes check_9c707c404940_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十三条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_9c707c404940_43 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_9c707c404940_43 (f : Key → Fact) :
    evaluate check_9c707c404940_43 f = .opposed ↔ Opposed check_9c707c404940_43 f :=
  opposed_iff _ _
example : probes check_9c707c404940_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十九条（节选）　根据审查要求或者审查建议进行的规范性文件审查工作结束之后，备案审查工作机构应当将审查结果书面告知提出审查要求或者审查建议的国家机关、社会团体、企业事业组织或者公民。
阶段义务
-/
def check_70986d3f0121_19 : Clause := .duty "根据审查要求或者审查建议进行的规范性文件审查工作结束之后" "备案审查工作机构" "将审查结果书面告知提出审查要求或者审查建议的国家机关、社会团体、企业事业组织或者公民"
theorem rule_70986d3f0121_19 (f : Key → Fact) :
    evaluate check_70986d3f0121_19 f = .opposed ↔ Opposed check_70986d3f0121_19 f :=
  opposed_iff _ _
example : probes check_70986d3f0121_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十一条（节选）　供水主管部门在核定非居民生活用水户的用水计划时，应当听取非居民用水户的意见。
阶段义务
-/
def check_6b8c23510926_31 : Clause := .duty "供水主管部门在核定非居民生活用水户的用水计划时" "" "听取非居民用水户的意见"
theorem rule_6b8c23510926_31 (f : Key → Fact) :
    evaluate check_6b8c23510926_31 f = .opposed ↔ Opposed check_6b8c23510926_31 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十七条（节选）　二次供水设施工程竣工后，建设单位应当邀请供水单位和卫生计生行政主管部门参与验收。
阶段义务
-/
def check_6b8c23510926_37 : Clause := .duty "二次供水设施工程竣工后" "建设单位" "邀请供水单位和卫生计生行政主管部门参与验收"
theorem rule_6b8c23510926_37 (f : Key → Fact) :
    evaluate check_6b8c23510926_37 f = .opposed ↔ Opposed check_6b8c23510926_37 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第五十三条（节选）　供水水源发生突发性污染时，环境保护行政主管部门应当立即向城市供水主管部门和供水单位通报水源水质监测数据。
阶段义务
-/
def check_6b8c23510926_53 : Clause := .duty "供水水源发生突发性污染时" "环境保护行政主管部门" "立即向城市供水主管部门和供水单位通报水源水质监测数据"
theorem rule_6b8c23510926_53 (f : Key → Fact) :
    evaluate check_6b8c23510926_53 f = .opposed ↔ Opposed check_6b8c23510926_53 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第五十四条（节选）　采取供水应急措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_6b8c23510926_54 : Clause := .duty "采取供水应急措施时" "" "优先保障居民生活用水"
theorem rule_6b8c23510926_54 (f : Key → Fact) :
    evaluate check_6b8c23510926_54 f = .opposed ↔ Opposed check_6b8c23510926_54 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第二十一条（节选）　居住区绿地（居住用地附属绿地）验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_0e413a032353_21 : Clause := .duty "居住区绿地（居住用地附属绿地）验收合格后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_0e413a032353_21 (f : Key → Fact) :
    evaluate check_0e413a032353_21 f = .opposed ↔ Opposed check_0e413a032353_21 f :=
  opposed_iff _ _
example : probes check_0e413a032353_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十五条（节选）　养护维修作业完成后，应当及时清理现场。
阶段义务
-/
def check_8af34adee6d2_35 : Clause := .duty "养护维修作业完成后" "" "及时清理现场"
theorem rule_8af34adee6d2_35 (f : Key → Fact) :
    evaluate check_8af34adee6d2_35 f = .opposed ↔ Opposed check_8af34adee6d2_35 f :=
  opposed_iff _ _
example : probes check_8af34adee6d2_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第十一条（节选）　在编制过程中，应当通过座谈会、论证会等方式广泛听取相关单位和公众的意见。
阶段义务
-/
def check_f15c3b689913_11 : Clause := .duty "在编制过程中" "" "通过座谈会、论证会等方式广泛听取相关单位和公众的意见"
theorem rule_f15c3b689913_11 (f : Key → Fact) :
    evaluate check_f15c3b689913_11 f = .opposed ↔ Opposed check_f15c3b689913_11 f :=
  opposed_iff _ _
example : probes check_f15c3b689913_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第六十一条（节选）　市、县级人民政府启动重污染天气应急预案后，大气污染物排放重点企业应当及时启动重污染天气应急响应操作方案。
阶段义务
-/
def check_685506ab50f3_61 : Clause := .duty "市、县级人民政府启动重污染天气应急预案后" "大气污染物排放重点企业" "及时启动重污染天气应急响应操作方案"
theorem rule_685506ab50f3_61 (f : Key → Fact) :
    evaluate check_685506ab50f3_61 f = .opposed ↔ Opposed check_685506ab50f3_61 f :=
  opposed_iff _ _
example : probes check_685506ab50f3_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十五条（节选）　确因工作需要调动时，应当事先书面征得本级工会委员会及上一级工会同意。
阶段义务
-/
def check_43637c5b48e4_15 : Clause := .duty "确因工作需要调动时" "" "事先书面征得本级工会委员会及上一级工会同意"
theorem rule_43637c5b48e4_15 (f : Key → Fact) :
    evaluate check_43637c5b48e4_15 f = .opposed ↔ Opposed check_43637c5b48e4_15 f :=
  opposed_iff _ _
example : probes check_43637c5b48e4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十九条（节选）　涉河建设项目施工及活动开展时，市、县级水行政主管部门应当进行监督检查。
阶段义务
-/
def check_9f9076951686_29 : Clause := .duty "涉河建设项目施工及活动开展时" "市、县级水行政主管部门" "进行监督检查"
theorem rule_9f9076951686_29 (f : Key → Fact) :
    evaluate check_9f9076951686_29 f = .opposed ↔ Opposed check_9f9076951686_29 f :=
  opposed_iff _ _
example : probes check_9f9076951686_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十二条（节选）　未经许可，任何单位和个人不得从事河道采砂活动。
批准或同意等前提
-/
def check_9f9076951686_32 : Clause := .ban "未经许可" "任何单位和个人" "从事河道采砂活动"
theorem rule_9f9076951686_32 (f : Key → Fact) :
    evaluate check_9f9076951686_32 f = .opposed ↔ Opposed check_9f9076951686_32 f :=
  opposed_iff _ _
example : probes check_9f9076951686_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第九条（节选）　建设单位向城市建设档案机构移交地下管线工程档案时，应当同步移交窨井盖的设置地点、数量、规格、分布等档案资料。
阶段义务
-/
def check_3ebe4c897f91_9 : Clause := .duty "建设单位向城市建设档案机构移交地下管线工程档案时" "" "同步移交窨井盖的设置地点、数量、规格、分布等档案资料"
theorem rule_3ebe4c897f91_9 (f : Key → Fact) :
    evaluate check_3ebe4c897f91_9 f = .opposed ↔ Opposed check_3ebe4c897f91_9 f :=
  opposed_iff _ _
example : probes check_3ebe4c897f91_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第十二条（节选）　设计单位在绿色建筑专项设计交底时，应当就绿色建筑设计专篇和绿色建筑要求向施工单位作出详细说明。
阶段义务
-/
def check_28825b784aff_12 : Clause := .duty "设计单位在绿色建筑专项设计交底时" "" "就绿色建筑设计专篇和绿色建筑要求向施工单位作出详细说明"
theorem rule_28825b784aff_12 (f : Key → Fact) :
    evaluate check_28825b784aff_12 f = .opposed ↔ Opposed check_28825b784aff_12 f :=
  opposed_iff _ _
example : probes check_28825b784aff_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十四条（节选）　轨道交通建设工程完工后，应当按照国家规定进行验收、不载客试运行和初期运营。
阶段义务
-/
def check_a4c2352d23d0_24 : Clause := .duty "轨道交通建设工程完工后" "" "按照国家规定进行验收、不载客试运行和初期运营"
theorem rule_a4c2352d23d0_24 (f : Key → Fact) :
    evaluate check_a4c2352d23d0_24 f = .opposed ↔ Opposed check_a4c2352d23d0_24 f :=
  opposed_iff _ _
example : probes check_a4c2352d23d0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
