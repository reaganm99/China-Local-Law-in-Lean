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

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十条（节选）　因公共利益等原因确需变更的，应当按照原审批程序报请批准并向社会公布。
条件义务
-/
def check_8fee1b776d0f_10 : Clause := .duty "因公共利益等原因确需变更的" "" "按照原审批程序报请批准并向社会公布"
theorem rule_8fee1b776d0f_10 (f : Key → Fact) :
    evaluate check_8fee1b776d0f_10 f = .opposed ↔ Opposed check_8fee1b776d0f_10 f :=
  opposed_iff _ _
example : probes check_8fee1b776d0f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第二十条（节选）　因公共利益等原因确需征收的，应当征得教育行政主管部门同意。
条件义务
-/
def check_8fee1b776d0f_20 : Clause := .duty "因公共利益等原因确需征收的" "" "征得教育行政主管部门同意"
theorem rule_8fee1b776d0f_20 (f : Key → Fact) :
    evaluate check_8fee1b776d0f_20 f = .opposed ↔ Opposed check_8fee1b776d0f_20 f :=
  opposed_iff _ _
example : probes check_8fee1b776d0f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十一条（节选）　开发建设单位未按照约定配套建设中小学校、幼儿园的，应当依法承担违约责任。
条件义务
-/
def check_8fee1b776d0f_31 : Clause := .duty "开发建设单位未按照约定配套建设中小学校、幼儿园的" "" "依法承担违约责任"
theorem rule_8fee1b776d0f_31 (f : Key → Fact) :
    evaluate check_8fee1b776d0f_31 f = .opposed ↔ Opposed check_8fee1b776d0f_31 f :=
  opposed_iff _ _
example : probes check_8fee1b776d0f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第二十四条（节选）　市、县级人民政府工业和信息化部门应当定期开展区域先进制造业发展环境评估，并向社会公布。
并列义务
-/
def check_d4e44bd3c51c_24 : Clause := .both "市、县级人民政府工业和信息化部门" "定期开展区域先进制造业发展环境评估" "向社会公布"
theorem rule_d4e44bd3c51c_24 (f : Key → Fact) :
    evaluate check_d4e44bd3c51c_24 f = .opposed ↔ Opposed check_d4e44bd3c51c_24 f :=
  opposed_iff _ _
example : probes check_d4e44bd3c51c_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十条（节选）　经批准拆除公共体育设施或者改变其功能、用途的，应当依法先行择地重建。
条件义务
-/
def check_1191758c33a3_30 : Clause := .duty "经批准拆除公共体育设施或者改变其功能、用途的" "" "依法先行择地重建"
theorem rule_1191758c33a3_30 (f : Key → Fact) :
    evaluate check_1191758c33a3_30 f = .opposed ↔ Opposed check_1191758c33a3_30 f :=
  opposed_iff _ _
example : probes check_1191758c33a3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十五条（节选）　城市公交专用道进行调整的，公安机关交通管理部门应当征求交通运输主管部门及城市公共汽车客运企业的意见。
条件义务
-/
def check_5d78b5f33c4b_15 : Clause := .duty "城市公交专用道进行调整的" "公安机关交通管理部门" "征求交通运输主管部门及城市公共汽车客运企业的意见"
theorem rule_5d78b5f33c4b_15 (f : Key → Fact) :
    evaluate check_5d78b5f33c4b_15 f = .opposed ↔ Opposed check_5d78b5f33c4b_15 f :=
  opposed_iff _ _
example : probes check_5d78b5f33c4b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十三条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_c0c1300d0bb2_13 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_c0c1300d0bb2_13 (f : Key → Fact) :
    evaluate check_c0c1300d0bb2_13 f = .opposed ↔ Opposed check_c0c1300d0bb2_13 f :=
  opposed_iff _ _
example : probes check_c0c1300d0bb2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五十二条（节选）　因社会公共利益确需移植古树名木的，应当按照国家和省市有关规定报批。
条件义务
-/
def check_c0c1300d0bb2_52 : Clause := .duty "因社会公共利益确需移植古树名木的" "" "按照国家和省市有关规定报批"
theorem rule_c0c1300d0bb2_52 (f : Key → Fact) :
    evaluate check_c0c1300d0bb2_52 f = .opposed ↔ Opposed check_c0c1300d0bb2_52 f :=
  opposed_iff _ _
example : probes check_c0c1300d0bb2_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十九条（节选）　堆放的物料可能对环境造成污染的，应当做好防尘降尘、防污措施。
条件义务
-/
def check_85481e54e05b_19 : Clause := .duty "堆放的物料可能对环境造成污染的" "" "做好防尘降尘、防污措施"
theorem rule_85481e54e05b_19 (f : Key → Fact) :
    evaluate check_85481e54e05b_19 f = .opposed ↔ Opposed check_85481e54e05b_19 f :=
  opposed_iff _ _
example : probes check_85481e54e05b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十四条（节选）　建设单位、施工单位或者运输单位处置建筑垃圾的，应当按照规定办理建筑垃圾处置核准手续。
条件义务
-/
def check_85481e54e05b_34 : Clause := .duty "建设单位、施工单位或者运输单位处置建筑垃圾的" "" "按照规定办理建筑垃圾处置核准手续"
theorem rule_85481e54e05b_34 (f : Key → Fact) :
    evaluate check_85481e54e05b_34 f = .opposed ↔ Opposed check_85481e54e05b_34 f :=
  opposed_iff _ _
example : probes check_85481e54e05b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十四条（节选）　实施市政基础设施更新改造的，应当完善道路网络、停车场、便民市场、环境卫生、供水、排水、供热、供电、供气等公共基础设施。
条件义务
-/
def check_37a0abc9ece6_24 : Clause := .duty "实施市政基础设施更新改造的" "" "完善道路网络、停车场、便民市场、环境卫生、供水、排水、供热、供电、供气等公共基础设施"
theorem rule_37a0abc9ece6_24 (f : Key → Fact) :
    evaluate check_37a0abc9ece6_24 f = .opposed ↔ Opposed check_37a0abc9ece6_24 f :=
  opposed_iff _ _
example : probes check_37a0abc9ece6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十八条（节选）　既有多层住宅需要加装电梯的，应当按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决。
条件义务
-/
def check_37a0abc9ece6_28 : Clause := .duty "既有多层住宅需要加装电梯的" "" "按照《中华人民共和国民法典》关于业主共同决定事项的规定进行表决"
theorem rule_37a0abc9ece6_28 (f : Key → Fact) :
    evaluate check_37a0abc9ece6_28 f = .opposed ↔ Opposed check_37a0abc9ece6_28 f :=
  opposed_iff _ _
example : probes check_37a0abc9ece6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第九条（节选）　对实名举报的，应当反馈处理结果等情况。
条件义务
-/
def check_a1c784951de7_9 : Clause := .duty "对实名举报的" "" "反馈处理结果等情况"
theorem rule_a1c784951de7_9 (f : Key → Fact) :
    evaluate check_a1c784951de7_9 f = .opposed ↔ Opposed check_a1c784951de7_9 f :=
  opposed_iff _ _
example : probes check_a1c784951de7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十八条（节选）　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
并列义务
-/
def check_a1c784951de7_28 : Clause := .both "施工单位" "在施工工地设置硬质围挡" "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施"
theorem rule_a1c784951de7_28 (f : Key → Fact) :
    evaluate check_a1c784951de7_28 f = .opposed ↔ Opposed check_a1c784951de7_28 f :=
  opposed_iff _ _
example : probes check_a1c784951de7_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第三十八条（节选）　排放油烟污染物的餐饮服务业经营者应当采取有效措施使污染物达标排放，并防止对附近居民的正常生活环境造成污染。
并列义务
-/
def check_a1c784951de7_38 : Clause := .both "排放油烟污染物的餐饮服务业经营者" "采取有效措施使污染物达标排放" "防止对附近居民的正常生活环境造成污染"
theorem rule_a1c784951de7_38 (f : Key → Fact) :
    evaluate check_a1c784951de7_38 f = .opposed ↔ Opposed check_a1c784951de7_38 f :=
  opposed_iff _ _
example : probes check_a1c784951de7_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十二条（节选）　文物行政主管部门应当向社会公示工业遗产保护责任人，并定期组织对工业遗产的保护情况进行检查评估。
并列义务
-/
def check_0f896e9abd33_22 : Clause := .both "文物行政主管部门" "向社会公示工业遗产保护责任人" "定期组织对工业遗产的保护情况进行检查评估"
theorem rule_0f896e9abd33_22 (f : Key → Fact) :
    evaluate check_0f896e9abd33_22 f = .opposed ↔ Opposed check_0f896e9abd33_22 f :=
  opposed_iff _ _
example : probes check_0f896e9abd33_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十四条（节选）　国有工业遗产、使用工业遗产保护经费的非国有工业遗产符合开放条件的，应当向公众开放。
条件义务
-/
def check_0f896e9abd33_34 : Clause := .duty "国有工业遗产、使用工业遗产保护经费的非国有工业遗产符合开放条件的" "" "向公众开放"
theorem rule_0f896e9abd33_34 (f : Key → Fact) :
    evaluate check_0f896e9abd33_34 f = .opposed ↔ Opposed check_0f896e9abd33_34 f :=
  opposed_iff _ _
example : probes check_0f896e9abd33_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第十一条（节选）　市、县级人民政府应当编制本行政区域的生态环境保护规划，并纳入国民经济和社会发展规划。
并列义务
-/
def check_78435a9a53f3_11 : Clause := .both "市、县级人民政府" "编制本行政区域的生态环境保护规划" "纳入国民经济和社会发展规划"
theorem rule_78435a9a53f3_11 (f : Key → Fact) :
    evaluate check_78435a9a53f3_11 f = .opposed ↔ Opposed check_78435a9a53f3_11 f :=
  opposed_iff _ _
example : probes check_78435a9a53f3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十五条（节选）　市、县级人民政府生态环境主管部门应当对畜禽养殖场、养殖小区污染防治情况进行监督检查，并加强对畜禽养殖环境污染的监测。
并列义务
-/
def check_78435a9a53f3_35 : Clause := .both "市、县级人民政府生态环境主管部门" "对畜禽养殖场、养殖小区污染防治情况进行监督检查" "加强对畜禽养殖环境污染的监测"
theorem rule_78435a9a53f3_35 (f : Key → Fact) :
    evaluate check_78435a9a53f3_35 f = .opposed ↔ Opposed check_78435a9a53f3_35 f :=
  opposed_iff _ _
example : probes check_78435a9a53f3_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十八条（节选）　市、县级人民政府及其有关部门应当主动向社会公开涉及促进职业教育产教融合的相关措施、优惠政策、办事指南，并按照简政放权、放管结合、优化服务的要求提高办理相关手续的效率。
并列义务
-/
def check_47a37fefe171_28 : Clause := .both "市、县级人民政府及其有关部门" "主动向社会公开涉及促进职业教育产教融合的相关措施、优惠政策、办事指南" "按照简政放权、放管结合、优化服务的要求提高办理相关手续的效率"
theorem rule_47a37fefe171_28 (f : Key → Fact) :
    evaluate check_47a37fefe171_28 f = .opposed ↔ Opposed check_47a37fefe171_28 f :=
  opposed_iff _ _
example : probes check_47a37fefe171_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
