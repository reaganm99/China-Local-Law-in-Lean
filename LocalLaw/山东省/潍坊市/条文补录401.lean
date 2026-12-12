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

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十二条（节选）　热线事项涉及多个承办单位的，市12345热线工作机构应当组织有关部门确定主办单位和协办单位。
条件义务
-/
def check_fd39b590c43e_22 : Clause := .duty "热线事项涉及多个承办单位的" "市12345热线工作机构" "组织有关部门确定主办单位和协办单位"
theorem rule_fd39b590c43e_22 (f : Key → Fact) :
    evaluate check_fd39b590c43e_22 f = .opposed ↔ Opposed check_fd39b590c43e_22 f :=
  opposed_iff _ _
example : probes check_fd39b590c43e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十三条（节选）　经研究仍不能解决的，应当提交市人民政府常务会议研究处理。
条件义务
-/
def check_fd39b590c43e_23 : Clause := .duty "经研究仍不能解决的" "" "提交市人民政府常务会议研究处理"
theorem rule_fd39b590c43e_23 (f : Key → Fact) :
    evaluate check_fd39b590c43e_23 f = .opposed ↔ Opposed check_fd39b590c43e_23 f :=
  opposed_iff _ _
example : probes check_fd39b590c43e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十七条（节选）　涉企保证金符合返还条件的，应当及时返还。
条件义务
-/
def check_a219ed69cdee_27 : Clause := .duty "涉企保证金符合返还条件的" "" "及时返还"
theorem rule_a219ed69cdee_27 (f : Key → Fact) :
    evaluate check_a219ed69cdee_27 f = .opposed ↔ Opposed check_a219ed69cdee_27 f :=
  opposed_iff _ _
example : probes check_a219ed69cdee_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十条（节选）　行政执法部门应当编制、公布年度行政检查计划，并按照计划实施行政检查。
并列义务
-/
def check_a219ed69cdee_30 : Clause := .both "行政执法部门" "编制、公布年度行政检查计划" "按照计划实施行政检查"
theorem rule_a219ed69cdee_30 (f : Key → Fact) :
    evaluate check_a219ed69cdee_30 f = .opposed ↔ Opposed check_a219ed69cdee_30 f :=
  opposed_iff _ _
example : probes check_a219ed69cdee_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第二十三条（节选）　举办国际性会展活动的，应当遵守国家的有关规定。
条件义务
-/
def check_f2fc287c1390_23 : Clause := .duty "举办国际性会展活动的" "" "遵守国家的有关规定"
theorem rule_f2fc287c1390_23 (f : Key → Fact) :
    evaluate check_f2fc287c1390_23 f = .opposed ↔ Opposed check_f2fc287c1390_23 f :=
  opposed_iff _ _
example : probes check_f2fc287c1390_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十一条（节选）　房地产开发企业委托供热企业承担用热设施保修责任的，应当按照约定向供热企业缴纳相应的维修费用。
条件义务
-/
def check_b895a1a5951d_11 : Clause := .duty "房地产开发企业委托供热企业承担用热设施保修责任的" "" "按照约定向供热企业缴纳相应的维修费用"
theorem rule_b895a1a5951d_11 (f : Key → Fact) :
    evaluate check_b895a1a5951d_11 f = .opposed ↔ Opposed check_b895a1a5951d_11 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十八条（节选）　住宅小区申请户数达到本小区总户数三分之二以上的，供热企业应当将住宅小区接入集中供热管网。
条件义务
-/
def check_b895a1a5951d_18 : Clause := .duty "住宅小区申请户数达到本小区总户数三分之二以上的" "供热企业" "将住宅小区接入集中供热管网"
theorem rule_b895a1a5951d_18 (f : Key → Fact) :
    evaluate check_b895a1a5951d_18 f = .opposed ↔ Opposed check_b895a1a5951d_18 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第二十八条（节选）　用户要求停止或者恢复供热的，应当在采暖期开始三十日前向供热企业提出申请并办理手续。
条件义务
-/
def check_b895a1a5951d_28 : Clause := .duty "用户要求停止或者恢复供热的" "" "在采暖期开始三十日前向供热企业提出申请并办理手续"
theorem rule_b895a1a5951d_28 (f : Key → Fact) :
    evaluate check_b895a1a5951d_28 f = .opposed ↔ Opposed check_b895a1a5951d_28 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十二条（节选）　需要入户检查的，供热企业应当征得用户同意并出示有效证件。
条件义务
-/
def check_b895a1a5951d_32 : Clause := .duty "需要入户检查的" "供热企业" "征得用户同意并出示有效证件"
theorem rule_b895a1a5951d_32 (f : Key → Fact) :
    evaluate check_b895a1a5951d_32 f = .opposed ↔ Opposed check_b895a1a5951d_32 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十五条（节选）　用户对检测结果无异议的，应当在检测记录上签字。
条件义务
-/
def check_b895a1a5951d_35 : Clause := .duty "用户对检测结果无异议的" "" "在检测记录上签字"
theorem rule_b895a1a5951d_35 (f : Key → Fact) :
    evaluate check_b895a1a5951d_35 f = .opposed ↔ Opposed check_b895a1a5951d_35 f :=
  opposed_iff _ _
example : probes check_b895a1a5951d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_644c50a64345_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_644c50a64345_27 (f : Key → Fact) :
    evaluate check_644c50a64345_27 f = .opposed ↔ Opposed check_644c50a64345_27 f :=
  opposed_iff _ _
example : probes check_644c50a64345_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_644c50a64345_35 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_644c50a64345_35 (f : Key → Fact) :
    evaluate check_644c50a64345_35 f = .opposed ↔ Opposed check_644c50a64345_35 f :=
  opposed_iff _ _
example : probes check_644c50a64345_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_644c50a64345_59 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_644c50a64345_59 (f : Key → Fact) :
    evaluate check_644c50a64345_59 f = .opposed ↔ Opposed check_644c50a64345_59 f :=
  opposed_iff _ _
example : probes check_644c50a64345_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十条（节选）　经批准为历史文化名城、名镇、名村的，应当保持其标准名称的相对稳定。
条件义务
-/
def check_25ca18dd5896_10 : Clause := .duty "经批准为历史文化名城、名镇、名村的" "" "保持其标准名称的相对稳定"
theorem rule_25ca18dd5896_10 (f : Key → Fact) :
    evaluate check_25ca18dd5896_10 f = .opposed ↔ Opposed check_25ca18dd5896_10 f :=
  opposed_iff _ _
example : probes check_25ca18dd5896_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十一条（节选）　单位或者个人对保护责任人的确定提出异议的，县（市、区）人民政府应当根据举证情况决定是否予以调整。
条件义务
-/
def check_25ca18dd5896_21 : Clause := .duty "单位或者个人对保护责任人的确定提出异议的" "县（市、区）人民政府" "根据举证情况决定是否予以调整"
theorem rule_25ca18dd5896_21 (f : Key → Fact) :
    evaluate check_25ca18dd5896_21 f = .opposed ↔ Opposed check_25ca18dd5896_21 f :=
  opposed_iff _ _
example : probes check_25ca18dd5896_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十三条（节选）　未完成调查评估的，不得开展征收、收储工作。
条件禁止
-/
def check_25ca18dd5896_23 : Clause := .ban "未完成调查评估的" "" "开展征收、收储工作"
theorem rule_25ca18dd5896_23 (f : Key → Fact) :
    evaluate check_25ca18dd5896_23 f = .opposed ↔ Opposed check_25ca18dd5896_23 f :=
  opposed_iff _ _
example : probes check_25ca18dd5896_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十二条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_4dd4e4997210_12 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_4dd4e4997210_12 (f : Key → Fact) :
    evaluate check_4dd4e4997210_12 f = .opposed ↔ Opposed check_4dd4e4997210_12 f :=
  opposed_iff _ _
example : probes check_4dd4e4997210_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第七条（节选）　新建、改建、扩建用煤项目的，应当实行煤炭的等量或者减量替代。
条件义务
-/
def check_141d49870ee7_7 : Clause := .duty "新建、改建、扩建用煤项目的" "" "实行煤炭的等量或者减量替代"
theorem rule_141d49870ee7_7 (f : Key → Fact) :
    evaluate check_141d49870ee7_7 f = .opposed ↔ Opposed check_141d49870ee7_7 f :=
  opposed_iff _ _
example : probes check_141d49870ee7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十四条（节选）　已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的，所在地县（市、区）人民政府应当通过新建、改建、购置、置换、租赁等方式配置社区养老服务设施。
条件义务
-/
def check_00a3dc253861_14 : Clause := .duty "已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的" "所在地县（市、区）人民政府" "通过新建、改建、购置、置换、租赁等方式配置社区养老服务设施"
theorem rule_00a3dc253861_14 (f : Key → Fact) :
    evaluate check_00a3dc253861_14 f = .opposed ↔ Opposed check_00a3dc253861_14 f :=
  opposed_iff _ _
example : probes check_00a3dc253861_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第二条（节选）　市、县（市、区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，并将志愿服务事业发展经费列入本级财政预算。
并列义务
-/
def check_b454a8964a22_2 : Clause := .both "市、县（市、区）人民政府" "将志愿服务事业纳入国民经济和社会发展规划" "将志愿服务事业发展经费列入本级财政预算"
theorem rule_b454a8964a22_2 (f : Key → Fact) :
    evaluate check_b454a8964a22_2 f = .opposed ↔ Opposed check_b454a8964a22_2 f :=
  opposed_iff _ _
example : probes check_b454a8964a22_2 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第十八条（节选）　经批准同意迁移或者拆除不可移动文物的，建设单位应当会同文化和旅游部门做好测绘、摄像和文字记录等资料收集工作。
条件义务
-/
def check_5ff8c5397f83_18 : Clause := .duty "经批准同意迁移或者拆除不可移动文物的" "建设单位" "会同文化和旅游部门做好测绘、摄像和文字记录等资料收集工作"
theorem rule_5ff8c5397f83_18 (f : Key → Fact) :
    evaluate check_5ff8c5397f83_18 f = .opposed ↔ Opposed check_5ff8c5397f83_18 f :=
  opposed_iff _ _
example : probes check_5ff8c5397f83_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十条（节选）　因公共利益或者国家安全需要提前收回海域使用权的，应当根据海域使用权人未使用的年限和海域的实际情况等给予相应的补偿。
条件义务
-/
def check_ffb29b320ede_10 : Clause := .duty "因公共利益或者国家安全需要提前收回海域使用权的" "" "根据海域使用权人未使用的年限和海域的实际情况等给予相应的补偿"
theorem rule_ffb29b320ede_10 (f : Key → Fact) :
    evaluate check_ffb29b320ede_10 f = .opposed ↔ Opposed check_ffb29b320ede_10 f :=
  opposed_iff _ _
example : probes check_ffb29b320ede_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十二条（节选）　海洋牧场需要配套建设岸基设施、休闲渔业码头、游客服务中心等功能设施的，市、沿海县级人民政府应当依法对海洋牧场配套设施用地给予支持。
条件义务
-/
def check_ffb29b320ede_12 : Clause := .duty "海洋牧场需要配套建设岸基设施、休闲渔业码头、游客服务中心等功能设施的" "市、沿海县级人民政府" "依法对海洋牧场配套设施用地给予支持"
theorem rule_ffb29b320ede_12 (f : Key → Fact) :
    evaluate check_ffb29b320ede_12 f = .opposed ↔ Opposed check_ffb29b320ede_12 f :=
  opposed_iff _ _
example : probes check_ffb29b320ede_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十二条（节选）　自然人、法人或者非法人组织在海洋牧场内开展海洋生物增殖放流活动的，应当严格按照水生生物增殖放流相关规定执行。
条件义务
-/
def check_ffb29b320ede_22 : Clause := .duty "自然人、法人或者非法人组织在海洋牧场内开展海洋生物增殖放流活动的" "" "严格按照水生生物增殖放流相关规定执行"
theorem rule_ffb29b320ede_22 (f : Key → Fact) :
    evaluate check_ffb29b320ede_22 f = .opposed ↔ Opposed check_ffb29b320ede_22 f :=
  opposed_iff _ _
example : probes check_ffb29b320ede_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十八条（节选）　有关行政主管部门应当依法及时查处，并为举报人保密。
并列义务
-/
def check_ffb29b320ede_28 : Clause := .both "有关行政主管部门" "依法及时查处" "为举报人保密"
theorem rule_ffb29b320ede_28 (f : Key → Fact) :
    evaluate check_ffb29b320ede_28 f = .opposed ↔ Opposed check_ffb29b320ede_28 f :=
  opposed_iff _ _
example : probes check_ffb29b320ede_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当组织有关部门编制消防专项规划，并纳入国土空间规划。
并列义务
-/
def check_7e65bc0b89c6_22 : Clause := .both "市、县（市、区）人民政府" "组织有关部门编制消防专项规划" "纳入国土空间规划"
theorem rule_7e65bc0b89c6_22 (f : Key → Fact) :
    evaluate check_7e65bc0b89c6_22 f = .opposed ↔ Opposed check_7e65bc0b89c6_22 f :=
  opposed_iff _ _
example : probes check_7e65bc0b89c6_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十四条（节选）　短时期内难以消除的，应当采取增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道等措施。
条件义务
-/
def check_7e65bc0b89c6_24 : Clause := .duty "短时期内难以消除的" "" "采取增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道等措施"
theorem rule_7e65bc0b89c6_24 (f : Key → Fact) :
    evaluate check_7e65bc0b89c6_24 f = .opposed ↔ Opposed check_7e65bc0b89c6_24 f :=
  opposed_iff _ _
example : probes check_7e65bc0b89c6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十三条（节选）　修建道路以及停电、停水、截断通信线路有可能影响消防队灭火救援的，有关单位应当事先通知当地消防救援机构。
条件义务
-/
def check_7e65bc0b89c6_43 : Clause := .duty "修建道路以及停电、停水、截断通信线路有可能影响消防队灭火救援的" "有关单位" "事先通知当地消防救援机构"
theorem rule_7e65bc0b89c6_43 (f : Key → Fact) :
    evaluate check_7e65bc0b89c6_43 f = .opposed ↔ Opposed check_7e65bc0b89c6_43 f :=
  opposed_iff _ _
example : probes check_7e65bc0b89c6_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第五条（节选）　需要变更燃气专项规划的，应当按照原审批程序重新报批。
条件义务
-/
def check_bfa8c2f07ff7_5 : Clause := .duty "需要变更燃气专项规划的" "" "按照原审批程序重新报批"
theorem rule_bfa8c2f07ff7_5 (f : Key → Fact) :
    evaluate check_bfa8c2f07ff7_5 f = .opposed ↔ Opposed check_bfa8c2f07ff7_5 f :=
  opposed_iff _ _
example : probes check_bfa8c2f07ff7_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十条（节选）　有关部门应当对投诉举报的内容及时调查核实、依法处理，并按照规定予以回复。
并列义务
-/
def check_979647aa11db_10 : Clause := .both "有关部门" "对投诉举报的内容及时调查核实、依法处理" "按照规定予以回复"
theorem rule_979647aa11db_10 (f : Key → Fact) :
    evaluate check_979647aa11db_10 f = .opposed ↔ Opposed check_979647aa11db_10 f :=
  opposed_iff _ _
example : probes check_979647aa11db_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十九条（节选）　物业服务区域内依法配建的人防工程平时用作停车位的，建设单位不得出售或变相出售、附赠。
条件禁止
-/
def check_979647aa11db_19 : Clause := .ban "物业服务区域内依法配建的人防工程平时用作停车位的" "建设单位" "出售或变相出售、附赠"
theorem rule_979647aa11db_19 (f : Key → Fact) :
    evaluate check_979647aa11db_19 f = .opposed ↔ Opposed check_979647aa11db_19 f :=
  opposed_iff _ _
example : probes check_979647aa11db_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十条（节选）　依照法律法规规定需要办理审批手续的，应当经相关行政主管部门批准。
条件义务
-/
def check_979647aa11db_20 : Clause := .duty "依照法律法规规定需要办理审批手续的" "" "经相关行政主管部门批准"
theorem rule_979647aa11db_20 (f : Key → Fact) :
    evaluate check_979647aa11db_20 f = .opposed ↔ Opposed check_979647aa11db_20 f :=
  opposed_iff _ _
example : probes check_979647aa11db_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十二条（节选）　业主转让、出租住宅物业专有部分、设立居住权或者依法改变共有部分用途的，应当十五日内告知物业服务人。
条件义务
-/
def check_979647aa11db_62 : Clause := .duty "业主转让、出租住宅物业专有部分、设立居住权或者依法改变共有部分用途的" "" "十五日内告知物业服务人"
theorem rule_979647aa11db_62 (f : Key → Fact) :
    evaluate check_979647aa11db_62 f = .opposed ↔ Opposed check_979647aa11db_62 f :=
  opposed_iff _ _
example : probes check_979647aa11db_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第十一条（节选）　改造单位应当更换电梯产品铭牌，并承担电梯制造单位的义务。
并列义务
-/
def check_fc4a37c559f5_11 : Clause := .both "改造单位" "更换电梯产品铭牌" "承担电梯制造单位的义务"
theorem rule_fc4a37c559f5_11 (f : Key → Fact) :
    evaluate check_fc4a37c559f5_11 f = .opposed ↔ Opposed check_fc4a37c559f5_11 f :=
  opposed_iff _ _
example : probes check_fc4a37c559f5_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第十六条（节选）　购买剧毒、高毒农药的，应当出示居民身份证和本单位出具的合法用途说明。
条件义务
-/
def check_0f345feee653_16 : Clause := .duty "购买剧毒、高毒农药的" "" "出示居民身份证和本单位出具的合法用途说明"
theorem rule_0f345feee653_16 (f : Key → Fact) :
    evaluate check_0f345feee653_16 f = .opposed ↔ Opposed check_0f345feee653_16 f :=
  opposed_iff _ _
example : probes check_0f345feee653_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第二十四条（节选）　自然资源和规划、城市管理、住房城乡建设、发展改革、卫生健康、海关、烟草专卖等单位应当加强对本系统采购和使用剧毒、高毒农药的监督管理，并及时将本系统采购和使用剧毒、高毒农药情况报送同级农业农村主管部门。
并列义务
-/
def check_0f345feee653_24 : Clause := .both "自然资源和规划、城市管理、住房城乡建设、发展改革、卫生健康、海关、烟草专卖等单位" "加强对本系统采购和使用剧毒、高毒农药的监督管理" "及时将本系统采购和使用剧毒、高毒农药情况报送同级农业农村主管部门"
theorem rule_0f345feee653_24 (f : Key → Fact) :
    evaluate check_0f345feee653_24 f = .opposed ↔ Opposed check_0f345feee653_24 f :=
  opposed_iff _ _
example : probes check_0f345feee653_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十二条（节选）　市、县（市、区）人民政府应当合理划定列入保护名录的不可移动红色文化资源保护范围，并予以公布。
并列义务
-/
def check_0aed0c475d80_12 : Clause := .both "市、县（市、区）人民政府" "合理划定列入保护名录的不可移动红色文化资源保护范围" "予以公布"
theorem rule_0aed0c475d80_12 (f : Key → Fact) :
    evaluate check_0aed0c475d80_12 f = .opposed ↔ Opposed check_0aed0c475d80_12 f :=
  opposed_iff _ _
example : probes check_0aed0c475d80_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第九条（节选）　提供虚假材料的，应当承担相应的法律责任。
条件义务
-/
def check_3b38080ff161_9 : Clause := .duty "提供虚假材料的" "" "承担相应的法律责任"
theorem rule_3b38080ff161_9 (f : Key → Fact) :
    evaluate check_3b38080ff161_9 f = .opposed ↔ Opposed check_3b38080ff161_9 f :=
  opposed_iff _ _
example : probes check_3b38080ff161_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十八条（节选）　道路沿线大型建筑改为商场、会展、娱乐、餐饮、学校等可能影响道路交通的，有关部门应当在批准前征求公安机关交通管理部门的意见。
条件义务
-/
def check_3b38080ff161_18 : Clause := .duty "道路沿线大型建筑改为商场、会展、娱乐、餐饮、学校等可能影响道路交通的" "有关部门" "在批准前征求公安机关交通管理部门的意见"
theorem rule_3b38080ff161_18 (f : Key → Fact) :
    evaluate check_3b38080ff161_18 f = .opposed ↔ Opposed check_3b38080ff161_18 f :=
  opposed_iff _ _
example : probes check_3b38080ff161_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十三条（节选）　设置或者调整公交站点的，应当征求公安机关交通管理部门和周边居民的意见。
条件义务
-/
def check_3b38080ff161_33 : Clause := .duty "设置或者调整公交站点的" "" "征求公安机关交通管理部门和周边居民的意见"
theorem rule_3b38080ff161_33 (f : Key → Fact) :
    evaluate check_3b38080ff161_33 f = .opposed ↔ Opposed check_3b38080ff161_33 f :=
  opposed_iff _ _
example : probes check_3b38080ff161_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第六条（节选）　任何单位和个人发现灾害征兆和防汛抗旱工程设施险情的，应当立即向当地人民政府、有关部门报告。
条件义务
-/
def check_a186eceadbeb_6 : Clause := .duty "任何单位和个人发现灾害征兆和防汛抗旱工程设施险情的" "" "立即向当地人民政府、有关部门报告"
theorem rule_a186eceadbeb_6 (f : Key → Fact) :
    evaluate check_a186eceadbeb_6 f = .opposed ↔ Opposed check_a186eceadbeb_6 f :=
  opposed_iff _ _
example : probes check_a186eceadbeb_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潍坊市防汛抗旱规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd
原文节选
第七条（节选）　防汛抗旱指挥机构和有关部门应当及时向社会公众发布预警信息，并将预警信息通知基层防汛抗旱责任人。
并列义务
-/
def check_a186eceadbeb_7 : Clause := .both "防汛抗旱指挥机构和有关部门" "及时向社会公众发布预警信息" "将预警信息通知基层防汛抗旱责任人"
theorem rule_a186eceadbeb_7 (f : Key → Fact) :
    evaluate check_a186eceadbeb_7 f = .opposed ↔ Opposed check_a186eceadbeb_7 f :=
  opposed_iff _ _
example : probes check_a186eceadbeb_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
