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

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第三十五条（节选）　影响安全的，应当设立围栏等安全设施。
条件义务
-/
def check_2f3a3e84ee96_35 : Clause := .duty "影响安全的" "" "设立围栏等安全设施"
theorem rule_2f3a3e84ee96_35 (f : Key → Fact) :
    evaluate check_2f3a3e84ee96_35 f = .opposed ↔ Opposed check_2f3a3e84ee96_35 f :=
  opposed_iff _ _
example : probes check_2f3a3e84ee96_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二十三条（节选）　市公安机关交通管理部门应当适时组织对道路停车泊位设置情况进行评估，并根据评估结果及时调整道路停车泊位。
并列义务
-/
def check_7425016024ba_23 : Clause := .both "市公安机关交通管理部门" "适时组织对道路停车泊位设置情况进行评估" "根据评估结果及时调整道路停车泊位"
theorem rule_7425016024ba_23 (f : Key → Fact) :
    evaluate check_7425016024ba_23 f = .opposed ↔ Opposed check_7425016024ba_23 f :=
  opposed_iff _ _
example : probes check_7425016024ba_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第十三条（节选）　公安机关应当利用养犬信息管理系统平台为办理养犬登记、延续、变更、注销等手续提供便利，并会同农业农村主管部门实行免疫、登记一站式便捷服务。
并列义务
-/
def check_de6a1a24cc7b_13 : Clause := .both "公安机关" "利用养犬信息管理系统平台为办理养犬登记、延续、变更、注销等手续提供便利" "会同农业农村主管部门实行免疫、登记一站式便捷服务"
theorem rule_de6a1a24cc7b_13 (f : Key → Fact) :
    evaluate check_de6a1a24cc7b_13 f = .opposed ↔ Opposed check_de6a1a24cc7b_13 f :=
  opposed_iff _ _
example : probes check_de6a1a24cc7b_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第三十四条（节选）　单位和个人领养被收容救助犬只的，应当办理变更登记。
条件义务
-/
def check_de6a1a24cc7b_34 : Clause := .duty "单位和个人领养被收容救助犬只的" "" "办理变更登记"
theorem rule_de6a1a24cc7b_34 (f : Key → Fact) :
    evaluate check_de6a1a24cc7b_34 f = .opposed ↔ Opposed check_de6a1a24cc7b_34 f :=
  opposed_iff _ _
example : probes check_de6a1a24cc7b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第九条（节选）　国土空间规划有农贸市场规划用地的，应当在控制性详细规划中予以明确。
条件义务
-/
def check_9ea75464c5aa_9 : Clause := .duty "国土空间规划有农贸市场规划用地的" "" "在控制性详细规划中予以明确"
theorem rule_9ea75464c5aa_9 (f : Key → Fact) :
    evaluate check_9ea75464c5aa_9 f = .opposed ↔ Opposed check_9ea75464c5aa_9 f :=
  opposed_iff _ _
example : probes check_9ea75464c5aa_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十三条（节选）　市容和环境卫生行政主管部门应当按照可回收物、厨余垃圾、有害垃圾、其他垃圾分类标准制定生活垃圾分类指南，并向社会公布。
并列义务
-/
def check_51a243f639ad_33 : Clause := .both "市容和环境卫生行政主管部门" "按照可回收物、厨余垃圾、有害垃圾、其他垃圾分类标准制定生活垃圾分类指南" "向社会公布"
theorem rule_51a243f639ad_33 (f : Key → Fact) :
    evaluate check_51a243f639ad_33 f = .opposed ↔ Opposed check_51a243f639ad_33 f :=
  opposed_iff _ _
example : probes check_51a243f639ad_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第十一条（节选）　未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
条件义务
-/
def check_01eec95bb12e_11 : Clause := .duty "未成年人燃放烟花爆竹的" "" "由监护人或者其他成年人陪同看护"
theorem rule_01eec95bb12e_11 (f : Key → Fact) :
    evaluate check_01eec95bb12e_11 f = .opposed ↔ Opposed check_01eec95bb12e_11 f :=
  opposed_iff _ _
example : probes check_01eec95bb12e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第五条（节选）　在城市道路、广场等公共场地设置电动车集中充电设施的，应当符合国家和自治区相关规定。
条件义务
-/
def check_7bceff74030e_5 : Clause := .duty "在城市道路、广场等公共场地设置电动车集中充电设施的" "" "符合国家和自治区相关规定"
theorem rule_7bceff74030e_5 (f : Key → Fact) :
    evaluate check_7bceff74030e_5 f = .opposed ↔ Opposed check_7bceff74030e_5 f :=
  opposed_iff _ _
example : probes check_7bceff74030e_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人书面说明。
条件义务
-/
def check_611093d40eb6_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人书面说明"
theorem rule_611093d40eb6_31 (f : Key → Fact) :
    evaluate check_611093d40eb6_31 f = .opposed ↔ Opposed check_611093d40eb6_31 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十九条（节选）　专门委员会之间对法规草案的重要问题不能取得一致意见的，应当向主任会议报告。
条件义务
-/
def check_611093d40eb6_39 : Clause := .duty "专门委员会之间对法规草案的重要问题不能取得一致意见的" "" "向主任会议报告"
theorem rule_611093d40eb6_39 (f : Key → Fact) :
    evaluate check_611093d40eb6_39 f = .opposed ↔ Opposed check_611093d40eb6_39 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_611093d40eb6_50 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_611093d40eb6_50 (f : Key → Fact) :
    evaluate check_611093d40eb6_50 f = .opposed ↔ Opposed check_611093d40eb6_50 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十五条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_611093d40eb6_65 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_611093d40eb6_65 (f : Key → Fact) :
    evaluate check_611093d40eb6_65 f = .opposed ↔ Opposed check_611093d40eb6_65 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向地方性法规制定机关说明情况。
条件义务
-/
def check_611093d40eb6_67 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向地方性法规制定机关说明情况"
theorem rule_611093d40eb6_67 (f : Key → Fact) :
    evaluate check_611093d40eb6_67 f = .opposed ↔ Opposed check_611093d40eb6_67 f :=
  opposed_iff _ _
example : probes check_611093d40eb6_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第八条（节选）　未依法取得服务许可证的，不得从事餐厨垃圾经营性收集、运输、处置服务。
条件禁止
-/
def check_5656dd855527_8 : Clause := .ban "未依法取得服务许可证的" "" "从事餐厨垃圾经营性收集、运输、处置服务"
theorem rule_5656dd855527_8 (f : Key → Fact) :
    evaluate check_5656dd855527_8 f = .opposed ↔ Opposed check_5656dd855527_8 f :=
  opposed_iff _ _
example : probes check_5656dd855527_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
