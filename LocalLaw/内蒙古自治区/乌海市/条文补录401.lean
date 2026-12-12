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

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第三十四条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_41f2a22450c3_34 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_41f2a22450c3_34 (f : Key → Fact) :
    evaluate check_41f2a22450c3_34 f = .opposed ↔ Opposed check_41f2a22450c3_34 f :=
  opposed_iff _ _
example : probes check_41f2a22450c3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十三条（节选）　有关国家机关未能在期限内做出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_41f2a22450c3_63 : Clause := .duty "有关国家机关未能在期限内做出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_41f2a22450c3_63 (f : Key → Fact) :
    evaluate check_41f2a22450c3_63 f = .opposed ↔ Opposed check_41f2a22450c3_63 f :=
  opposed_iff _ _
example : probes check_41f2a22450c3_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第七条（节选）　市、区人民政府应当将城市综合管理工作所需经费列入同级财政预算，并予以保障。
并列义务
-/
def check_86381279d0c8_7 : Clause := .both "市、区人民政府" "将城市综合管理工作所需经费列入同级财政预算" "予以保障"
theorem rule_86381279d0c8_7 (f : Key → Fact) :
    evaluate check_86381279d0c8_7 f = .opposed ↔ Opposed check_86381279d0c8_7 f :=
  opposed_iff _ _
example : probes check_86381279d0c8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十四条（节选）　各区城市管理综合执法部门应当划定城市综合管理网格单元区域、明确区域责任单位和责任人，并在政府网站、责任区范围内明显位置公示。
并列义务
-/
def check_86381279d0c8_14 : Clause := .both "各区城市管理综合执法部门" "划定城市综合管理网格单元区域、明确区域责任单位和责任人" "在政府网站、责任区范围内明显位置公示"
theorem rule_86381279d0c8_14 (f : Key → Fact) :
    evaluate check_86381279d0c8_14 f = .opposed ↔ Opposed check_86381279d0c8_14 f :=
  opposed_iff _ _
example : probes check_86381279d0c8_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第二十七条（节选）　饲养犬只、猫、信鸽等宠物的，不得影响他人生活和公共环境卫生。
条件禁止
-/
def check_86381279d0c8_27 : Clause := .ban "饲养犬只、猫、信鸽等宠物的" "" "影响他人生活和公共环境卫生"
theorem rule_86381279d0c8_27 (f : Key → Fact) :
    evaluate check_86381279d0c8_27 f = .opposed ↔ Opposed check_86381279d0c8_27 f :=
  opposed_iff _ _
example : probes check_86381279d0c8_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十四条（节选）　企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_f521d3dd0251_14 : Clause := .duty "企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_f521d3dd0251_14 (f : Key → Fact) :
    evaluate check_f521d3dd0251_14 f = .opposed ↔ Opposed check_f521d3dd0251_14 f :=
  opposed_iff _ _
example : probes check_f521d3dd0251_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十一条（节选）　采空区治理项目单位应当严格按照《采空区灾害综合治理工程初步设计》、《土地复垦方案》开展土地复垦工作，并于每年十二月向属地人民政府能源、自然资源主管部门报告当年的土地复垦执行情况。
并列义务
-/
def check_57ba10c74ad3_21 : Clause := .both "采空区治理项目单位" "严格按照《采空区灾害综合治理工程初步设计》、《土地复垦方案》开展土地复垦工作" "于每年十二月向属地人民政府能源、自然资源主管部门报告当年的土地复垦执行情况"
theorem rule_57ba10c74ad3_21 (f : Key → Fact) :
    evaluate check_57ba10c74ad3_21 f = .opposed ↔ Opposed check_57ba10c74ad3_21 f :=
  opposed_iff _ _
example : probes check_57ba10c74ad3_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第九条（节选）　因特殊原因需要调整年度取用水计划的，应当报请并经原审批机关同意。
条件义务
-/
def check_8e3948ef8961_9 : Clause := .duty "因特殊原因需要调整年度取用水计划的" "" "报请并经原审批机关同意"
theorem rule_8e3948ef8961_9 (f : Key → Fact) :
    evaluate check_8e3948ef8961_9 f = .opposed ↔ Opposed check_8e3948ef8961_9 f :=
  opposed_iff _ _
example : probes check_8e3948ef8961_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十条（节选）　用水单位和个人有两个以上不同水源或者两类以上不同用途用水的，应当分别安装计量设施、分类计量。
条件义务
-/
def check_8e3948ef8961_10 : Clause := .duty "用水单位和个人有两个以上不同水源或者两类以上不同用途用水的" "" "分别安装计量设施、分类计量"
theorem rule_8e3948ef8961_10 (f : Key → Fact) :
    evaluate check_8e3948ef8961_10 f = .opposed ↔ Opposed check_8e3948ef8961_10 f :=
  opposed_iff _ _
example : probes check_8e3948ef8961_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十九条（节选）　已建成的农业灌溉设施不符合节水灌溉标准的，应当逐步进行更新改造。
条件义务
-/
def check_8e3948ef8961_19 : Clause := .duty "已建成的农业灌溉设施不符合节水灌溉标准的" "" "逐步进行更新改造"
theorem rule_8e3948ef8961_19 (f : Key → Fact) :
    evaluate check_8e3948ef8961_19 f = .opposed ↔ Opposed check_8e3948ef8961_19 f :=
  opposed_iff _ _
example : probes check_8e3948ef8961_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十条（节选）　已建公共建筑未安装使用节水型器具的，应当限期更换。
条件义务
-/
def check_8e3948ef8961_20 : Clause := .duty "已建公共建筑未安装使用节水型器具的" "" "限期更换"
theorem rule_8e3948ef8961_20 (f : Key → Fact) :
    evaluate check_8e3948ef8961_20 f = .opposed ↔ Opposed check_8e3948ef8961_20 f :=
  opposed_iff _ _
example : probes check_8e3948ef8961_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十三条（节选）　河道管理范围发生变化的，应当依法履行相关程序。
条件义务
-/
def check_913cf19ad073_13 : Clause := .duty "河道管理范围发生变化的" "" "依法履行相关程序"
theorem rule_913cf19ad073_13 (f : Key → Fact) :
    evaluate check_913cf19ad073_13 f = .opposed ↔ Opposed check_913cf19ad073_13 f :=
  opposed_iff _ _
example : probes check_913cf19ad073_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十七条（节选）　未取得审批手续的，建设单位不得开工建设。
条件禁止
-/
def check_913cf19ad073_17 : Clause := .ban "未取得审批手续的" "建设单位" "开工建设"
theorem rule_913cf19ad073_17 (f : Key → Fact) :
    evaluate check_913cf19ad073_17 f = .opposed ↔ Opposed check_913cf19ad073_17 f :=
  opposed_iff _ _
example : probes check_913cf19ad073_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十条（节选）　无可采区实施方案、堆砂场设置方案及河道修复方案的，不得许可河道采砂。
条件禁止
-/
def check_913cf19ad073_20 : Clause := .ban "无可采区实施方案、堆砂场设置方案及河道修复方案的" "" "许可河道采砂"
theorem rule_913cf19ad073_20 (f : Key → Fact) :
    evaluate check_913cf19ad073_20 f = .opposed ↔ Opposed check_913cf19ad073_20 f :=
  opposed_iff _ _
example : probes check_913cf19ad073_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十二条（节选）　汛期影响防洪安全的，应当服从防汛指挥机构的紧急处理决定。
条件义务
-/
def check_913cf19ad073_22 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛指挥机构的紧急处理决定"
theorem rule_913cf19ad073_22 (f : Key → Fact) :
    evaluate check_913cf19ad073_22 f = .opposed ↔ Opposed check_913cf19ad073_22 f :=
  opposed_iff _ _
example : probes check_913cf19ad073_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
