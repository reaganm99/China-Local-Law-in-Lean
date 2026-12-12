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

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第二十五条（节选）　发现有涉嫌违法犯罪行为的，应当立即报告公安机关。
条件义务
-/
def check_f379102c28b8_25 : Clause := .duty "发现有涉嫌违法犯罪行为的" "" "立即报告公安机关"
theorem rule_f379102c28b8_25 (f : Key → Fact) :
    evaluate check_f379102c28b8_25 f = .opposed ↔ Opposed check_f379102c28b8_25 f :=
  opposed_iff _ _
example : probes check_f379102c28b8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十八条（节选）　县（市、区）人民政府应当完善传统村落道路、供水供电、通信、公共照明、生活垃圾和污水处理等基础设施，并与传统村落整体风貌相协调。
并列义务
-/
def check_1e79e6de61e2_18 : Clause := .both "县（市、区）人民政府" "完善传统村落道路、供水供电、通信、公共照明、生活垃圾和污水处理等基础设施" "与传统村落整体风貌相协调"
theorem rule_1e79e6de61e2_18 (f : Key → Fact) :
    evaluate check_1e79e6de61e2_18 f = .opposed ↔ Opposed check_1e79e6de61e2_18 f :=
  opposed_iff _ _
example : probes check_1e79e6de61e2_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第十三条（节选）　范围发生变动的，应当及时修订化工园区总体规划、产业规划等相关规划。
条件义务
-/
def check_e048c72abd64_13 : Clause := .duty "范围发生变动的" "" "及时修订化工园区总体规划、产业规划等相关规划"
theorem rule_e048c72abd64_13 (f : Key → Fact) :
    evaluate check_e048c72abd64_13 f = .opposed ↔ Opposed check_e048c72abd64_13 f :=
  opposed_iff _ _
example : probes check_e048c72abd64_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第二十九条（节选）　市域外注册的危险化学品道路运输车辆在本市从事危险化学品运输累计三个月以上的，承运人、托运人或者危险化学品购买以及销售单位应当将承运企业资质、危险化学品品名和数量、运输路线和时间等情况向本市、县（市）人民政府交通运输部门报告并接受其监督。
条件义务
-/
def check_e048c72abd64_29 : Clause := .duty "市域外注册的危险化学品道路运输车辆在本市从事危险化学品运输累计三个月以上的" "承运人、托运人或者危险化学品购买以及销售单位" "将承运企业资质、危险化学品品名和数量、运输路线和时间等情况向本市、县（市）人民政府交通运输部门报告并接受其监督"
theorem rule_e048c72abd64_29 (f : Key → Fact) :
    evaluate check_e048c72abd64_29 f = .opposed ↔ Opposed check_e048c72abd64_29 f :=
  opposed_iff _ _
example : probes check_e048c72abd64_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第四十条（节选）　危险化学品生产、储存以及使用危险化学品从事生产的单位应当将有关事故风险的性质、危害、影响范围和应急措施向可能受到事故影响的区域公开，并及时更新有关信息。
并列义务
-/
def check_e048c72abd64_40 : Clause := .both "危险化学品生产、储存以及使用危险化学品从事生产的单位" "将有关事故风险的性质、危害、影响范围和应急措施向可能受到事故影响的区域公开" "及时更新有关信息"
theorem rule_e048c72abd64_40 (f : Key → Fact) :
    evaluate check_e048c72abd64_40 f = .opposed ↔ Opposed check_e048c72abd64_40 f :=
  opposed_iff _ _
example : probes check_e048c72abd64_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三十九条（节选）　当事人拒绝签名、盖章或者不在现场的，执法人员应当写明情况或者由有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章。
条件义务
-/
def check_574d7433afa3_39 : Clause := .duty "当事人拒绝签名、盖章或者不在现场的" "执法人员" "写明情况或者由有关基层组织、所在单位的代表、无利害关系的见证人签名或者盖章"
theorem rule_574d7433afa3_39 (f : Key → Fact) :
    evaluate check_574d7433afa3_39 f = .opposed ↔ Opposed check_574d7433afa3_39 f :=
  opposed_iff _ _
example : probes check_574d7433afa3_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第三十三条（节选）　机动货车、工程车等重型车辆因建设需要进入风景名胜区的，应当达到密闭化运输要求。
条件义务
-/
def check_1477b432ceba_33 : Clause := .duty "机动货车、工程车等重型车辆因建设需要进入风景名胜区的" "" "达到密闭化运输要求"
theorem rule_1477b432ceba_33 (f : Key → Fact) :
    evaluate check_1477b432ceba_33 f = .opposed ↔ Opposed check_1477b432ceba_33 f :=
  opposed_iff _ _
example : probes check_1477b432ceba_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第二十条（节选）　学校应当开展文明行为、文明礼仪教育，并治理校园内的不文明行为。
并列义务
-/
def check_85609d084b91_20 : Clause := .both "学校" "开展文明行为、文明礼仪教育" "治理校园内的不文明行为"
theorem rule_85609d084b91_20 (f : Key → Fact) :
    evaluate check_85609d084b91_20 f = .opposed ↔ Opposed check_85609d084b91_20 f :=
  opposed_iff _ _
example : probes check_85609d084b91_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三十二条（节选）　固体废物污染环境、破坏生态的，应当按照有关规定开展生态环境损害赔偿工作。
条件义务
-/
def check_2460bbe74fb5_32 : Clause := .duty "固体废物污染环境、破坏生态的" "" "按照有关规定开展生态环境损害赔偿工作"
theorem rule_2460bbe74fb5_32 (f : Key → Fact) :
    evaluate check_2460bbe74fb5_32 f = .opposed ↔ Opposed check_2460bbe74fb5_32 f :=
  opposed_iff _ _
example : probes check_2460bbe74fb5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第十三条（节选）　生态环境部门应当向社会公布本行政区域内的机动车排放检验机构名录和联系方式，并及时更新。
并列义务
-/
def check_610e69c3c7a6_13 : Clause := .both "生态环境部门" "向社会公布本行政区域内的机动车排放检验机构名录和联系方式" "及时更新"
theorem rule_610e69c3c7a6_13 (f : Key → Fact) :
    evaluate check_610e69c3c7a6_13 f = .opposed ↔ Opposed check_610e69c3c7a6_13 f :=
  opposed_iff _ _
example : probes check_610e69c3c7a6_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第十八条（节选）　港口码头经营人应当将岸电设施主要技术参数、分布位置等信息向交通运输部门备案，并向社会公开。
并列义务
-/
def check_610e69c3c7a6_18 : Clause := .both "港口码头经营人" "将岸电设施主要技术参数、分布位置等信息向交通运输部门备案" "向社会公开"
theorem rule_610e69c3c7a6_18 (f : Key → Fact) :
    evaluate check_610e69c3c7a6_18 f = .opposed ↔ Opposed check_610e69c3c7a6_18 f :=
  opposed_iff _ _
example : probes check_610e69c3c7a6_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第七条（节选）　确需对风景区规划内容进行变更的，应当按照原批准程序办理相关手续。
条件义务
-/
def check_fd76dc0af5b4_7 : Clause := .duty "确需对风景区规划内容进行变更的" "" "按照原批准程序办理相关手续"
theorem rule_fd76dc0af5b4_7 (f : Key → Fact) :
    evaluate check_fd76dc0af5b4_7 f = .opposed ↔ Opposed check_fd76dc0af5b4_7 f :=
  opposed_iff _ _
example : probes check_fd76dc0af5b4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十三条（节选）　取得特许猎捕证的，应当按照特许猎捕证规定的数量、地点、期限、工具和方法进行捕捉。
条件义务
-/
def check_e3b24f71ce2e_13 : Clause := .duty "取得特许猎捕证的" "" "按照特许猎捕证规定的数量、地点、期限、工具和方法进行捕捉"
theorem rule_e3b24f71ce2e_13 (f : Key → Fact) :
    evaluate check_e3b24f71ce2e_13 f = .opposed ↔ Opposed check_e3b24f71ce2e_13 f :=
  opposed_iff _ _
example : probes check_e3b24f71ce2e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十五条（节选）　因科学研究、人工繁育、展示等特殊情况需要出售、购买、利用、加工、运输、携带、寄递长江江豚及其制品的，应当按照国家有关规定获得批准。
条件义务
-/
def check_e3b24f71ce2e_15 : Clause := .duty "因科学研究、人工繁育、展示等特殊情况需要出售、购买、利用、加工、运输、携带、寄递长江江豚及其制品的" "" "按照国家有关规定获得批准"
theorem rule_e3b24f71ce2e_15 (f : Key → Fact) :
    evaluate check_e3b24f71ce2e_15 f = .opposed ↔ Opposed check_e3b24f71ce2e_15 f :=
  opposed_iff _ _
example : probes check_e3b24f71ce2e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
