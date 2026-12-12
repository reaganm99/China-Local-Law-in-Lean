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

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三十一条（节选）　公安机关、人民法院和人民检察院在办理涉企案件时，应当严格区分经济犯罪与经济纠纷。
阶段义务
-/
def check_99ca78556179_31 : Clause := .duty "公安机关、人民法院和人民检察院在办理涉企案件时" "" "严格区分经济犯罪与经济纠纷"
theorem rule_99ca78556179_31 (f : Key → Fact) :
    evaluate check_99ca78556179_31 f = .opposed ↔ Opposed check_99ca78556179_31 f :=
  opposed_iff _ _
example : probes check_99ca78556179_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处在编制中心村、历史文化名村、传统村落等村庄规划时，应当同步开展村庄设计。
阶段义务
-/
def check_b7005fb61a04_13 : Clause := .duty "乡（镇）人民政府、街道办事处在编制中心村、历史文化名村、传统村落等村庄规划时" "" "同步开展村庄设计"
theorem rule_b7005fb61a04_13 (f : Key → Fact) :
    evaluate check_b7005fb61a04_13 f = .opposed ↔ Opposed check_b7005fb61a04_13 f :=
  opposed_iff _ _
example : probes check_b7005fb61a04_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十七条（节选）　核发乡村建设规划许可证时，应当在证书主文及其附图、附件上明确建房村民、建房位置、四至范围、用地面积、基底面积、建筑面积、层数、檐口高度、建筑总高度、房屋结构、屋面色彩、外墙色彩等要求。
阶段义务
-/
def check_b7005fb61a04_17 : Clause := .duty "核发乡村建设规划许可证时" "" "在证书主文及其附图、附件上明确建房村民、建房位置、四至范围、用地面积、基底面积、建筑面积、层数、檐口高度、建筑总高度、房屋结构、屋面色彩、外墙色彩等要求"
theorem rule_b7005fb61a04_17 (f : Key → Fact) :
    evaluate check_b7005fb61a04_17 f = .opposed ↔ Opposed check_b7005fb61a04_17 f :=
  opposed_iff _ _
example : probes check_b7005fb61a04_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十四条（节选）　报请批准时，应当提交报请批准地方性法规的书面报告、地方性法规文本及其说明。
阶段义务
-/
def check_d830d133f043_44 : Clause := .duty "报请批准时" "" "提交报请批准地方性法规的书面报告、地方性法规文本及其说明"
theorem rule_d830d133f043_44 (f : Key → Fact) :
    evaluate check_d830d133f043_44 f = .opposed ↔ Opposed check_d830d133f043_44 f :=
  opposed_iff _ _
example : probes check_d830d133f043_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化和旅游、历史文化名城名镇名村等相关专项规划时，应当体现南孔文化传承发展的需要。
阶段义务
-/
def check_a7216d840af1_15 : Clause := .duty "市、县（市、区）人民政府及其有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化和旅游、历史文化名城名镇名村等相关专项规划时" "" "体现南孔文化传承发展的需要"
theorem rule_a7216d840af1_15 (f : Key → Fact) :
    evaluate check_a7216d840af1_15 f = .opposed ↔ Opposed check_a7216d840af1_15 f :=
  opposed_iff _ _
example : probes check_a7216d840af1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第十五条（节选）　市历史文化街区保护规划报送审批前，应当先经组织编制机关的本级人民代表大会常务委员会审议。
阶段义务
-/
def check_4b0f51f78fb4_15 : Clause := .duty "市历史文化街区保护规划报送审批前" "" "先经组织编制机关的本级人民代表大会常务委员会审议"
theorem rule_4b0f51f78fb4_15 (f : Key → Fact) :
    evaluate check_4b0f51f78fb4_15 f = .opposed ↔ Opposed check_4b0f51f78fb4_15 f :=
  opposed_iff _ _
example : probes check_4b0f51f78fb4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第九条（节选）　规划行政主管部门在审查绿化工程、公园绿地地下空间开发工程和建设项目配套绿化工程的建设工程设计方案时，应当征求城市绿化行政主管部门的意见。
阶段义务
-/
def check_18d95c5a4659_9 : Clause := .duty "规划行政主管部门在审查绿化工程、公园绿地地下空间开发工程和建设项目配套绿化工程的建设工程设计方案时" "" "征求城市绿化行政主管部门的意见"
theorem rule_18d95c5a4659_9 (f : Key → Fact) :
    evaluate check_18d95c5a4659_9 f = .opposed ↔ Opposed check_18d95c5a4659_9 f :=
  opposed_iff _ _
example : probes check_18d95c5a4659_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十一条（节选）　自然资源和规划部门在审查建设工程设计方案时，应当征求民政部门的意见。
阶段义务
-/
def check_e7d352b9b692_11 : Clause := .duty "自然资源和规划部门在审查建设工程设计方案时" "" "征求民政部门的意见"
theorem rule_e7d352b9b692_11 (f : Key → Fact) :
    evaluate check_e7d352b9b692_11 f = .opposed ↔ Opposed check_e7d352b9b692_11 f :=
  opposed_iff _ _
example : probes check_e7d352b9b692_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十八条（节选）　调整社会公共服务设施、城乡社区配套设施用途时，应当优先用于居家养老服务。
阶段义务
-/
def check_e7d352b9b692_18 : Clause := .duty "调整社会公共服务设施、城乡社区配套设施用途时" "" "优先用于居家养老服务"
theorem rule_e7d352b9b692_18 (f : Key → Fact) :
    evaluate check_e7d352b9b692_18 f = .opposed ↔ Opposed check_e7d352b9b692_18 f :=
  opposed_iff _ _
example : probes check_e7d352b9b692_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第八条（节选）　建设行人过街设施或者停车场所时，应当设置方便电动自行车推行的坡道。
阶段义务
-/
def check_1fa2ea23285b_8 : Clause := .duty "建设行人过街设施或者停车场所时" "" "设置方便电动自行车推行的坡道"
theorem rule_1fa2ea23285b_8 (f : Key → Fact) :
    evaluate check_1fa2ea23285b_8 f = .opposed ↔ Opposed check_1fa2ea23285b_8 f :=
  opposed_iff _ _
example : probes check_1fa2ea23285b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第八条（节选）　编制或者修改城市道路、绿地、水系统、排水防涝等专项规划时，应当与海绵城市专项规划衔接。
阶段义务
-/
def check_bf81089d071e_8 : Clause := .duty "编制或者修改城市道路、绿地、水系统、排水防涝等专项规划时" "" "与海绵城市专项规划衔接"
theorem rule_bf81089d071e_8 (f : Key → Fact) :
    evaluate check_bf81089d071e_8 f = .opposed ↔ Opposed check_bf81089d071e_8 f :=
  opposed_iff _ _
example : probes check_bf81089d071e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第十九条（节选）　海绵城市设施验收合格后，建设单位应当及时将海绵城市设施和有关资料交付运行维护责任人。
阶段义务
-/
def check_bf81089d071e_19 : Clause := .duty "海绵城市设施验收合格后" "建设单位" "及时将海绵城市设施和有关资料交付运行维护责任人"
theorem rule_bf81089d071e_19 (f : Key → Fact) :
    evaluate check_bf81089d071e_19 f = .opposed ↔ Opposed check_bf81089d071e_19 f :=
  opposed_iff _ _
example : probes check_bf81089d071e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十一条（节选）　建设项目施工过程中，不得妨碍海绵城市设施正常运行。
阶段禁止
-/
def check_bf81089d071e_21 : Clause := .ban "建设项目施工过程中" "" "妨碍海绵城市设施正常运行"
theorem rule_bf81089d071e_21 (f : Key → Fact) :
    evaluate check_bf81089d071e_21 f = .opposed ↔ Opposed check_bf81089d071e_21 f :=
  opposed_iff _ _
example : probes check_bf81089d071e_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十六条（节选）　在承接查验过程中，物业服务人和建设单位不得有恶意串通、弄虚作假等共同侵害业主利益的行为。
阶段禁止
-/
def check_40bd46e35bce_26 : Clause := .ban "在承接查验过程中" "物业服务人和建设单位" "有恶意串通、弄虚作假等共同侵害业主利益的行为"
theorem rule_40bd46e35bce_26 (f : Key → Fact) :
    evaluate check_40bd46e35bce_26 f = .opposed ↔ Opposed check_40bd46e35bce_26 f :=
  opposed_iff _ _
example : probes check_40bd46e35bce_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门在科创平台布局建设和制定支持政策前，应当征询科技、产业、投资、法律等领域专家意见。
阶段义务
-/
def check_0cd8da420cc0_11 : Clause := .duty "市、县（市、区）人民政府及其有关部门在科创平台布局建设和制定支持政策前" "" "征询科技、产业、投资、法律等领域专家意见"
theorem rule_0cd8da420cc0_11 (f : Key → Fact) :
    evaluate check_0cd8da420cc0_11 f = .opposed ↔ Opposed check_0cd8da420cc0_11 f :=
  opposed_iff _ _
example : probes check_0cd8da420cc0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
