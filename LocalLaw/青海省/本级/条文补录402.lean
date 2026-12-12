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

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第九条（节选）　法律、行政法规、国务院决定、地方性法规或者省人民政府规章未设定行政许可事项的，行政许可实施机关不得以备案、登记、年检、监制、认定、认证、审定等形式变相实施行政许可。
条件禁止
-/
def check_3b67ee5ada2f_9 : Clause := .ban "法律、行政法规、国务院决定、地方性法规或者省人民政府规章未设定行政许可事项的" "行政许可实施机关" "以备案、登记、年检、监制、认定、认证、审定等形式变相实施行政许可"
theorem rule_3b67ee5ada2f_9 (f : Key → Fact) :
    evaluate check_3b67ee5ada2f_9 f = .opposed ↔ Opposed check_3b67ee5ada2f_9 f :=
  opposed_iff _ _
example : probes check_3b67ee5ada2f_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十九条（节选）　道路危险货物运输企业异地经营累计三个月以上的，应当向经营地设区的市、州道路运输管理机构备案并接受其监管。
条件义务
-/
def check_2b44766a6920_29 : Clause := .duty "道路危险货物运输企业异地经营累计三个月以上的" "" "向经营地设区的市、州道路运输管理机构备案并接受其监管"
theorem rule_2b44766a6920_29 (f : Key → Fact) :
    evaluate check_2b44766a6920_29 f = .opposed ↔ Opposed check_2b44766a6920_29 f :=
  opposed_iff _ _
example : probes check_2b44766a6920_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十六条（节选）　邮政企业设置邮政营业场所或者变更营业场所地址的，应当事先书面告知邮政管理部门。
条件义务
-/
def check_66dc5d6ff3a0_16 : Clause := .duty "邮政企业设置邮政营业场所或者变更营业场所地址的" "" "事先书面告知邮政管理部门"
theorem rule_66dc5d6ff3a0_16 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_16 f = .opposed ↔ Opposed check_66dc5d6ff3a0_16 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十七条（节选）　地名地址发生变更的，地名管理部门应当及时通知邮政企业。
条件义务
-/
def check_66dc5d6ff3a0_17 : Clause := .duty "地名地址发生变更的" "地名管理部门" "及时通知邮政企业"
theorem rule_66dc5d6ff3a0_17 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_17 f = .opposed ↔ Opposed check_66dc5d6ff3a0_17 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十二条（节选）　邮政企业、邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的，应当依照法律、法规规定或者签订的协议采取补救措施或者承担赔偿责任。
条件义务
-/
def check_66dc5d6ff3a0_22 : Clause := .duty "邮政企业、邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的" "" "依照法律、法规规定或者签订的协议采取补救措施或者承担赔偿责任"
theorem rule_66dc5d6ff3a0_22 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_22 f = .opposed ↔ Opposed check_66dc5d6ff3a0_22 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十七条（节选）　经营快递业务的企业设立分支机构或者合并、分立的，应当向邮政管理部门备案。
条件义务
-/
def check_66dc5d6ff3a0_27 : Clause := .duty "经营快递业务的企业设立分支机构或者合并、分立的" "" "向邮政管理部门备案"
theorem rule_66dc5d6ff3a0_27 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_27 f = .opposed ↔ Opposed check_66dc5d6ff3a0_27 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十三条（节选）　人工繁育国家重点保护野生动物的，应当按照国家有关规定执行。
条件义务
-/
def check_3080f840915f_13 : Clause := .duty "人工繁育国家重点保护野生动物的" "" "按照国家有关规定执行"
theorem rule_3080f840915f_13 (f : Key → Fact) :
    evaluate check_3080f840915f_13 f = .opposed ↔ Opposed check_3080f840915f_13 f :=
  opposed_iff _ _
example : probes check_3080f840915f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十四条（节选）　因物种保护目的确需采用野外种源的，应当遵守有关猎捕野生动物法律法规的规定。
条件义务
-/
def check_3080f840915f_14 : Clause := .duty "因物种保护目的确需采用野外种源的" "" "遵守有关猎捕野生动物法律法规的规定"
theorem rule_3080f840915f_14 (f : Key → Fact) :
    evaluate check_3080f840915f_14 f = .opposed ↔ Opposed check_3080f840915f_14 f :=
  opposed_iff _ _
example : probes check_3080f840915f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十二条（节选）　市（州）人民政府地震工作主管部门应当定期召开震情会商会，并将震情会商意见报省地震工作主管部门。
并列义务
-/
def check_53400582515a_22 : Clause := .both "市（州）人民政府地震工作主管部门" "定期召开震情会商会" "将震情会商意见报省地震工作主管部门"
theorem rule_53400582515a_22 (f : Key → Fact) :
    evaluate check_53400582515a_22 f = .opposed ↔ Opposed check_53400582515a_22 f :=
  opposed_iff _ _
example : probes check_53400582515a_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十二条（节选）　执收单位或者受委托单位依法当场收取的，应当在规定期限内及时足额缴入非税收入账户。
条件义务
-/
def check_a90a90ede142_12 : Clause := .duty "执收单位或者受委托单位依法当场收取的" "" "在规定期限内及时足额缴入非税收入账户"
theorem rule_a90a90ede142_12 (f : Key → Fact) :
    evaluate check_a90a90ede142_12 f = .opposed ↔ Opposed check_a90a90ede142_12 f :=
  opposed_iff _ _
example : probes check_a90a90ede142_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十四条（节选）　预算调整方案未获得通过的，本级人民政府不得调整预算。
条件禁止
-/
def check_0da8de37db15_34 : Clause := .ban "预算调整方案未获得通过的" "本级人民政府" "调整预算"
theorem rule_0da8de37db15_34 (f : Key → Fact) :
    evaluate check_0da8de37db15_34 f = .opposed ↔ Opposed check_0da8de37db15_34 f :=
  opposed_iff _ _
example : probes check_0da8de37db15_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十五条（节选）　涉及征收土地的，自然资源管理部门应当优先安排易地安置用地。
条件义务
-/
def check_138ffd036f79_15 : Clause := .duty "涉及征收土地的" "自然资源管理部门" "优先安排易地安置用地"
theorem rule_138ffd036f79_15 (f : Key → Fact) :
    evaluate check_138ffd036f79_15 f = .opposed ↔ Opposed check_138ffd036f79_15 f :=
  opposed_iff _ _
example : probes check_138ffd036f79_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十四条（节选）　高速公路服务区所在地县级以上人民政府市场监管、生态环境、卫生健康、商务等部门应当依法对高速公路服务区经营活动进行监督管理，并在高速公路服务区公布举报投诉电话。
并列义务
-/
def check_32250ed8d37c_34 : Clause := .both "高速公路服务区所在地县级以上人民政府市场监管、生态环境、卫生健康、商务等部门" "依法对高速公路服务区经营活动进行监督管理" "在高速公路服务区公布举报投诉电话"
theorem rule_32250ed8d37c_34 (f : Key → Fact) :
    evaluate check_32250ed8d37c_34 f = .opposed ↔ Opposed check_32250ed8d37c_34 f :=
  opposed_iff _ _
example : probes check_32250ed8d37c_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十五条（节选）　相邻两个服务区、停车区同时中断部分服务的，服务区经营者应当做好应急服务保障工作。
条件义务
-/
def check_32250ed8d37c_35 : Clause := .duty "相邻两个服务区、停车区同时中断部分服务的" "服务区经营者" "做好应急服务保障工作"
theorem rule_32250ed8d37c_35 (f : Key → Fact) :
    evaluate check_32250ed8d37c_35 f = .opposed ↔ Opposed check_32250ed8d37c_35 f :=
  opposed_iff _ _
example : probes check_32250ed8d37c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
