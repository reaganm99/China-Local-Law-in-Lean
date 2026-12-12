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

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第二十条（节选）　铜仁古城内建（构）筑物、道路、管线和其他公共设施确需维护、修缮的，建设单位应当依法向有关部门办理相关手续。
条件义务
-/
def check_4e55d11009e5_20 : Clause := .duty "铜仁古城内建（构）筑物、道路、管线和其他公共设施确需维护、修缮的" "建设单位" "依法向有关部门办理相关手续"
theorem rule_4e55d11009e5_20 (f : Key → Fact) :
    evaluate check_4e55d11009e5_20 f = .opposed ↔ Opposed check_4e55d11009e5_20 f :=
  opposed_iff _ _
example : probes check_4e55d11009e5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十八条（节选）　因实施山体保护措施致使权利人合法权益受到损害的，应当依法给予相应补偿。
条件义务
-/
def check_aa4f062b9e25_18 : Clause := .duty "因实施山体保护措施致使权利人合法权益受到损害的" "" "依法给予相应补偿"
theorem rule_aa4f062b9e25_18 (f : Key → Fact) :
    evaluate check_aa4f062b9e25_18 f = .opposed ↔ Opposed check_aa4f062b9e25_18 f :=
  opposed_iff _ _
example : probes check_aa4f062b9e25_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文节选
第十八条（节选）　相关部门应当及时核查举报事项，并告知举报人核查结果。
并列义务
-/
def check_f8ee2873cc6e_18 : Clause := .both "相关部门" "及时核查举报事项" "告知举报人核查结果"
theorem rule_f8ee2873cc6e_18 (f : Key → Fact) :
    evaluate check_f8ee2873cc6e_18 f = .opposed ↔ Opposed check_f8ee2873cc6e_18 f :=
  opposed_iff _ _
example : probes check_f8ee2873cc6e_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十一条（节选）　不能按时提请审议的，应当向主任会议提出书面说明。
条件义务
-/
def check_dfa8fd5d6c45_11 : Clause := .duty "不能按时提请审议的" "" "向主任会议提出书面说明"
theorem rule_dfa8fd5d6c45_11 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_11 f = .opposed ↔ Opposed check_dfa8fd5d6c45_11 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_dfa8fd5d6c45_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_dfa8fd5d6c45_27 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_27 f = .opposed ↔ Opposed check_dfa8fd5d6c45_27 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十三条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈。
条件义务
-/
def check_dfa8fd5d6c45_33 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "予以反馈"
theorem rule_dfa8fd5d6c45_33 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_33 f = .opposed ↔ Opposed check_dfa8fd5d6c45_33 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_dfa8fd5d6c45_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_dfa8fd5d6c45_35 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_35 f = .opposed ↔ Opposed check_dfa8fd5d6c45_35 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，市人民政府应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_dfa8fd5d6c45_50 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "市人民政府" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_dfa8fd5d6c45_50 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_50 f = .opposed ↔ Opposed check_dfa8fd5d6c45_50 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十一条（节选）　市人民政府未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_dfa8fd5d6c45_51 : Clause := .duty "市人民政府未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_dfa8fd5d6c45_51 (f : Key → Fact) :
    evaluate check_dfa8fd5d6c45_51 f = .opposed ↔ Opposed check_dfa8fd5d6c45_51 f :=
  opposed_iff _ _
example : probes check_dfa8fd5d6c45_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第七条（节选）　市、县级人民政府应当将梵净山资源环境保护、生态修复、生态补偿等经费列入本级财政预算，并建立相应的保障机制。
并列义务
-/
def check_8ecb6571db9f_7 : Clause := .both "市、县级人民政府" "将梵净山资源环境保护、生态修复、生态补偿等经费列入本级财政预算" "建立相应的保障机制"
theorem rule_8ecb6571db9f_7 (f : Key → Fact) :
    evaluate check_8ecb6571db9f_7 f = .opposed ↔ Opposed check_8ecb6571db9f_7 f :=
  opposed_iff _ _
example : probes check_8ecb6571db9f_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第二十一条（节选）　已有的矿产资源开采企业应当限期关闭，并依法予以补偿。
并列义务
-/
def check_8ecb6571db9f_21 : Clause := .both "已有的矿产资源开采企业" "限期关闭" "依法予以补偿"
theorem rule_8ecb6571db9f_21 (f : Key → Fact) :
    evaluate check_8ecb6571db9f_21 f = .opposed ↔ Opposed check_8ecb6571db9f_21 f :=
  opposed_iff _ _
example : probes check_8ecb6571db9f_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十二条（节选）　所有人补办相应手续的，应当及时退还车辆。
条件义务
-/
def check_a1ac5bac45f4_22 : Clause := .duty "所有人补办相应手续的" "" "及时退还车辆"
theorem rule_a1ac5bac45f4_22 (f : Key → Fact) :
    evaluate check_a1ac5bac45f4_22 f = .opposed ↔ Opposed check_a1ac5bac45f4_22 f :=
  opposed_iff _ _
example : probes check_a1ac5bac45f4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第十六条（节选）　因保护红色遗址遗迹导致所有人、使用人、管理人合法权益受到损害的，应当依法给予相应补偿。
条件义务
-/
def check_810167d00c5b_16 : Clause := .duty "因保护红色遗址遗迹导致所有人、使用人、管理人合法权益受到损害的" "" "依法给予相应补偿"
theorem rule_810167d00c5b_16 (f : Key → Fact) :
    evaluate check_810167d00c5b_16 f = .opposed ↔ Opposed check_810167d00c5b_16 f :=
  opposed_iff _ _
example : probes check_810167d00c5b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十七条（节选）　污水和垃圾处理运营单位应当加强对污水处理和垃圾收集设施的管理、维护，并保障其正常运行。
并列义务
-/
def check_fb2863c7aff1_17 : Clause := .both "污水和垃圾处理运营单位" "加强对污水处理和垃圾收集设施的管理、维护" "保障其正常运行"
theorem rule_fb2863c7aff1_17 (f : Key → Fact) :
    evaluate check_fb2863c7aff1_17 f = .opposed ↔ Opposed check_fb2863c7aff1_17 f :=
  opposed_iff _ _
example : probes check_fb2863c7aff1_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十三条（节选）　市、县级人民政府对公民、法人和其他组织建设非物质文化遗产博物馆、展示馆等场馆的，应当给予补助或者奖励。
条件义务
-/
def check_98f66b22d8a6_13 : Clause := .duty "市、县级人民政府对公民、法人和其他组织建设非物质文化遗产博物馆、展示馆等场馆的" "" "给予补助或者奖励"
theorem rule_98f66b22d8a6_13 (f : Key → Fact) :
    evaluate check_98f66b22d8a6_13 f = .opposed ↔ Opposed check_98f66b22d8a6_13 f :=
  opposed_iff _ _
example : probes check_98f66b22d8a6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
