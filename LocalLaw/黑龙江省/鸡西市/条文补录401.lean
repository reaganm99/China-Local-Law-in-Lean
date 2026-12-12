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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十七条（节选）　法规案有关内容涉及改革发展稳定大局、关系人民群众切身利益的，应当组织开展社会稳定风险评估。
条件义务
-/
def check_e95efa563557_47 : Clause := .duty "法规案有关内容涉及改革发展稳定大局、关系人民群众切身利益的" "" "组织开展社会稳定风险评估"
theorem rule_e95efa563557_47 (f : Key → Fact) :
    evaluate check_e95efa563557_47 f = .opposed ↔ Opposed check_e95efa563557_47 f :=
  opposed_iff _ _
example : probes check_e95efa563557_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第二十五条（节选）　其他单位和个人发现犬只感染或者疑似感染狂犬病等疫病的，应当立即向所在地县（市、区）农业农村部门报告。
条件义务
-/
def check_703164445cdc_25 : Clause := .duty "其他单位和个人发现犬只感染或者疑似感染狂犬病等疫病的" "" "立即向所在地县（市、区）农业农村部门报告"
theorem rule_703164445cdc_25 (f : Key → Fact) :
    evaluate check_703164445cdc_25 f = .opposed ↔ Opposed check_703164445cdc_25 f :=
  opposed_iff _ _
example : probes check_703164445cdc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十二条（节选）　既有城市二次供水设施不符合城市二次供水工程相关技术和卫生要求的，应当予以改建。
条件义务
-/
def check_8bd34c755d81_12 : Clause := .duty "既有城市二次供水设施不符合城市二次供水工程相关技术和卫生要求的" "" "予以改建"
theorem rule_8bd34c755d81_12 (f : Key → Fact) :
    evaluate check_8bd34c755d81_12 f = .opposed ↔ Opposed check_8bd34c755d81_12 f :=
  opposed_iff _ _
example : probes check_8bd34c755d81_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第十六条（节选）　城市二次供水运行管理单位将既有城市二次供水设施移交城市供水单位运行维护管理的，城市供水单位应当按照国家及省技术规程对城市二次供水设施进行认定。
条件义务
-/
def check_8bd34c755d81_16 : Clause := .duty "城市二次供水运行管理单位将既有城市二次供水设施移交城市供水单位运行维护管理的" "城市供水单位" "按照国家及省技术规程对城市二次供水设施进行认定"
theorem rule_8bd34c755d81_16 (f : Key → Fact) :
    evaluate check_8bd34c755d81_16 f = .opposed ↔ Opposed check_8bd34c755d81_16 f :=
  opposed_iff _ _
example : probes check_8bd34c755d81_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二十条（节选）　不符合的，城市二次供水运行管理单位应当及时整改。
条件义务
-/
def check_8bd34c755d81_20 : Clause := .duty "不符合的" "城市二次供水运行管理单位" "及时整改"
theorem rule_8bd34c755d81_20 (f : Key → Fact) :
    evaluate check_8bd34c755d81_20 f = .opposed ↔ Opposed check_8bd34c755d81_20 f :=
  opposed_iff _ _
example : probes check_8bd34c755d81_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第五条（节选）　市、县（市）人民政府应当将公园规划、建设、保护和管理纳入国民经济和社会发展规划，并将政府投资建设管理的公园所需经费纳入本级财政预算。
并列义务
-/
def check_88088082a1b0_5 : Clause := .both "市、县（市）人民政府" "将公园规划、建设、保护和管理纳入国民经济和社会发展规划" "将政府投资建设管理的公园所需经费纳入本级财政预算"
theorem rule_88088082a1b0_5 (f : Key → Fact) :
    evaluate check_88088082a1b0_5 f = .opposed ↔ Opposed check_88088082a1b0_5 f :=
  opposed_iff _ _
example : probes check_88088082a1b0_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第十条（节选）　已建成的公园没有配建停车场（位）或者虽有停车场（位）但不能满足停车需求的，应当逐步配建或者扩建。
条件义务
-/
def check_88088082a1b0_10 : Clause := .duty "已建成的公园没有配建停车场（位）或者虽有停车场（位）但不能满足停车需求的" "" "逐步配建或者扩建"
theorem rule_88088082a1b0_10 (f : Key → Fact) :
    evaluate check_88088082a1b0_10 f = .opposed ↔ Opposed check_88088082a1b0_10 f :=
  opposed_iff _ _
example : probes check_88088082a1b0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第三十条（节选）　发生重大自然灾害等突发事件需要进入公园避险的，公园管理单位应当及时开放临时应急避难场所。
条件义务
-/
def check_88088082a1b0_30 : Clause := .duty "发生重大自然灾害等突发事件需要进入公园避险的" "公园管理单位" "及时开放临时应急避难场所"
theorem rule_88088082a1b0_30 (f : Key → Fact) :
    evaluate check_88088082a1b0_30 f = .opposed ↔ Opposed check_88088082a1b0_30 f :=
  opposed_iff _ _
example : probes check_88088082a1b0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十五条（节选）　对现有架空管线不符合城市容貌标准或者技术规范的，产权人或者经营管理单位应当逐步改造或者采取集中捆扎、贴墙等隐蔽措施。
条件义务
-/
def check_d944cdefc289_15 : Clause := .duty "对现有架空管线不符合城市容貌标准或者技术规范的" "产权人或者经营管理单位" "逐步改造或者采取集中捆扎、贴墙等隐蔽措施"
theorem rule_d944cdefc289_15 (f : Key → Fact) :
    evaluate check_d944cdefc289_15 f = .opposed ↔ Opposed check_d944cdefc289_15 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十八条（节选）　摊点经营者应当按照有关规定从事经营活动，并按照规定时间出、撤市。
并列义务
-/
def check_d944cdefc289_18 : Clause := .both "摊点经营者" "按照有关规定从事经营活动" "按照规定时间出、撤市"
theorem rule_d944cdefc289_18 (f : Key → Fact) :
    evaluate check_d944cdefc289_18 f = .opposed ↔ Opposed check_d944cdefc289_18 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十四条（节选）　原有环境卫生设施不符合规划设置和标准的，应当逐步予以改造。
条件义务
-/
def check_d944cdefc289_24 : Clause := .duty "原有环境卫生设施不符合规划设置和标准的" "" "逐步予以改造"
theorem rule_d944cdefc289_24 (f : Key → Fact) :
    evaluate check_d944cdefc289_24 f = .opposed ↔ Opposed check_d944cdefc289_24 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十三条（节选）　委托环境卫生专业单位承担清扫、收集、运输、处置生活垃圾的，应当支付费用。
条件义务
-/
def check_d944cdefc289_33 : Clause := .duty "委托环境卫生专业单位承担清扫、收集、运输、处置生活垃圾的" "" "支付费用"
theorem rule_d944cdefc289_33 (f : Key → Fact) :
    evaluate check_d944cdefc289_33 f = .opposed ↔ Opposed check_d944cdefc289_33 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十八条（节选）　市、县（市、区）人民政府城市管理行政主管部门及有关部门应当按照有关规划设置建筑垃圾转运场、消纳场，并采取措施加强场地安全管理。
并列义务
-/
def check_d944cdefc289_38 : Clause := .both "市、县（市、区）人民政府城市管理行政主管部门及有关部门" "按照有关规划设置建筑垃圾转运场、消纳场" "采取措施加强场地安全管理"
theorem rule_d944cdefc289_38 (f : Key → Fact) :
    evaluate check_d944cdefc289_38 f = .opposed ↔ Opposed check_d944cdefc289_38 f :=
  opposed_iff _ _
example : probes check_d944cdefc289_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第七条（节选）　气象主管机构及有关部门应当有效利用站网资源，并实现信息共享。
并列义务
-/
def check_b8e60fc5a8aa_7 : Clause := .both "气象主管机构及有关部门" "有效利用站网资源" "实现信息共享"
theorem rule_b8e60fc5a8aa_7 (f : Key → Fact) :
    evaluate check_b8e60fc5a8aa_7 f = .opposed ↔ Opposed check_b8e60fc5a8aa_7 f :=
  opposed_iff _ _
example : probes check_b8e60fc5a8aa_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
