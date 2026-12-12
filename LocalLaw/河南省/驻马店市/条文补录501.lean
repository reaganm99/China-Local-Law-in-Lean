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

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第二十九条（节选）　司法机关、行政机关在将市场主体的不良信息纳入失信名单之前，应当依法定方式通知市场主体。
阶段义务
-/
def check_d031c4f9c2b2_29 : Clause := .duty "司法机关、行政机关在将市场主体的不良信息纳入失信名单之前" "" "依法定方式通知市场主体"
theorem rule_d031c4f9c2b2_29 (f : Key → Fact) :
    evaluate check_d031c4f9c2b2_29 f = .opposed ↔ Opposed check_d031c4f9c2b2_29 f :=
  opposed_iff _ _
example : probes check_d031c4f9c2b2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十二条（节选）　建设工程配套的城市供水设施在隐蔽工程隐蔽前，施工单位应当通知建设单位、建设工程质量监督机构进行检验。
阶段义务
-/
def check_065526bfbc6a_12 : Clause := .duty "建设工程配套的城市供水设施在隐蔽工程隐蔽前" "施工单位" "通知建设单位、建设工程质量监督机构进行检验"
theorem rule_065526bfbc6a_12 (f : Key → Fact) :
    evaluate check_065526bfbc6a_12 f = .opposed ↔ Opposed check_065526bfbc6a_12 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十九条（节选）　建设项目开工前，建设单位应当向城市公共供水企业查明施工区域地下供水管网情况。
阶段义务
-/
def check_065526bfbc6a_19 : Clause := .duty "建设项目开工前" "建设单位" "向城市公共供水企业查明施工区域地下供水管网情况"
theorem rule_065526bfbc6a_19 (f : Key → Fact) :
    evaluate check_065526bfbc6a_19 f = .opposed ↔ Opposed check_065526bfbc6a_19 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十七条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_065526bfbc6a_27 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_065526bfbc6a_27 (f : Key → Fact) :
    evaluate check_065526bfbc6a_27 f = .opposed ↔ Opposed check_065526bfbc6a_27 f :=
  opposed_iff _ _
example : probes check_065526bfbc6a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第七条（节选）　市、县人民政府自然资源和规划部门组织编制控制性详细规划时，应当明确城市公共汽车客运设施的用地范围、功能布局和控制要求。
阶段义务
-/
def check_a33f5a33cc2b_7 : Clause := .duty "市、县人民政府自然资源和规划部门组织编制控制性详细规划时" "" "明确城市公共汽车客运设施的用地范围、功能布局和控制要求"
theorem rule_a33f5a33cc2b_7 (f : Key → Fact) :
    evaluate check_a33f5a33cc2b_7 f = .opposed ↔ Opposed check_a33f5a33cc2b_7 f :=
  opposed_iff _ _
example : probes check_a33f5a33cc2b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第九条（节选）　永久保护绿地确定后，任何单位和个人不得擅自占用。
阶段禁止
-/
def check_7b62e7946981_9 : Clause := .ban "永久保护绿地确定后" "任何单位和个人" "擅自占用"
theorem rule_7b62e7946981_9 (f : Key → Fact) :
    evaluate check_7b62e7946981_9 f = .opposed ↔ Opposed check_7b62e7946981_9 f :=
  opposed_iff _ _
example : probes check_7b62e7946981_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十九条（节选）　工程建设项目附属绿化工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_7b62e7946981_19 : Clause := .duty "工程建设项目附属绿化工程竣工后" "建设单位" "依法组织验收"
theorem rule_7b62e7946981_19 (f : Key → Fact) :
    evaluate check_7b62e7946981_19 f = .opposed ↔ Opposed check_7b62e7946981_19 f :=
  opposed_iff _ _
example : probes check_7b62e7946981_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十条（节选）　法定重大节假日和全市性重大活动期间，不得开挖城市道路。
阶段禁止
-/
def check_6bfc63f50cca_20 : Clause := .ban "法定重大节假日和全市性重大活动期间" "" "开挖城市道路"
theorem rule_6bfc63f50cca_20 (f : Key → Fact) :
    evaluate check_6bfc63f50cca_20 f = .opposed ↔ Opposed check_6bfc63f50cca_20 f :=
  opposed_iff _ _
example : probes check_6bfc63f50cca_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十二条（节选）　经批准的燃气工程施工时，任何单位和个人不得阻挠。
阶段禁止
-/
def check_7a125f218c58_12 : Clause := .ban "经批准的燃气工程施工时" "任何单位和个人" "阻挠"
theorem rule_7a125f218c58_12 (f : Key → Fact) :
    evaluate check_7a125f218c58_12 f = .opposed ↔ Opposed check_7a125f218c58_12 f :=
  opposed_iff _ _
example : probes check_7a125f218c58_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十七条（节选）　调整居民用天然气销售价格时，应当采取听证会等方式征求意见。
阶段义务
-/
def check_7a125f218c58_17 : Clause := .duty "调整居民用天然气销售价格时" "" "采取听证会等方式征求意见"
theorem rule_7a125f218c58_17 (f : Key → Fact) :
    evaluate check_7a125f218c58_17 f = .opposed ↔ Opposed check_7a125f218c58_17 f :=
  opposed_iff _ _
example : probes check_7a125f218c58_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第十一条（节选）　电梯交付使用前，建设单位应当完成电梯轿厢、井道的通信信号覆盖。
阶段义务
-/
def check_a070b3695fb3_11 : Clause := .duty "电梯交付使用前" "建设单位" "完成电梯轿厢、井道的通信信号覆盖"
theorem rule_a070b3695fb3_11 (f : Key → Fact) :
    evaluate check_a070b3695fb3_11 f = .opposed ↔ Opposed check_a070b3695fb3_11 f :=
  opposed_iff _ _
example : probes check_a070b3695fb3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
