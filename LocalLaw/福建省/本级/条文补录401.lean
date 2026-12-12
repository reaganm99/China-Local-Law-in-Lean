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

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十七条（节选）　经法定程序拆除或者改变居家养老服务设施用途的，建设单位应当按照不少于原建筑面积标准优先原地重建或者就近建设、配置。
条件义务
-/
def check_d74f3835b931_17 : Clause := .duty "经法定程序拆除或者改变居家养老服务设施用途的" "建设单位" "按照不少于原建筑面积标准优先原地重建或者就近建设、配置"
theorem rule_d74f3835b931_17 (f : Key → Fact) :
    evaluate check_d74f3835b931_17 f = .opposed ↔ Opposed check_d74f3835b931_17 f :=
  opposed_iff _ _
example : probes check_d74f3835b931_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十六条（节选）　市、县（市、区）民政、自然资源与规划等主管部门应当及时对居家养老服务设施的配置及利用状况进行监督检查，并将监督检查结果向社会公开。
并列义务
-/
def check_d74f3835b931_36 : Clause := .both "市、县（市、区）民政、自然资源与规划等主管部门" "及时对居家养老服务设施的配置及利用状况进行监督检查" "将监督检查结果向社会公开"
theorem rule_d74f3835b931_36 (f : Key → Fact) :
    evaluate check_d74f3835b931_36 f = .opposed ↔ Opposed check_d74f3835b931_36 f :=
  opposed_iff _ _
example : probes check_d74f3835b931_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十二条（节选）　县级人民政府文物行政主管部门应当监督修缮全过程，并将修缮及经费使用情况向省人民政府文物行政主管部门报告。
并列义务
-/
def check_1a48c0d79d73_22 : Clause := .both "县级人民政府文物行政主管部门" "监督修缮全过程" "将修缮及经费使用情况向省人民政府文物行政主管部门报告"
theorem rule_1a48c0d79d73_22 (f : Key → Fact) :
    evaluate check_1a48c0d79d73_22 f = .opposed ↔ Opposed check_1a48c0d79d73_22 f :=
  opposed_iff _ _
example : probes check_1a48c0d79d73_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十一条（节选）　学校确需撤并的，县级人民政府应当严格遵循征求意见、制定方案、组织论证、社会公示、申报审批等程序。
条件义务
-/
def check_6d460a97e7f6_21 : Clause := .duty "学校确需撤并的" "县级人民政府" "严格遵循征求意见、制定方案、组织论证、社会公示、申报审批等程序"
theorem rule_6d460a97e7f6_21 (f : Key → Fact) :
    evaluate check_6d460a97e7f6_21 f = .opposed ↔ Opposed check_6d460a97e7f6_21 f :=
  opposed_iff _ _
example : probes check_6d460a97e7f6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十二条（节选）　采用新技术、新材料、新工艺、新设备的，应当予以论证并经建设单位同意。
条件义务
-/
def check_88fe87251209_22 : Clause := .duty "采用新技术、新材料、新工艺、新设备的" "" "予以论证并经建设单位同意"
theorem rule_88fe87251209_22 (f : Key → Fact) :
    evaluate check_88fe87251209_22 f = .opposed ↔ Opposed check_88fe87251209_22 f :=
  opposed_iff _ _
example : probes check_88fe87251209_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三十六条（节选）　试验检测人员应当严格按照标准、规范和规程要求独立开展试验检测工作，并对其出具的试验检测数据和报告的合法性、真实性、准确性负责。
并列义务
-/
def check_88fe87251209_36 : Clause := .both "试验检测人员" "严格按照标准、规范和规程要求独立开展试验检测工作" "对其出具的试验检测数据和报告的合法性、真实性、准确性负责"
theorem rule_88fe87251209_36 (f : Key → Fact) :
    evaluate check_88fe87251209_36 f = .opposed ↔ Opposed check_88fe87251209_36 f :=
  opposed_iff _ _
example : probes check_88fe87251209_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十一条（节选）　人力资源服务机构在业务活动中收集用人单位信息的，不得泄露或者违法使用所知悉的商业秘密。
条件禁止
-/
def check_863a85107256_31 : Clause := .ban "人力资源服务机构在业务活动中收集用人单位信息的" "" "泄露或者违法使用所知悉的商业秘密"
theorem rule_863a85107256_31 (f : Key → Fact) :
    evaluate check_863a85107256_31 f = .opposed ↔ Opposed check_863a85107256_31 f :=
  opposed_iff _ _
example : probes check_863a85107256_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十七条（节选）　作业时间、作业区域等作业事项发生变化的，作业地的气象主管机构应当根据具体情况重新进行公告。
条件义务
-/
def check_a6343aa00a7a_17 : Clause := .duty "作业时间、作业区域等作业事项发生变化的" "作业地的气象主管机构" "根据具体情况重新进行公告"
theorem rule_a6343aa00a7a_17 (f : Key → Fact) :
    evaluate check_a6343aa00a7a_17 f = .opposed ↔ Opposed check_a6343aa00a7a_17 f :=
  opposed_iff _ _
example : probes check_a6343aa00a7a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第十二条（节选）　代表通过信息化系统提交建议、批评和意见的，应当同时提交与电子文档内容一致的纸质件。
条件义务
-/
def check_99fcf72dac5d_12 : Clause := .duty "代表通过信息化系统提交建议、批评和意见的" "" "同时提交与电子文档内容一致的纸质件"
theorem rule_99fcf72dac5d_12 (f : Key → Fact) :
    evaluate check_99fcf72dac5d_12 f = .opposed ↔ Opposed check_99fcf72dac5d_12 f :=
  opposed_iff _ _
example : probes check_99fcf72dac5d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十三条（节选）　承办单位对代表要求当面反映情况的，应当及时安排接待。
条件义务
-/
def check_99fcf72dac5d_23 : Clause := .duty "承办单位对代表要求当面反映情况的" "" "及时安排接待"
theorem rule_99fcf72dac5d_23 (f : Key → Fact) :
    evaluate check_99fcf72dac5d_23 f = .opposed ↔ Opposed check_99fcf72dac5d_23 f :=
  opposed_iff _ _
example : probes check_99fcf72dac5d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十四条（节选）　代表建议、批评和意见由两个以上单位分别办理的，承办单位应当依照各自职责分别办理并答复代表。
条件义务
-/
def check_99fcf72dac5d_24 : Clause := .duty "代表建议、批评和意见由两个以上单位分别办理的" "承办单位" "依照各自职责分别办理并答复代表"
theorem rule_99fcf72dac5d_24 (f : Key → Fact) :
    evaluate check_99fcf72dac5d_24 f = .opposed ↔ Opposed check_99fcf72dac5d_24 f :=
  opposed_iff _ _
example : probes check_99fcf72dac5d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a8dc95d80edd_18 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a8dc95d80edd_18 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_18 f = .opposed ↔ Opposed check_a8dc95d80edd_18 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十九条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_a8dc95d80edd_29 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_a8dc95d80edd_29 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_29 f = .opposed ↔ Opposed check_a8dc95d80edd_29 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十四条（节选）　设区的市的人民代表大会常务委员会对经批准的地方性法规进行解释的，应当在地方性法规解释通过后报送省人民代表大会常务委员会批准。
条件义务
-/
def check_a8dc95d80edd_34 : Clause := .duty "设区的市的人民代表大会常务委员会对经批准的地方性法规进行解释的" "" "在地方性法规解释通过后报送省人民代表大会常务委员会批准"
theorem rule_a8dc95d80edd_34 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_34 f = .opposed ↔ Opposed check_a8dc95d80edd_34 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十八条（节选）　常务委员会审查认为报请批准的设区的市的地方性法规同宪法、法律、行政法规和省级地方性法规相抵触的，应当作出不批准的决定。
条件义务
-/
def check_a8dc95d80edd_38 : Clause := .duty "常务委员会审查认为报请批准的设区的市的地方性法规同宪法、法律、行政法规和省级地方性法规相抵触的" "" "作出不批准的决定"
theorem rule_a8dc95d80edd_38 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_38 f = .opposed ↔ Opposed check_a8dc95d80edd_38 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十三条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_a8dc95d80edd_53 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_a8dc95d80edd_53 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_53 f = .opposed ↔ Opposed check_a8dc95d80edd_53 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十八条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_a8dc95d80edd_58 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_a8dc95d80edd_58 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_58 f = .opposed ↔ Opposed check_a8dc95d80edd_58 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_a8dc95d80edd_61 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_a8dc95d80edd_61 (f : Key → Fact) :
    evaluate check_a8dc95d80edd_61 f = .opposed ↔ Opposed check_a8dc95d80edd_61 f :=
  opposed_iff _ _
example : probes check_a8dc95d80edd_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十五条（节选）　由主任会议提名的，应当确定一名主任会议成员作提请说明。
条件义务
-/
def check_810702b3ed5d_15 : Clause := .duty "由主任会议提名的" "" "确定一名主任会议成员作提请说明"
theorem rule_810702b3ed5d_15 (f : Key → Fact) :
    evaluate check_810702b3ed5d_15 f = .opposed ↔ Opposed check_810702b3ed5d_15 f :=
  opposed_iff _ _
example : probes check_810702b3ed5d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第七条（节选）　被检查单位不属于本级人民政府管理的，应当向其上级主管部门通报。
条件义务
-/
def check_7567bd1001b7_7 : Clause := .duty "被检查单位不属于本级人民政府管理的" "" "向其上级主管部门通报"
theorem rule_7567bd1001b7_7 (f : Key → Fact) :
    evaluate check_7567bd1001b7_7 f = .opposed ↔ Opposed check_7567bd1001b7_7 f :=
  opposed_iff _ _
example : probes check_7567bd1001b7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十三条（节选）　常委会组成人员因健康或其他特殊原因不能出席常委会会议的，应当提前通过常委会办公厅书面向常委会请假。
条件义务
-/
def check_fca926bf7974_13 : Clause := .duty "常委会组成人员因健康或其他特殊原因不能出席常委会会议的" "" "提前通过常委会办公厅书面向常委会请假"
theorem rule_fca926bf7974_13 (f : Key → Fact) :
    evaluate check_fca926bf7974_13 f = .opposed ↔ Opposed check_fca926bf7974_13 f :=
  opposed_iff _ _
example : probes check_fca926bf7974_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十四条（节选）　常委会组成人员因事离开本省时间超过一个月的，应当提前书面告知常委会办公厅。
条件义务
-/
def check_fca926bf7974_14 : Clause := .duty "常委会组成人员因事离开本省时间超过一个月的" "" "提前书面告知常委会办公厅"
theorem rule_fca926bf7974_14 (f : Key → Fact) :
    evaluate check_fca926bf7974_14 f = .opposed ↔ Opposed check_fca926bf7974_14 f :=
  opposed_iff _ _
example : probes check_fca926bf7974_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_4a0f2003a56d_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_4a0f2003a56d_19 (f : Key → Fact) :
    evaluate check_4a0f2003a56d_19 f = .opposed ↔ Opposed check_4a0f2003a56d_19 f :=
  opposed_iff _ _
example : probes check_4a0f2003a56d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十四条（节选）　在专门委员会会议上答复的，专门委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_4a0f2003a56d_44 : Clause := .duty "在专门委员会会议上答复的" "专门委员会" "向常务委员会或者主任会议提出报告"
theorem rule_4a0f2003a56d_44 (f : Key → Fact) :
    evaluate check_4a0f2003a56d_44 f = .opposed ↔ Opposed check_4a0f2003a56d_44 f :=
  opposed_iff _ _
example : probes check_4a0f2003a56d_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第七条（节选）　常务委员会、省人民政府、省高级人民法院、省人民检察院应当征求代表对拟提请会议审议的工作报告稿的意见，并在会议举行前将工作报告印发代表。
并列义务
-/
def check_5c39907991c8_7 : Clause := .both "常务委员会、省人民政府、省高级人民法院、省人民检察院" "征求代表对拟提请会议审议的工作报告稿的意见" "在会议举行前将工作报告印发代表"
theorem rule_5c39907991c8_7 (f : Key → Fact) :
    evaluate check_5c39907991c8_7 f = .opposed ↔ Opposed check_5c39907991c8_7 f :=
  opposed_iff _ _
example : probes check_5c39907991c8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十八条（节选）　行政机关依法对企业产品进行检验、检测需要抽取样品的，应当付费。
条件义务
-/
def check_88be323fca16_18 : Clause := .duty "行政机关依法对企业产品进行检验、检测需要抽取样品的" "" "付费"
theorem rule_88be323fca16_18 (f : Key → Fact) :
    evaluate check_88be323fca16_18 f = .opposed ↔ Opposed check_88be323fca16_18 f :=
  opposed_iff _ _
example : probes check_88be323fca16_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十一条（节选）　国家机关、事业单位从中小企业采购货物、工程、服务的，应当按照法律、行政法规规定期限支付款项。
条件义务
-/
def check_88be323fca16_31 : Clause := .duty "国家机关、事业单位从中小企业采购货物、工程、服务的" "" "按照法律、行政法规规定期限支付款项"
theorem rule_88be323fca16_31 (f : Key → Fact) :
    evaluate check_88be323fca16_31 f = .opposed ↔ Opposed check_88be323fca16_31 f :=
  opposed_iff _ _
example : probes check_88be323fca16_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十三条（节选）　因虚假、失实报道或者发布、传播虚假信息、误导性信息致使企业或者企业经营管理者合法权益受到损害的，应当依法承担法律责任。
条件义务
-/
def check_88be323fca16_33 : Clause := .duty "因虚假、失实报道或者发布、传播虚假信息、误导性信息致使企业或者企业经营管理者合法权益受到损害的" "" "依法承担法律责任"
theorem rule_88be323fca16_33 (f : Key → Fact) :
    evaluate check_88be323fca16_33 f = .opposed ↔ Opposed check_88be323fca16_33 f :=
  opposed_iff _ _
example : probes check_88be323fca16_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第七条（节选）　企业工会负责人或者参与集体协商谈判的职工代表劳动合同期限未满的，企业不得解除劳动合同。
条件禁止
-/
def check_f623fb229e98_7 : Clause := .ban "企业工会负责人或者参与集体协商谈判的职工代表劳动合同期限未满的" "企业" "解除劳动合同"
theorem rule_f623fb229e98_7 (f : Key → Fact) :
    evaluate check_f623fb229e98_7 f = .opposed ↔ Opposed check_f623fb229e98_7 f :=
  opposed_iff _ _
example : probes check_f623fb229e98_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第六条（节选）　地方总工会、地方产业工会及代表企业方面的组织应当帮助、指导集体合同的签订和履行，并依法进行监督。
并列义务
-/
def check_4f4d54f4ee91_6 : Clause := .both "地方总工会、地方产业工会及代表企业方面的组织" "帮助、指导集体合同的签订和履行" "依法进行监督"
theorem rule_4f4d54f4ee91_6 (f : Key → Fact) :
    evaluate check_4f4d54f4ee91_6 f = .opposed ↔ Opposed check_4f4d54f4ee91_6 f :=
  opposed_iff _ _
example : probes check_4f4d54f4ee91_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十二条（节选）　一方不履行集体合同或者履行集体合同不符合约定的，应当承担相应的违约责任。
条件义务
-/
def check_4f4d54f4ee91_32 : Clause := .duty "一方不履行集体合同或者履行集体合同不符合约定的" "" "承担相应的违约责任"
theorem rule_4f4d54f4ee91_32 (f : Key → Fact) :
    evaluate check_4f4d54f4ee91_32 f = .opposed ↔ Opposed check_4f4d54f4ee91_32 f :=
  opposed_iff _ _
example : probes check_4f4d54f4ee91_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十七条（节选）　县级以上地方人民政府及其有关部门应当推广以金融机构保函替代现金缴纳涉企保证金，并在相关规范和办事指南中予以明确。
并列义务
-/
def check_4cd3ec951b68_17 : Clause := .both "县级以上地方人民政府及其有关部门" "推广以金融机构保函替代现金缴纳涉企保证金" "在相关规范和办事指南中予以明确"
theorem rule_4cd3ec951b68_17 (f : Key → Fact) :
    evaluate check_4cd3ec951b68_17 f = .opposed ↔ Opposed check_4cd3ec951b68_17 f :=
  opposed_iff _ _
example : probes check_4cd3ec951b68_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十八条（节选）　保护责任人不具备维护和修缮能力的，设区的市、县（市、区）人民政府应当根据需要给予统筹解决。
条件义务
-/
def check_541ff0189d65_18 : Clause := .duty "保护责任人不具备维护和修缮能力的" "设区的市、县（市、区）人民政府" "根据需要给予统筹解决"
theorem rule_541ff0189d65_18 (f : Key → Fact) :
    evaluate check_541ff0189d65_18 f = .opposed ↔ Opposed check_541ff0189d65_18 f :=
  opposed_iff _ _
example : probes check_541ff0189d65_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第七条（节选）　体育经营活动使用特种设备的，应当符合有关法律、法规规定。
条件义务
-/
def check_a3a2749317dd_7 : Clause := .duty "体育经营活动使用特种设备的" "" "符合有关法律、法规规定"
theorem rule_a3a2749317dd_7 (f : Key → Fact) :
    evaluate check_a3a2749317dd_7 f = .opposed ↔ Opposed check_a3a2749317dd_7 f :=
  opposed_iff _ _
example : probes check_a3a2749317dd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十四条（节选）　属于政府定价和指导价项目的，应当依照有关法律、法规规定执行。
条件义务
-/
def check_a3a2749317dd_14 : Clause := .duty "属于政府定价和指导价项目的" "" "依照有关法律、法规规定执行"
theorem rule_a3a2749317dd_14 (f : Key → Fact) :
    evaluate check_a3a2749317dd_14 f = .opposed ↔ Opposed check_a3a2749317dd_14 f :=
  opposed_iff _ _
example : probes check_a3a2749317dd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十九条（节选）　对中小企业申请境内外发明专利的，县级以上地方人民政府及有关行政管理部门应当按照有关规定给予资金支持。
条件义务
-/
def check_26a4d8af53d9_29 : Clause := .duty "对中小企业申请境内外发明专利的" "县级以上地方人民政府及有关行政管理部门" "按照有关规定给予资金支持"
theorem rule_26a4d8af53d9_29 (f : Key → Fact) :
    evaluate check_26a4d8af53d9_29 f = .opposed ↔ Opposed check_26a4d8af53d9_29 f :=
  opposed_iff _ _
example : probes check_26a4d8af53d9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十六条（节选）　未经公平竞争审查的，不得出台涉及经营者经济活动的政策措施。
条件禁止
-/
def check_189e56389d61_26 : Clause := .ban "未经公平竞争审查的" "" "出台涉及经营者经济活动的政策措施"
theorem rule_189e56389d61_26 (f : Key → Fact) :
    evaluate check_189e56389d61_26 f = .opposed ↔ Opposed check_189e56389d61_26 f :=
  opposed_iff _ _
example : probes check_189e56389d61_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十二条（节选）　科技成果转化工作中涉及重大事项的，应当经领导班子集体研究决策。
条件义务
-/
def check_36b1793e431f_12 : Clause := .duty "科技成果转化工作中涉及重大事项的" "" "经领导班子集体研究决策"
theorem rule_36b1793e431f_12 (f : Key → Fact) :
    evaluate check_36b1793e431f_12 f = .opposed ↔ Opposed check_36b1793e431f_12 f :=
  opposed_iff _ _
example : probes check_36b1793e431f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第四条（节选）　省人民政府和茶叶主产区市、县（区）人民政府应当制定本行政区域茶产业发展规划，并将其纳入国民经济和社会发展规划。
并列义务
-/
def check_f3dcf22360fa_4 : Clause := .both "省人民政府和茶叶主产区市、县（区）人民政府" "制定本行政区域茶产业发展规划" "将其纳入国民经济和社会发展规划"
theorem rule_f3dcf22360fa_4 (f : Key → Fact) :
    evaluate check_f3dcf22360fa_4 f = .opposed ↔ Opposed check_f3dcf22360fa_4 f :=
  opposed_iff _ _
example : probes check_f3dcf22360fa_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十二条（节选）　依法将茶园的林权进行抵押的，原办理林权登记的县级以上地方人民政府不动产登记机构应当根据申请办理抵押登记。
条件义务
-/
def check_f3dcf22360fa_22 : Clause := .duty "依法将茶园的林权进行抵押的" "原办理林权登记的县级以上地方人民政府不动产登记机构" "根据申请办理抵押登记"
theorem rule_f3dcf22360fa_22 (f : Key → Fact) :
    evaluate check_f3dcf22360fa_22 f = .opposed ↔ Opposed check_f3dcf22360fa_22 f :=
  opposed_iff _ _
example : probes check_f3dcf22360fa_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十一条（节选）　县级以上地方人民政府市场监管及其他有关行政管理部门应当对茶叶交易场所、批发市场加强监督检查，并提供便捷、优质服务。
并列义务
-/
def check_f3dcf22360fa_31 : Clause := .both "县级以上地方人民政府市场监管及其他有关行政管理部门" "对茶叶交易场所、批发市场加强监督检查" "提供便捷、优质服务"
theorem rule_f3dcf22360fa_31 (f : Key → Fact) :
    evaluate check_f3dcf22360fa_31 f = .opposed ↔ Opposed check_f3dcf22360fa_31 f :=
  opposed_iff _ _
example : probes check_f3dcf22360fa_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第七条（节选）　社会组织、企业、个人对首台（套）技术装备专利提出加快审查申请且符合优先审查条件的，知识产权管理部门应当给予支持。
条件义务
-/
def check_adacbab48a8b_7 : Clause := .duty "社会组织、企业、个人对首台（套）技术装备专利提出加快审查申请且符合优先审查条件的" "知识产权管理部门" "给予支持"
theorem rule_adacbab48a8b_7 (f : Key → Fact) :
    evaluate check_adacbab48a8b_7 f = .opposed ↔ Opposed check_adacbab48a8b_7 f :=
  opposed_iff _ _
example : probes check_adacbab48a8b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第五十条（节选）　县级以上地方人民政府民政、体育主管部门应当定期对体育社会组织进行监督检查和评估，并将结果向社会公布。
并列义务
-/
def check_5c63d7728e3c_50 : Clause := .both "县级以上地方人民政府民政、体育主管部门" "定期对体育社会组织进行监督检查和评估" "将结果向社会公布"
theorem rule_5c63d7728e3c_50 (f : Key → Fact) :
    evaluate check_5c63d7728e3c_50 f = .opposed ↔ Opposed check_5c63d7728e3c_50 f :=
  opposed_iff _ _
example : probes check_5c63d7728e3c_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十四条（节选）　因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建。
条件义务
-/
def check_21e41f5ac9d3_14 : Clause := .duty "因城乡建设确需拆除公共文化设施或者改变其功能、用途的" "" "依照有关法律、行政法规的规定重建、改建"
theorem rule_21e41f5ac9d3_14 (f : Key → Fact) :
    evaluate check_21e41f5ac9d3_14 f = .opposed ↔ Opposed check_21e41f5ac9d3_14 f :=
  opposed_iff _ _
example : probes check_21e41f5ac9d3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十四条（节选）　公共文化设施开放或者提供培训服务等收取费用的，应当遵循公益性原则。
条件义务
-/
def check_21e41f5ac9d3_34 : Clause := .duty "公共文化设施开放或者提供培训服务等收取费用的" "" "遵循公益性原则"
theorem rule_21e41f5ac9d3_34 (f : Key → Fact) :
    evaluate check_21e41f5ac9d3_34 f = .opposed ↔ Opposed check_21e41f5ac9d3_34 f :=
  opposed_iff _ _
example : probes check_21e41f5ac9d3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十五条（节选）　延时开放的，应当依照《中华人民共和国劳动法》等有关法律的规定对有关工作人员支付工资报酬或者给予补休。
条件义务
-/
def check_21e41f5ac9d3_35 : Clause := .duty "延时开放的" "" "依照《中华人民共和国劳动法》等有关法律的规定对有关工作人员支付工资报酬或者给予补休"
theorem rule_21e41f5ac9d3_35 (f : Key → Fact) :
    evaluate check_21e41f5ac9d3_35 f = .opposed ↔ Opposed check_21e41f5ac9d3_35 f :=
  opposed_iff _ _
example : probes check_21e41f5ac9d3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第七条（节选）　凡损坏公路路产的，应当恢复原状或者按照损坏程度给予补偿。
条件义务
-/
def check_aafcd7199ffd_7 : Clause := .duty "凡损坏公路路产的" "" "恢复原状或者按照损坏程度给予补偿"
theorem rule_aafcd7199ffd_7 (f : Key → Fact) :
    evaluate check_aafcd7199ffd_7 f = .opposed ↔ Opposed check_aafcd7199ffd_7 f :=
  opposed_iff _ _
example : probes check_aafcd7199ffd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十条（节选）　污染公路的，应当及时清理或者承担清理费用。
条件义务
-/
def check_aafcd7199ffd_20 : Clause := .duty "污染公路的" "" "及时清理或者承担清理费用"
theorem rule_aafcd7199ffd_20 (f : Key → Fact) :
    evaluate check_aafcd7199ffd_20 f = .opposed ↔ Opposed check_aafcd7199ffd_20 f :=
  opposed_iff _ _
example : probes check_aafcd7199ffd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十五条（节选）　军用机场净空保护区域内已存在不超出机场净空标准的高大建筑物、构筑物或者其他设施的，县级以上地方人民政府应当督促有关单位设置飞行障碍标志、航空障碍灯并保证其正常工作。
条件义务
-/
def check_491f1fac0240_25 : Clause := .duty "军用机场净空保护区域内已存在不超出机场净空标准的高大建筑物、构筑物或者其他设施的" "县级以上地方人民政府" "督促有关单位设置飞行障碍标志、航空障碍灯并保证其正常工作"
theorem rule_491f1fac0240_25 (f : Key → Fact) :
    evaluate check_491f1fac0240_25 f = .opposed ↔ Opposed check_491f1fac0240_25 f :=
  opposed_iff _ _
example : probes check_491f1fac0240_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十九条（节选）　财政预算内每年对农业投入的增长幅度低于财政经常性收入的增长幅度或者农业投资达不到规定比例的，应当向同级人民代表大会及其常委会报告并说明理由。
条件义务
-/
def check_f9c95c2d7e41_29 : Clause := .duty "财政预算内每年对农业投入的增长幅度低于财政经常性收入的增长幅度或者农业投资达不到规定比例的" "" "向同级人民代表大会及其常委会报告并说明理由"
theorem rule_f9c95c2d7e41_29 (f : Key → Fact) :
    evaluate check_f9c95c2d7e41_29 f = .opposed ↔ Opposed check_f9c95c2d7e41_29 f :=
  opposed_iff _ _
example : probes check_f9c95c2d7e41_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第四条（节选）　县级以上地方各级人民政府应当把推进农业机械化纳入本地区国民经济和社会发展规划，并在政策和资金等方面扶持农业机械化事业的发展。
并列义务
-/
def check_258f51bbffcd_4 : Clause := .both "县级以上地方各级人民政府" "把推进农业机械化纳入本地区国民经济和社会发展规划" "在政策和资金等方面扶持农业机械化事业的发展"
theorem rule_258f51bbffcd_4 (f : Key → Fact) :
    evaluate check_258f51bbffcd_4 f = .opposed ↔ Opposed check_258f51bbffcd_4 f :=
  opposed_iff _ _
example : probes check_258f51bbffcd_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第九条（节选）　从事农业机械维修的，应当配备与维修业务相适应的仪器、设备以及具有农业机械维修职业技能的技术人员。
条件义务
-/
def check_258f51bbffcd_9 : Clause := .duty "从事农业机械维修的" "" "配备与维修业务相适应的仪器、设备以及具有农业机械维修职业技能的技术人员"
theorem rule_258f51bbffcd_9 (f : Key → Fact) :
    evaluate check_258f51bbffcd_9 f = .opposed ↔ Opposed check_258f51bbffcd_9 f :=
  opposed_iff _ _
example : probes check_258f51bbffcd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十三条（节选）　农业农村、海洋与渔业、林业主管部门发现农产品问题可能涉及环境污染或者生态破坏的，应当及时通报生态环境主管部门。
条件义务
-/
def check_7638779670e2_13 : Clause := .duty "农业农村、海洋与渔业、林业主管部门发现农产品问题可能涉及环境污染或者生态破坏的" "" "及时通报生态环境主管部门"
theorem rule_7638779670e2_13 (f : Key → Fact) :
    evaluate check_7638779670e2_13 f = .opposed ↔ Opposed check_7638779670e2_13 f :=
  opposed_iff _ _
example : probes check_7638779670e2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十四条（节选）　接到报告的部门应当立即进行调查处理，并及时报告本级人民政府。
并列义务
-/
def check_7638779670e2_14 : Clause := .both "接到报告的部门" "立即进行调查处理" "及时报告本级人民政府"
theorem rule_7638779670e2_14 (f : Key → Fact) :
    evaluate check_7638779670e2_14 f = .opposed ↔ Opposed check_7638779670e2_14 f :=
  opposed_iff _ _
example : probes check_7638779670e2_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第九条（节选）　未经依法登记的，不得以农民专业合作社的名义从事生产经营活动。
条件禁止
-/
def check_a8884e08eb54_9 : Clause := .ban "未经依法登记的" "" "以农民专业合作社的名义从事生产经营活动"
theorem rule_a8884e08eb54_9 (f : Key → Fact) :
    evaluate check_a8884e08eb54_9 f = .opposed ↔ Opposed check_a8884e08eb54_9 f :=
  opposed_iff _ _
example : probes check_a8884e08eb54_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十一条（节选）　单位或者个人提出华侨历史文化遗存申报的，县（市、区）人民政府华侨历史文化遗存管理部门应当按照职责开展调查。
条件义务
-/
def check_b7c73e090ffa_11 : Clause := .duty "单位或者个人提出华侨历史文化遗存申报的" "县（市、区）人民政府华侨历史文化遗存管理部门" "按照职责开展调查"
theorem rule_b7c73e090ffa_11 (f : Key → Fact) :
    evaluate check_b7c73e090ffa_11 f = .opposed ↔ Opposed check_b7c73e090ffa_11 f :=
  opposed_iff _ _
example : probes check_b7c73e090ffa_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十三条（节选）　不可移动的华侨历史文化遗存保护范围涉及空间保护利用要求的，应当纳入国土空间规划。
条件义务
-/
def check_b7c73e090ffa_23 : Clause := .duty "不可移动的华侨历史文化遗存保护范围涉及空间保护利用要求的" "" "纳入国土空间规划"
theorem rule_b7c73e090ffa_23 (f : Key → Fact) :
    evaluate check_b7c73e090ffa_23 f = .opposed ↔ Opposed check_b7c73e090ffa_23 f :=
  opposed_iff _ _
example : probes check_b7c73e090ffa_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第八条（节选）　华侨捐赠财产需要办理有关入境手续的，县级以上地方人民政府负责侨务工作的机构应当为捐赠人提供帮助。
条件义务
-/
def check_6549541c9c36_8 : Clause := .duty "华侨捐赠财产需要办理有关入境手续的" "县级以上地方人民政府负责侨务工作的机构" "为捐赠人提供帮助"
theorem rule_6549541c9c36_8 (f : Key → Fact) :
    evaluate check_6549541c9c36_8 f = .opposed ↔ Opposed check_6549541c9c36_8 f :=
  opposed_iff _ _
example : probes check_6549541c9c36_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十六条（节选）　华侨子女在本省参加高考的，教育等部门应当按照国家和本省有关规定办理。
条件义务
-/
def check_adcfa1acd905_16 : Clause := .duty "华侨子女在本省参加高考的" "教育等部门" "按照国家和本省有关规定办理"
theorem rule_adcfa1acd905_16 (f : Key → Fact) :
    evaluate check_adcfa1acd905_16 f = .opposed ↔ Opposed check_adcfa1acd905_16 f :=
  opposed_iff _ _
example : probes check_adcfa1acd905_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十二条（节选）　华侨房屋符合法律、法规和本省有关规定的，不动产登记机构应当依法登记发证。
条件义务
-/
def check_adcfa1acd905_22 : Clause := .duty "华侨房屋符合法律、法规和本省有关规定的" "不动产登记机构" "依法登记发证"
theorem rule_adcfa1acd905_22 (f : Key → Fact) :
    evaluate check_adcfa1acd905_22 f = .opposed ↔ Opposed check_adcfa1acd905_22 f :=
  opposed_iff _ _
example : probes check_adcfa1acd905_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十二条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经城市、县人民政府城乡规划（建设）主管部门会同同级文化（文物）主管部门批准。
条件义务
-/
def check_87beb5c038b7_42 : Clause := .duty "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的" "" "经城市、县人民政府城乡规划（建设）主管部门会同同级文化（文物）主管部门批准"
theorem rule_87beb5c038b7_42 (f : Key → Fact) :
    evaluate check_87beb5c038b7_42 f = .opposed ↔ Opposed check_87beb5c038b7_42 f :=
  opposed_iff _ _
example : probes check_87beb5c038b7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第四十七条（节选）　定期检查和跟踪监测中发现存在未及时组织编制保护规划、违反保护规划开发建设、对传统格局以及历史建筑保护不力等问题的，省人民政府住房和城乡建设主管部门应当会同同级文化（文物）等主管部门及时向所在地城市、县人民政府提出整改意见。
条件义务
-/
def check_87beb5c038b7_47 : Clause := .duty "定期检查和跟踪监测中发现存在未及时组织编制保护规划、违反保护规划开发建设、对传统格局以及历史建筑保护不力等问题的" "省人民政府住房和城乡建设主管部门" "会同同级文化（文物）等主管部门及时向所在地城市、县人民政府提出整改意见"
theorem rule_87beb5c038b7_47 (f : Key → Fact) :
    evaluate check_87beb5c038b7_47 f = .opposed ↔ Opposed check_87beb5c038b7_47 f :=
  opposed_iff _ _
example : probes check_87beb5c038b7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第九条（节选）　选举委员会的组成人员为正式代表候选人的，应当向县级人民代表大会常务委员会书面提出辞去选举委员会的职务。
条件义务
-/
def check_27c48bbf3fdd_9 : Clause := .duty "选举委员会的组成人员为正式代表候选人的" "" "向县级人民代表大会常务委员会书面提出辞去选举委员会的职务"
theorem rule_27c48bbf3fdd_9 (f : Key → Fact) :
    evaluate check_27c48bbf3fdd_9 f = .opposed ↔ Opposed check_27c48bbf3fdd_9 f :=
  opposed_iff _ _
example : probes check_27c48bbf3fdd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十一条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_27c48bbf3fdd_31 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_27c48bbf3fdd_31 (f : Key → Fact) :
    evaluate check_27c48bbf3fdd_31 f = .opposed ↔ Opposed check_27c48bbf3fdd_31 f :=
  opposed_iff _ _
example : probes check_27c48bbf3fdd_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十九条（节选）　未及时调查处理的，应当依法追究相关人员的责任。
条件义务
-/
def check_27c48bbf3fdd_59 : Clause := .duty "未及时调查处理的" "" "依法追究相关人员的责任"
theorem rule_27c48bbf3fdd_59 (f : Key → Fact) :
    evaluate check_27c48bbf3fdd_59 f = .opposed ↔ Opposed check_27c48bbf3fdd_59 f :=
  opposed_iff _ _
example : probes check_27c48bbf3fdd_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十二条（节选）　国家安全机关对涉及国家安全事项的建设项目提出采取安全防范措施的，建设单位应当在建设时统一设计、施工。
条件义务
-/
def check_d97fede34703_32 : Clause := .duty "国家安全机关对涉及国家安全事项的建设项目提出采取安全防范措施的" "建设单位" "在建设时统一设计、施工"
theorem rule_d97fede34703_32 (f : Key → Fact) :
    evaluate check_d97fede34703_32 f = .opposed ↔ Opposed check_d97fede34703_32 f :=
  opposed_iff _ _
example : probes check_d97fede34703_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十五条（节选）　已办离港手续的，不得无故滞留。
条件禁止
-/
def check_bc1610477d42_15 : Clause := .ban "已办离港手续的" "" "无故滞留"
theorem rule_bc1610477d42_15 (f : Key → Fact) :
    evaluate check_bc1610477d42_15 f = .opposed ↔ Opposed check_bc1610477d42_15 f :=
  opposed_iff _ _
example : probes check_bc1610477d42_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第七条（节选）　主任会议决定不提请审议的，应当向人大常委会会议报告或者向提案人说明。
条件义务
-/
def check_08c489470381_7 : Clause := .duty "主任会议决定不提请审议的" "" "向人大常委会会议报告或者向提案人说明"
theorem rule_08c489470381_7 (f : Key → Fact) :
    evaluate check_08c489470381_7 f = .opposed ↔ Opposed check_08c489470381_7 f :=
  opposed_iff _ _
example : probes check_08c489470381_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十五条（节选）　法律规定的机关和社会组织对固体废物污染环境行为依法向人民法院提起生态环境公益诉讼的，负有固体废物污染环境防治监督管理职责的主管部门应当予以支持。
条件义务
-/
def check_6ab292aad60d_15 : Clause := .duty "法律规定的机关和社会组织对固体废物污染环境行为依法向人民法院提起生态环境公益诉讼的" "负有固体废物污染环境防治监督管理职责的主管部门" "予以支持"
theorem rule_6ab292aad60d_15 (f : Key → Fact) :
    evaluate check_6ab292aad60d_15 f = .opposed ↔ Opposed check_6ab292aad60d_15 f :=
  opposed_iff _ _
example : probes check_6ab292aad60d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十九条（节选）　含铅玻璃、印刷电路板、荧光粉、含汞灯管、油墨等废弃电器电子产品拆解产物属于危险废物的，应当交由持有相应类别危险废物经营许可证的单位处理。
条件义务
-/
def check_6ab292aad60d_49 : Clause := .duty "含铅玻璃、印刷电路板、荧光粉、含汞灯管、油墨等废弃电器电子产品拆解产物属于危险废物的" "" "交由持有相应类别危险废物经营许可证的单位处理"
theorem rule_6ab292aad60d_49 (f : Key → Fact) :
    evaluate check_6ab292aad60d_49 f = .opposed ↔ Opposed check_6ab292aad60d_49 f :=
  opposed_iff _ _
example : probes check_6ab292aad60d_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五十五条（节选）　省、设区的市人民政府应当建立健全以资源产出率、资源化再利用率为核心指标的固体废物循环利用指标体系，并与绿色发展指标体系、无废城市建设指标体系相衔接。
并列义务
-/
def check_6ab292aad60d_55 : Clause := .both "省、设区的市人民政府" "建立健全以资源产出率、资源化再利用率为核心指标的固体废物循环利用指标体系" "与绿色发展指标体系、无废城市建设指标体系相衔接"
theorem rule_6ab292aad60d_55 (f : Key → Fact) :
    evaluate check_6ab292aad60d_55 f = .opposed ↔ Opposed check_6ab292aad60d_55 f :=
  opposed_iff _ _
example : probes check_6ab292aad60d_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第十三条（节选）　因形势、任务、潜力、人员等情况发生变化确需调整修改的，应当按照原审批程序报批。
条件义务
-/
def check_d3a595e3c30e_13 : Clause := .duty "因形势、任务、潜力、人员等情况发生变化确需调整修改的" "" "按照原审批程序报批"
theorem rule_d3a595e3c30e_13 (f : Key → Fact) :
    evaluate check_d3a595e3c30e_13 f = .opposed ↔ Opposed check_d3a595e3c30e_13 f :=
  opposed_iff _ _
example : probes check_d3a595e3c30e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十条（节选）　调解达成协议的，应当制作调解书。
条件义务
-/
def check_e799d3fb3980_20 : Clause := .duty "调解达成协议的" "" "制作调解书"
theorem rule_e799d3fb3980_20 (f : Key → Fact) :
    evaluate check_e799d3fb3980_20 f = .opposed ↔ Opposed check_e799d3fb3980_20 f :=
  opposed_iff _ _
example : probes check_e799d3fb3980_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十二条（节选）　人民政府对土地权属争议作出处理决定的，应当制作处理决定书。
条件义务
-/
def check_e799d3fb3980_22 : Clause := .duty "人民政府对土地权属争议作出处理决定的" "" "制作处理决定书"
theorem rule_e799d3fb3980_22 (f : Key → Fact) :
    evaluate check_e799d3fb3980_22 f = .opposed ↔ Opposed check_e799d3fb3980_22 f :=
  opposed_iff _ _
example : probes check_e799d3fb3980_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第七条（节选）　使用或拥有两宗以上土地的，土地权利人应当按宗申请登记。
条件义务
-/
def check_2e6325da2d62_7 : Clause := .duty "使用或拥有两宗以上土地的" "土地权利人" "按宗申请登记"
theorem rule_2e6325da2d62_7 (f : Key → Fact) :
    evaluate check_2e6325da2d62_7 f = .opposed ↔ Opposed check_2e6325da2d62_7 f :=
  opposed_iff _ _
example : probes check_2e6325da2d62_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十条（节选）　因机构调整、企业兼并、分立等涉及土地权属变更的，应当提交机构调整、企业兼并、分立的批准文件和房地产价格评估报告书等文件。
条件义务
-/
def check_2e6325da2d62_30 : Clause := .duty "因机构调整、企业兼并、分立等涉及土地权属变更的" "" "提交机构调整、企业兼并、分立的批准文件和房地产价格评估报告书等文件"
theorem rule_2e6325da2d62_30 (f : Key → Fact) :
    evaluate check_2e6325da2d62_30 f = .opposed ↔ Opposed check_2e6325da2d62_30 f :=
  opposed_iff _ _
example : probes check_2e6325da2d62_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十二条（节选）　经国务院依法批准占用永久基本农田的，应当按照永久基本农田数量不减少、质量不降低、布局稳定的要求进行补划。
条件义务
-/
def check_a6764ba02342_12 : Clause := .duty "经国务院依法批准占用永久基本农田的" "" "按照永久基本农田数量不减少、质量不降低、布局稳定的要求进行补划"
theorem rule_a6764ba02342_12 (f : Key → Fact) :
    evaluate check_a6764ba02342_12 f = .opposed ↔ Opposed check_a6764ba02342_12 f :=
  opposed_iff _ _
example : probes check_a6764ba02342_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十五条（节选）　设施农业用地不再使用的，应当在一年内恢复种植条件。
条件义务
-/
def check_a6764ba02342_15 : Clause := .duty "设施农业用地不再使用的" "" "在一年内恢复种植条件"
theorem rule_a6764ba02342_15 (f : Key → Fact) :
    evaluate check_a6764ba02342_15 f = .opposed ↔ Opposed check_a6764ba02342_15 f :=
  opposed_iff _ _
example : probes check_a6764ba02342_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十七条（节选）　造成耕地闲置、荒芜的，不得领取关于耕地保护的补助、补贴。
条件禁止
-/
def check_a6764ba02342_17 : Clause := .ban "造成耕地闲置、荒芜的" "" "领取关于耕地保护的补助、补贴"
theorem rule_a6764ba02342_17 (f : Key → Fact) :
    evaluate check_a6764ba02342_17 f = .opposed ↔ Opposed check_a6764ba02342_17 f :=
  opposed_iff _ _
example : probes check_a6764ba02342_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十二条（节选）　被征地的农村集体经济组织成员过半数认为征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织召开听证会。
条件义务
-/
def check_a6764ba02342_22 : Clause := .duty "被征地的农村集体经济组织成员过半数认为征地补偿安置方案不符合法律、法规规定的" "设区的市、县（市、区）人民政府" "组织召开听证会"
theorem rule_a6764ba02342_22 (f : Key → Fact) :
    evaluate check_a6764ba02342_22 f = .opposed ↔ Opposed check_a6764ba02342_22 f :=
  opposed_iff _ _
example : probes check_a6764ba02342_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十四条（节选）　转运的污染土壤属于危险废物的，应当依照相关法律、法规和标准的要求进行处置。
条件义务
-/
def check_6460a94dc013_34 : Clause := .duty "转运的污染土壤属于危险废物的" "" "依照相关法律、法规和标准的要求进行处置"
theorem rule_6460a94dc013_34 (f : Key → Fact) :
    evaluate check_6460a94dc013_34 f = .opposed ↔ Opposed check_6460a94dc013_34 f :=
  opposed_iff _ _
example : probes check_6460a94dc013_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第十九条（节选）　供水单位应当使用符合国家和地方标准的净水剂、消毒剂等涉及饮用水卫生安全的产品，并按照卫生规范要求定期对供水设施进行清洗、消毒。
并列义务
-/
def check_0188c5294eeb_19 : Clause := .both "供水单位" "使用符合国家和地方标准的净水剂、消毒剂等涉及饮用水卫生安全的产品" "按照卫生规范要求定期对供水设施进行清洗、消毒"
theorem rule_0188c5294eeb_19 (f : Key → Fact) :
    evaluate check_0188c5294eeb_19 f = .opposed ↔ Opposed check_0188c5294eeb_19 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第二十九条（节选）　建筑物对水压的要求超过市政供水正常压力的，应当建设二次供水设施。
条件义务
-/
def check_0188c5294eeb_29 : Clause := .duty "建筑物对水压的要求超过市政供水正常压力的" "" "建设二次供水设施"
theorem rule_0188c5294eeb_29 (f : Key → Fact) :
    evaluate check_0188c5294eeb_29 f = .opposed ↔ Opposed check_0188c5294eeb_29 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十八条（节选）　移动公共消火栓的，应当向消防部门报备。
条件义务
-/
def check_0188c5294eeb_48 : Clause := .duty "移动公共消火栓的" "" "向消防部门报备"
theorem rule_0188c5294eeb_48 (f : Key → Fact) :
    evaluate check_0188c5294eeb_48 f = .opposed ↔ Opposed check_0188c5294eeb_48 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十二条（节选）　管理责任人发现收集、运输单位违反分类收集、运输要求的，应当向所在地的县（市、区）人民政府城乡生活垃圾监督管理部门报告。
条件义务
-/
def check_d29a035b8004_32 : Clause := .duty "管理责任人发现收集、运输单位违反分类收集、运输要求的" "" "向所在地的县（市、区）人民政府城乡生活垃圾监督管理部门报告"
theorem rule_d29a035b8004_32 (f : Key → Fact) :
    evaluate check_d29a035b8004_32 f = .opposed ↔ Opposed check_d29a035b8004_32 f :=
  opposed_iff _ _
example : probes check_d29a035b8004_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十六条（节选）　本省境内跨县级以上行政区域转移处理本地生活垃圾的，移出方所在地的人民政府应当与接收方所在地的人民政府协商一致。
条件义务
-/
def check_d29a035b8004_46 : Clause := .duty "本省境内跨县级以上行政区域转移处理本地生活垃圾的" "移出方所在地的人民政府" "与接收方所在地的人民政府协商一致"
theorem rule_d29a035b8004_46 (f : Key → Fact) :
    evaluate check_d29a035b8004_46 f = .opposed ↔ Opposed check_d29a035b8004_46 f :=
  opposed_iff _ _
example : probes check_d29a035b8004_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第八条（节选）　城市园林绿化规划确定为园林绿化用地的，任何单位和个人不得占用。
条件禁止
-/
def check_437065f75dd8_8 : Clause := .ban "城市园林绿化规划确定为园林绿化用地的" "任何单位和个人" "占用"
theorem rule_437065f75dd8_8 (f : Key → Fact) :
    evaluate check_437065f75dd8_8 f = .opposed ↔ Opposed check_437065f75dd8_8 f :=
  opposed_iff _ _
example : probes check_437065f75dd8_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十二条（节选）　登记部门认为房屋产权确认需要公告的，应当发布公告。
条件义务
-/
def check_ce545c71258e_12 : Clause := .duty "登记部门认为房屋产权确认需要公告的" "" "发布公告"
theorem rule_ce545c71258e_12 (f : Key → Fact) :
    evaluate check_ce545c71258e_12 f = .opposed ↔ Opposed check_ce545c71258e_12 f :=
  opposed_iff _ _
example : probes check_ce545c71258e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十二条（节选）　非农业建设破坏基本农田水利设施的，应当负责修复并赔偿损失。
条件义务
-/
def check_bd5961d96c6d_22 : Clause := .duty "非农业建设破坏基本农田水利设施的" "" "负责修复并赔偿损失"
theorem rule_bd5961d96c6d_22 (f : Key → Fact) :
    evaluate check_bd5961d96c6d_22 f = .opposed ↔ Opposed check_bd5961d96c6d_22 f :=
  opposed_iff _ _
example : probes check_bd5961d96c6d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十六条（节选）　由此给用地单位、被用地单位或者个人造成损失的，责任单位应当负责赔偿。
条件义务
-/
def check_bd5961d96c6d_26 : Clause := .duty "由此给用地单位、被用地单位或者个人造成损失的" "责任单位" "负责赔偿"
theorem rule_bd5961d96c6d_26 (f : Key → Fact) :
    evaluate check_bd5961d96c6d_26 f = .opposed ↔ Opposed check_bd5961d96c6d_26 f :=
  opposed_iff _ _
example : probes check_bd5961d96c6d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十条（节选）　企业确因生产需要延长劳动时间的，应当与工会协商。
条件义务
-/
def check_397580c0f0a6_10 : Clause := .duty "企业确因生产需要延长劳动时间的" "" "与工会协商"
theorem rule_397580c0f0a6_10 (f : Key → Fact) :
    evaluate check_397580c0f0a6_10 f = .opposed ↔ Opposed check_397580c0f0a6_10 f :=
  opposed_iff _ _
example : probes check_397580c0f0a6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十条（节选）　当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的，调解组织应当制作调解协议。
条件义务
-/
def check_9f21feb486e4_40 : Clause := .duty "当事人在人民调解、行政调解等调解过程中就全部或者部分争议事项达成协议的" "调解组织" "制作调解协议"
theorem rule_9f21feb486e4_40 (f : Key → Fact) :
    evaluate check_9f21feb486e4_40 f = .opposed ↔ Opposed check_9f21feb486e4_40 f :=
  opposed_iff _ _
example : probes check_9f21feb486e4_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十七条（节选）　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
并列义务
-/
def check_451fcd34a361_47 : Clause := .both "施工单位" "在施工工地设置硬质围挡" "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施"
theorem rule_451fcd34a361_47 (f : Key → Fact) :
    evaluate check_451fcd34a361_47 f = .opposed ↔ Opposed check_451fcd34a361_47 f :=
  opposed_iff _ _
example : probes check_451fcd34a361_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第十六条（节选）　办理领取失业保险金单证手续的，应当事先进行失业和求职登记。
条件义务
-/
def check_0bf2f3cfdc27_16 : Clause := .duty "办理领取失业保险金单证手续的" "" "事先进行失业和求职登记"
theorem rule_0bf2f3cfdc27_16 (f : Key → Fact) :
    evaluate check_0bf2f3cfdc27_16 f = .opposed ↔ Opposed check_0bf2f3cfdc27_16 f :=
  opposed_iff _ _
example : probes check_0bf2f3cfdc27_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第七条（节选）　单位或者个人举荐、行为人及其近亲属申请确认见义勇为的，应当自行为发生之日起二年内提出。
条件义务
-/
def check_0f8ef197873c_7 : Clause := .duty "单位或者个人举荐、行为人及其近亲属申请确认见义勇为的" "" "自行为发生之日起二年内提出"
theorem rule_0f8ef197873c_7 (f : Key → Fact) :
    evaluate check_0f8ef197873c_7 f = .opposed ↔ Opposed check_0f8ef197873c_7 f :=
  opposed_iff _ _
example : probes check_0f8ef197873c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十五条（节选）　见义勇为人员遭受人身伤害或者财产损失请求法律援助的，法律援助机构应当提供法律援助。
条件义务
-/
def check_0f8ef197873c_25 : Clause := .duty "见义勇为人员遭受人身伤害或者财产损失请求法律援助的" "法律援助机构" "提供法律援助"
theorem rule_0f8ef197873c_25 (f : Key → Fact) :
    evaluate check_0f8ef197873c_25 f = .opposed ↔ Opposed check_0f8ef197873c_25 f :=
  opposed_iff _ _
example : probes check_0f8ef197873c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十六条（节选）　见义勇为人员因见义勇为遭受人身伤亡或者财产损失的，受益人、受益单位应当依法给予适当补偿。
条件义务
-/
def check_0f8ef197873c_26 : Clause := .duty "见义勇为人员因见义勇为遭受人身伤亡或者财产损失的" "受益人、受益单位" "依法给予适当补偿"
theorem rule_0f8ef197873c_26 (f : Key → Fact) :
    evaluate check_0f8ef197873c_26 f = .opposed ↔ Opposed check_0f8ef197873c_26 f :=
  opposed_iff _ _
example : probes check_0f8ef197873c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十一条（节选）　符合法定条件的，人民法院应当作出人身安全保护令。
条件义务
-/
def check_6b6067f62677_51 : Clause := .duty "符合法定条件的" "人民法院" "作出人身安全保护令"
theorem rule_6b6067f62677_51 (f : Key → Fact) :
    evaluate check_6b6067f62677_51 f = .opposed ↔ Opposed check_6b6067f62677_51 f :=
  opposed_iff _ _
example : probes check_6b6067f62677_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十三条（节选）　学校委托其他单位组织学生集体活动的，应当落实双方安全管理责任。
条件义务
-/
def check_b5496b09eb24_43 : Clause := .duty "学校委托其他单位组织学生集体活动的" "" "落实双方安全管理责任"
theorem rule_b5496b09eb24_43 (f : Key → Fact) :
    evaluate check_b5496b09eb24_43 f = .opposed ↔ Opposed check_b5496b09eb24_43 f :=
  opposed_iff _ _
example : probes check_b5496b09eb24_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第二十六条（节选）　负有安全生产监督管理职责的部门应当对重大危险源监控异常情形进行提示、汇总和分析，并采取相应监管措施。
并列义务
-/
def check_9fd29a9da5cc_26 : Clause := .both "负有安全生产监督管理职责的部门" "对重大危险源监控异常情形进行提示、汇总和分析" "采取相应监管措施"
theorem rule_9fd29a9da5cc_26 (f : Key → Fact) :
    evaluate check_9fd29a9da5cc_26 f = .opposed ↔ Opposed check_9fd29a9da5cc_26 f :=
  opposed_iff _ _
example : probes check_9fd29a9da5cc_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十三条（节选）　协助事项属于被请求机关职权范围内的，被请求机关应当依法提供。
条件义务
-/
def check_9fd29a9da5cc_63 : Clause := .duty "协助事项属于被请求机关职权范围内的" "被请求机关" "依法提供"
theorem rule_9fd29a9da5cc_63 (f : Key → Fact) :
    evaluate check_9fd29a9da5cc_63 f = .opposed ↔ Opposed check_9fd29a9da5cc_63 f :=
  opposed_iff _ _
example : probes check_9fd29a9da5cc_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第十九条（节选）　受理的部门应当及时处理，并为检举人保密。
并列义务
-/
def check_f07590512103_19 : Clause := .both "受理的部门" "及时处理" "为检举人保密"
theorem rule_f07590512103_19 (f : Key → Fact) :
    evaluate check_f07590512103_19 f = .opposed ↔ Opposed check_f07590512103_19 f :=
  opposed_iff _ _
example : probes check_f07590512103_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十条（节选）　因健康等特殊原因不能参加统一组织和安排的代表履职活动的，应当请假。
条件义务
-/
def check_79188b42c64e_20 : Clause := .duty "因健康等特殊原因不能参加统一组织和安排的代表履职活动的" "" "请假"
theorem rule_79188b42c64e_20 (f : Key → Fact) :
    evaluate check_79188b42c64e_20 f = .opposed ↔ Opposed check_79188b42c64e_20 f :=
  opposed_iff _ _
example : probes check_79188b42c64e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第七条（节选）　委托签订的，应当出具委托人的书面委托书。
条件义务
-/
def check_7391ba17d580_7 : Clause := .duty "委托签订的" "" "出具委托人的书面委托书"
theorem rule_7391ba17d580_7 (f : Key → Fact) :
    evaluate check_7391ba17d580_7 f = .opposed ↔ Opposed check_7391ba17d580_7 f :=
  opposed_iff _ _
example : probes check_7391ba17d580_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三十二条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_9a3a72d2880f_32 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_9a3a72d2880f_32 (f : Key → Fact) :
    evaluate check_9a3a72d2880f_32 f = .opposed ↔ Opposed check_9a3a72d2880f_32 f :=
  opposed_iff _ _
example : probes check_9a3a72d2880f_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三十三条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_9a3a72d2880f_33 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_9a3a72d2880f_33 (f : Key → Fact) :
    evaluate check_9a3a72d2880f_33 f = .opposed ↔ Opposed check_9a3a72d2880f_33 f :=
  opposed_iff _ _
example : probes check_9a3a72d2880f_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第八条（节选）　台湾同胞以他人名义来闽投资的，应当与名义投资人订立书面协议。
条件义务
-/
def check_c72ec35c080a_8 : Clause := .duty "台湾同胞以他人名义来闽投资的" "" "与名义投资人订立书面协议"
theorem rule_c72ec35c080a_8 (f : Key → Fact) :
    evaluate check_c72ec35c080a_8 f = .opposed ↔ Opposed check_c72ec35c080a_8 f :=
  opposed_iff _ _
example : probes check_c72ec35c080a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十六条（节选）　报告人发生变更的，报告机关应当于常务委员会会议举行前及时报告常务委员会。
条件义务
-/
def check_0b08bedcdc43_16 : Clause := .duty "报告人发生变更的" "报告机关" "于常务委员会会议举行前及时报告常务委员会"
theorem rule_0b08bedcdc43_16 (f : Key → Fact) :
    evaluate check_0b08bedcdc43_16 f = .opposed ↔ Opposed check_0b08bedcdc43_16 f :=
  opposed_iff _ _
example : probes check_0b08bedcdc43_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十六条（节选）　经中期评估需要调整的，人民政府应当将规划纲要调整方案提请常务委员会审查和批准。
条件义务
-/
def check_0b08bedcdc43_26 : Clause := .duty "经中期评估需要调整的" "人民政府" "将规划纲要调整方案提请常务委员会审查和批准"
theorem rule_0b08bedcdc43_26 (f : Key → Fact) :
    evaluate check_0b08bedcdc43_26 f = .opposed ↔ Opposed check_0b08bedcdc43_26 f :=
  opposed_iff _ _
example : probes check_0b08bedcdc43_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第六十三条（节选）　经审查确属不当的，常务委员会应当予以变更或者撤销。
条件义务
-/
def check_0b08bedcdc43_63 : Clause := .duty "经审查确属不当的" "常务委员会" "予以变更或者撤销"
theorem rule_0b08bedcdc43_63 (f : Key → Fact) :
    evaluate check_0b08bedcdc43_63 f = .opposed ↔ Opposed check_0b08bedcdc43_63 f :=
  opposed_iff _ _
example : probes check_0b08bedcdc43_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十条（节选）　承担城乡规划编制的单位应当取得城乡规划编制资质证书，并在资质等级许可的范围内从事城乡规划编制工作。
并列义务
-/
def check_8bb9819fece5_20 : Clause := .both "承担城乡规划编制的单位" "取得城乡规划编制资质证书" "在资质等级许可的范围内从事城乡规划编制工作"
theorem rule_8bb9819fece5_20 (f : Key → Fact) :
    evaluate check_8bb9819fece5_20 f = .opposed ↔ Opposed check_8bb9819fece5_20 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十五条（节选）　与地面建设工程同步开发地下空间的，应当与地面建设工程一并办理规划许可手续。
条件义务
-/
def check_8bb9819fece5_25 : Clause := .duty "与地面建设工程同步开发地下空间的" "" "与地面建设工程一并办理规划许可手续"
theorem rule_8bb9819fece5_25 (f : Key → Fact) :
    evaluate check_8bb9819fece5_25 f = .opposed ↔ Opposed check_8bb9819fece5_25 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三十五条（节选）　变更用地性质、容积率的，城乡规划主管部门应当报请同级人民政府批准。
条件义务
-/
def check_8bb9819fece5_35 : Clause := .duty "变更用地性质、容积率的" "城乡规划主管部门" "报请同级人民政府批准"
theorem rule_8bb9819fece5_35 (f : Key → Fact) :
    evaluate check_8bb9819fece5_35 f = .opposed ↔ Opposed check_8bb9819fece5_35 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三十六条（节选）　依法变更建设工程规划许可证内容的，建设单位或者个人应当向原发证机关办理变更手续。
条件义务
-/
def check_8bb9819fece5_36 : Clause := .duty "依法变更建设工程规划许可证内容的" "建设单位或者个人" "向原发证机关办理变更手续"
theorem rule_8bb9819fece5_36 (f : Key → Fact) :
    evaluate check_8bb9819fece5_36 f = .opposed ↔ Opposed check_8bb9819fece5_36 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十一条（节选）　修改重点区域城镇体系规划、城市总体规划或者镇总体规划中的专项规划、开发区总体规划的，应当依照本办法第十三条、第十四条、第十五条规定的审批程序报批。
条件义务
-/
def check_8bb9819fece5_51 : Clause := .duty "修改重点区域城镇体系规划、城市总体规划或者镇总体规划中的专项规划、开发区总体规划的" "" "依照本办法第十三条、第十四条、第十五条规定的审批程序报批"
theorem rule_8bb9819fece5_51 (f : Key → Fact) :
    evaluate check_8bb9819fece5_51 f = .opposed ↔ Opposed check_8bb9819fece5_51 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十一条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会。
条件义务
-/
def check_e6a3cf3b0c02_11 : Clause := .duty "用人单位有会员二十五人以上的" "" "建立基层工会委员会"
theorem rule_e6a3cf3b0c02_11 (f : Key → Fact) :
    evaluate check_e6a3cf3b0c02_11 f = .opposed ↔ Opposed check_e6a3cf3b0c02_11 f :=
  opposed_iff _ _
example : probes check_e6a3cf3b0c02_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二十条（节选）　任期届满不再担任工会主席、副主席职务的，应当妥善安排。
条件义务
-/
def check_e6a3cf3b0c02_20 : Clause := .duty "任期届满不再担任工会主席、副主席职务的" "" "妥善安排"
theorem rule_e6a3cf3b0c02_20 (f : Key → Fact) :
    evaluate check_e6a3cf3b0c02_20 f = .opposed ↔ Opposed check_e6a3cf3b0c02_20 f :=
  opposed_iff _ _
example : probes check_e6a3cf3b0c02_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十五条（节选）　用人单位无正当理由未按照规定拨缴或者逾期拨缴工会经费的，应当及时补缴。
条件义务
-/
def check_e6a3cf3b0c02_45 : Clause := .duty "用人单位无正当理由未按照规定拨缴或者逾期拨缴工会经费的" "" "及时补缴"
theorem rule_e6a3cf3b0c02_45 (f : Key → Fact) :
    evaluate check_e6a3cf3b0c02_45 f = .opposed ↔ Opposed check_e6a3cf3b0c02_45 f :=
  opposed_iff _ _
example : probes check_e6a3cf3b0c02_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十条（节选）　被侵占、挪用和调拨的，地方各级人民政府应当帮助同级工会追回。
条件义务
-/
def check_e6a3cf3b0c02_50 : Clause := .duty "被侵占、挪用和调拨的" "地方各级人民政府" "帮助同级工会追回"
theorem rule_e6a3cf3b0c02_50 (f : Key → Fact) :
    evaluate check_e6a3cf3b0c02_50 f = .opposed ↔ Opposed check_e6a3cf3b0c02_50 f :=
  opposed_iff _ _
example : probes check_e6a3cf3b0c02_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十一条（节选）　经依法批准需要拆迁在农民集体所有土地上的华侨房屋及其附属物的，应当按照原建筑面积的标准给予安置或者折价补偿。
条件义务
-/
def check_1d876f5b6e0a_21 : Clause := .duty "经依法批准需要拆迁在农民集体所有土地上的华侨房屋及其附属物的" "" "按照原建筑面积的标准给予安置或者折价补偿"
theorem rule_1d876f5b6e0a_21 (f : Key → Fact) :
    evaluate check_1d876f5b6e0a_21 f = .opposed ↔ Opposed check_1d876f5b6e0a_21 f :=
  opposed_iff _ _
example : probes check_1d876f5b6e0a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第十六条（节选）　教师在乡以下少数民族、边远贫困地区从事教育教学工作的，县（市、区）、乡（镇）人民政府应当予以补贴。
条件义务
-/
def check_cff8c7c62e58_16 : Clause := .duty "教师在乡以下少数民族、边远贫困地区从事教育教学工作的" "县（市、区）、乡（镇）人民政府" "予以补贴"
theorem rule_cff8c7c62e58_16 (f : Key → Fact) :
    evaluate check_cff8c7c62e58_16 f = .opposed ↔ Opposed check_cff8c7c62e58_16 f :=
  opposed_iff _ _
example : probes check_cff8c7c62e58_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十四条（节选）　村民委员会成员要求辞职的，应当书面向村民委员会提出。
条件义务
-/
def check_e013f4ca8f2e_14 : Clause := .duty "村民委员会成员要求辞职的" "" "书面向村民委员会提出"
theorem rule_e013f4ca8f2e_14 (f : Key → Fact) :
    evaluate check_e013f4ca8f2e_14 f = .opposed ↔ Opposed check_e013f4ca8f2e_14 f :=
  opposed_iff _ _
example : probes check_e013f4ca8f2e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十八条（节选）　婴幼儿监护人应当及时到当地医疗保健机构申请建立婴幼儿保健卡（册），并送婴幼儿到当地医疗保健机构接受定期的健康检查和卫生保健指导。
并列义务
-/
def check_66e0ce365311_18 : Clause := .both "婴幼儿监护人" "及时到当地医疗保健机构申请建立婴幼儿保健卡（册）" "送婴幼儿到当地医疗保健机构接受定期的健康检查和卫生保健指导"
theorem rule_66e0ce365311_18 (f : Key → Fact) :
    evaluate check_66e0ce365311_18 f = .opposed ↔ Opposed check_66e0ce365311_18 f :=
  opposed_iff _ _
example : probes check_66e0ce365311_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二十六条（节选）　未取得捕捞许可证的，不得从事捕捞作业。
条件禁止
-/
def check_8324ad2d5752_26 : Clause := .ban "未取得捕捞许可证的" "" "从事捕捞作业"
theorem rule_8324ad2d5752_26 (f : Key → Fact) :
    evaluate check_8324ad2d5752_26 f = .opposed ↔ Opposed check_8324ad2d5752_26 f :=
  opposed_iff _ _
example : probes check_8324ad2d5752_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第八条（节选）　制作车身广告改变车辆登记颜色的，应当按规定办理变更登记。
条件义务
-/
def check_cfc84faa2a5f_8 : Clause := .duty "制作车身广告改变车辆登记颜色的" "" "按规定办理变更登记"
theorem rule_cfc84faa2a5f_8 (f : Key → Fact) :
    evaluate check_cfc84faa2a5f_8 f = .opposed ↔ Opposed check_cfc84faa2a5f_8 f :=
  opposed_iff _ _
example : probes check_cfc84faa2a5f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十条（节选）　符合通行要求的，应当立即恢复通行。
条件义务
-/
def check_cfc84faa2a5f_30 : Clause := .duty "符合通行要求的" "" "立即恢复通行"
theorem rule_cfc84faa2a5f_30 (f : Key → Fact) :
    evaluate check_cfc84faa2a5f_30 f = .opposed ↔ Opposed check_cfc84faa2a5f_30 f :=
  opposed_iff _ _
example : probes check_cfc84faa2a5f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十七条（节选）　对不予受理、登记、核发的，应当书面告知理由。
条件义务
-/
def check_cfc84faa2a5f_57 : Clause := .duty "对不予受理、登记、核发的" "" "书面告知理由"
theorem rule_cfc84faa2a5f_57 (f : Key → Fact) :
    evaluate check_cfc84faa2a5f_57 f = .opposed ↔ Opposed check_cfc84faa2a5f_57 f :=
  opposed_iff _ _
example : probes check_cfc84faa2a5f_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第十四条（节选）　未成年人父母离异或者分居的，应当继续履行家庭教育义务。
条件义务
-/
def check_a6192947366f_14 : Clause := .duty "未成年人父母离异或者分居的" "" "继续履行家庭教育义务"
theorem rule_a6192947366f_14 (f : Key → Fact) :
    evaluate check_a6192947366f_14 f = .opposed ↔ Opposed check_a6192947366f_14 f :=
  opposed_iff _ _
example : probes check_a6192947366f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十一条（节选）　各级人民政府应当支持有清真饮食习惯的少数民族开设清真饮食网点，并合理布局。
并列义务
-/
def check_1c6b2fd5b196_11 : Clause := .both "各级人民政府" "支持有清真饮食习惯的少数民族开设清真饮食网点" "合理布局"
theorem rule_1c6b2fd5b196_11 (f : Key → Fact) :
    evaluate check_1c6b2fd5b196_11 f = .opposed ↔ Opposed check_1c6b2fd5b196_11 f :=
  opposed_iff _ _
example : probes check_1c6b2fd5b196_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第九条（节选）　居民选举委员会成员发生变动的，居民选举委员会应当及时予以公告。
条件义务
-/
def check_0e1c11fbaba7_9 : Clause := .duty "居民选举委员会成员发生变动的" "居民选举委员会" "及时予以公告"
theorem rule_0e1c11fbaba7_9 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_9 f = .opposed ↔ Opposed check_0e1c11fbaba7_9 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十二条（节选）　采取每户派代表选举方式的，居民选举委员会应当在选举前组织每户推选一名有选举权的居民作为代表进行登记。
条件义务
-/
def check_0e1c11fbaba7_12 : Clause := .duty "采取每户派代表选举方式的" "居民选举委员会" "在选举前组织每户推选一名有选举权的居民作为代表进行登记"
theorem rule_0e1c11fbaba7_12 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_12 f = .opposed ↔ Opposed check_0e1c11fbaba7_12 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十四条（节选）　选民选举期间外出的，居民选举委员会应当及时通知其回社区参加选举。
条件义务
-/
def check_0e1c11fbaba7_14 : Clause := .duty "选民选举期间外出的" "居民选举委员会" "及时通知其回社区参加选举"
theorem rule_0e1c11fbaba7_14 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_14 f = .opposed ↔ Opposed check_0e1c11fbaba7_14 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十六条（节选）　职工申请仲裁或者提起诉讼时需要使用工会劳动法律监督委员会获取的有关资料的，工会劳动法律监督委员会应当提供。
条件义务
-/
def check_65c6174df4a3_26 : Clause := .duty "职工申请仲裁或者提起诉讼时需要使用工会劳动法律监督委员会获取的有关资料的" "工会劳动法律监督委员会" "提供"
theorem rule_65c6174df4a3_26 (f : Key → Fact) :
    evaluate check_65c6174df4a3_26 f = .opposed ↔ Opposed check_65c6174df4a3_26 f :=
  opposed_iff _ _
example : probes check_65c6174df4a3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十四条（节选）　广播电视设施管理单位因上述行为对他人造成损失的，应当依法给予补偿。
条件义务
-/
def check_568a48b678f6_14 : Clause := .duty "广播电视设施管理单位因上述行为对他人造成损失的" "" "依法给予补偿"
theorem rule_568a48b678f6_14 (f : Key → Fact) :
    evaluate check_568a48b678f6_14 f = .opposed ↔ Opposed check_568a48b678f6_14 f :=
  opposed_iff _ _
example : probes check_568a48b678f6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第九条（节选）　经批准的施工图设计文件因特殊情况确有必要进行修改的，应当由原设计单位修改。
条件义务
-/
def check_e9cdd2da3691_9 : Clause := .duty "经批准的施工图设计文件因特殊情况确有必要进行修改的" "" "由原设计单位修改"
theorem rule_e9cdd2da3691_9 (f : Key → Fact) :
    evaluate check_e9cdd2da3691_9 f = .opposed ↔ Opposed check_e9cdd2da3691_9 f :=
  opposed_iff _ _
example : probes check_e9cdd2da3691_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第十一条（节选）　建设工程在建设过程中需增加外挂物和构筑物的，建设单位应当委托原设计单位进行统一设计。
条件义务
-/
def check_e9cdd2da3691_11 : Clause := .duty "建设工程在建设过程中需增加外挂物和构筑物的" "建设单位" "委托原设计单位进行统一设计"
theorem rule_e9cdd2da3691_11 (f : Key → Fact) :
    evaluate check_e9cdd2da3691_11 f = .opposed ↔ Opposed check_e9cdd2da3691_11 f :=
  opposed_iff _ _
example : probes check_e9cdd2da3691_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十二条（节选）　工程监理人员在施工过程中依法对工程质量提出检测要求的，施工单位应当予以执行。
条件义务
-/
def check_e9cdd2da3691_22 : Clause := .duty "工程监理人员在施工过程中依法对工程质量提出检测要求的" "施工单位" "予以执行"
theorem rule_e9cdd2da3691_22 (f : Key → Fact) :
    evaluate check_e9cdd2da3691_22 f = .opposed ↔ Opposed check_e9cdd2da3691_22 f :=
  opposed_iff _ _
example : probes check_e9cdd2da3691_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第七条（节选）　县（市、区）人民政府兵役机关应当组织基层单位对当年十二月三十一日前年满十八岁的男性公民进行兵役登记，并在兵役登记开始前三十日发出兵役登记公告。
并列义务
-/
def check_39a786f2b6fd_7 : Clause := .both "县（市、区）人民政府兵役机关" "组织基层单位对当年十二月三十一日前年满十八岁的男性公民进行兵役登记" "在兵役登记开始前三十日发出兵役登记公告"
theorem rule_39a786f2b6fd_7 (f : Key → Fact) :
    evaluate check_39a786f2b6fd_7 f = .opposed ↔ Opposed check_39a786f2b6fd_7 f :=
  opposed_iff _ _
example : probes check_39a786f2b6fd_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第九条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_6a930fcade2b_9 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_6a930fcade2b_9 (f : Key → Fact) :
    evaluate check_6a930fcade2b_9 f = .opposed ↔ Opposed check_6a930fcade2b_9 f :=
  opposed_iff _ _
example : probes check_6a930fcade2b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十四条（节选）　房屋发生蚁害的，房屋使用安全责任人应当及时委托白蚁防治单位进行灭治。
条件义务
-/
def check_acc8978a5a84_24 : Clause := .duty "房屋发生蚁害的" "房屋使用安全责任人" "及时委托白蚁防治单位进行灭治"
theorem rule_acc8978a5a84_24 (f : Key → Fact) :
    evaluate check_acc8978a5a84_24 f = .opposed ↔ Opposed check_acc8978a5a84_24 f :=
  opposed_iff _ _
example : probes check_acc8978a5a84_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
