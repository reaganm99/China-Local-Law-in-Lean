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

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第十二条（节选）　县（市、区）人民政府应当定期组织公安机关交通管理部门、交通运输主管部门等开展乡村公路安全隐患集中排查工作，并对安全隐患及时整改。
并列义务
-/
def check_193bcf9ccfb6_12 : Clause := .both "县（市、区）人民政府" "定期组织公安机关交通管理部门、交通运输主管部门等开展乡村公路安全隐患集中排查工作" "对安全隐患及时整改"
theorem rule_193bcf9ccfb6_12 (f : Key → Fact) :
    evaluate check_193bcf9ccfb6_12 f = .opposed ↔ Opposed check_193bcf9ccfb6_12 f :=
  opposed_iff _ _
example : probes check_193bcf9ccfb6_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_75fba41cc3e6_20 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_75fba41cc3e6_20 (f : Key → Fact) :
    evaluate check_75fba41cc3e6_20 f = .opposed ↔ Opposed check_75fba41cc3e6_20 f :=
  opposed_iff _ _
example : probes check_75fba41cc3e6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十七条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_75fba41cc3e6_27 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_75fba41cc3e6_27 (f : Key → Fact) :
    evaluate check_75fba41cc3e6_27 f = .opposed ↔ Opposed check_75fba41cc3e6_27 f :=
  opposed_iff _ _
example : probes check_75fba41cc3e6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第五十条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_75fba41cc3e6_50 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_75fba41cc3e6_50 (f : Key → Fact) :
    evaluate check_75fba41cc3e6_50 f = .opposed ↔ Opposed check_75fba41cc3e6_50 f :=
  opposed_iff _ _
example : probes check_75fba41cc3e6_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第五十一条（节选）　新制定的地方性法规实施满二年的，法规实施机关应当向市人民代表大会常务委员会报告法规实施情况。
条件义务
-/
def check_75fba41cc3e6_51 : Clause := .duty "新制定的地方性法规实施满二年的" "法规实施机关" "向市人民代表大会常务委员会报告法规实施情况"
theorem rule_75fba41cc3e6_51 (f : Key → Fact) :
    evaluate check_75fba41cc3e6_51 f = .opposed ↔ Opposed check_75fba41cc3e6_51 f :=
  opposed_iff _ _
example : probes check_75fba41cc3e6_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第五条（节选）　市人民政府应当制定地方特色食品名录管理办法，并向社会公布。
并列义务
-/
def check_94c339873187_5 : Clause := .both "市人民政府" "制定地方特色食品名录管理办法" "向社会公布"
theorem rule_94c339873187_5 (f : Key → Fact) :
    evaluate check_94c339873187_5 f = .opposed ↔ Opposed check_94c339873187_5 f :=
  opposed_iff _ _
example : probes check_94c339873187_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第五条（节选）　市、县（市、区）人民政府应当将城市公园、广场的建设纳入国民经济和社会发展规划，并为政府投资建设和管理的城市公园、广场的管理和维护提供必要的经费。
并列义务
-/
def check_fce4dcc2ca80_5 : Clause := .both "市、县（市、区）人民政府" "将城市公园、广场的建设纳入国民经济和社会发展规划" "为政府投资建设和管理的城市公园、广场的管理和维护提供必要的经费"
theorem rule_fce4dcc2ca80_5 (f : Key → Fact) :
    evaluate check_fce4dcc2ca80_5 f = .opposed ↔ Opposed check_fce4dcc2ca80_5 f :=
  opposed_iff _ _
example : probes check_fce4dcc2ca80_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第七条（节选）　市、县（市）人民政府应当组织城市管理、城乡规划等行政主管部门编制城市绿地系统规划，并纳入城市总体规划。
并列义务
-/
def check_20e99a3c1324_7 : Clause := .both "市、县（市）人民政府" "组织城市管理、城乡规划等行政主管部门编制城市绿地系统规划" "纳入城市总体规划"
theorem rule_20e99a3c1324_7 (f : Key → Fact) :
    evaluate check_20e99a3c1324_7 f = .opposed ↔ Opposed check_20e99a3c1324_7 f :=
  opposed_iff _ _
example : probes check_20e99a3c1324_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十七条（节选）　城市管理部门应当对养护管理责任人履行养护责任情况进行监督，并给予技术指导。
并列义务
-/
def check_20e99a3c1324_17 : Clause := .both "城市管理部门" "对养护管理责任人履行养护责任情况进行监督" "给予技术指导"
theorem rule_20e99a3c1324_17 (f : Key → Fact) :
    evaluate check_20e99a3c1324_17 f = .opposed ↔ Opposed check_20e99a3c1324_17 f :=
  opposed_iff _ _
example : probes check_20e99a3c1324_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二十二条（节选）　因树木生长影响管线安全需要修剪的，相关管线权属单位应当会同养护管理责任人进行修剪。
条件义务
-/
def check_20e99a3c1324_22 : Clause := .duty "因树木生长影响管线安全需要修剪的" "相关管线权属单位" "会同养护管理责任人进行修剪"
theorem rule_20e99a3c1324_22 (f : Key → Fact) :
    evaluate check_20e99a3c1324_22 f = .opposed ↔ Opposed check_20e99a3c1324_22 f :=
  opposed_iff _ _
example : probes check_20e99a3c1324_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二十三条（节选）　确需砍伐树木的，应当按规定的审批权限报经城市管理部门或者上级行政主管部门批准。
条件义务
-/
def check_20e99a3c1324_23 : Clause := .duty "确需砍伐树木的" "" "按规定的审批权限报经城市管理部门或者上级行政主管部门批准"
theorem rule_20e99a3c1324_23 (f : Key → Fact) :
    evaluate check_20e99a3c1324_23 f = .opposed ↔ Opposed check_20e99a3c1324_23 f :=
  opposed_iff _ _
example : probes check_20e99a3c1324_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第四条（节选）　有关主管部门办理、查处小广告违法案件时需要协助的，其他部门应当依法提供协助。
条件义务
-/
def check_e0c8da5680cb_4 : Clause := .duty "有关主管部门办理、查处小广告违法案件时需要协助的" "其他部门" "依法提供协助"
theorem rule_e0c8da5680cb_4 (f : Key → Fact) :
    evaluate check_e0c8da5680cb_4 f = .opposed ↔ Opposed check_e0c8da5680cb_4 f :=
  opposed_iff _ _
example : probes check_e0c8da5680cb_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第十条（节选）　违反本规定发布涉及诈骗、黄赌毒、私刻公章、伪造证件、非法行医、非法集资、封建迷信等涉嫌违法犯罪的小广告的，城市管理主管部门应当及时将案件线索移送公安、市场监督管理、卫生健康等主管部门依法查处。
条件义务
-/
def check_e0c8da5680cb_10 : Clause := .duty "违反本规定发布涉及诈骗、黄赌毒、私刻公章、伪造证件、非法行医、非法集资、封建迷信等涉嫌违法犯罪的小广告的" "城市管理主管部门" "及时将案件线索移送公安、市场监督管理、卫生健康等主管部门依法查处"
theorem rule_e0c8da5680cb_10 (f : Key → Fact) :
    evaluate check_e0c8da5680cb_10 f = .opposed ↔ Opposed check_e0c8da5680cb_10 f :=
  opposed_iff _ _
example : probes check_e0c8da5680cb_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第四条（节选）　乡镇人民政府应当将永久基本农田的位置、范围向社会公告，并设立保护标志。
并列义务
-/
def check_d61771679628_4 : Clause := .both "乡镇人民政府" "将永久基本农田的位置、范围向社会公告" "设立保护标志"
theorem rule_d61771679628_4 (f : Key → Fact) :
    evaluate check_d61771679628_4 f = .opposed ↔ Opposed check_d61771679628_4 f :=
  opposed_iff _ _
example : probes check_d61771679628_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十二条（节选）　农村村民使用本集体经济组织以外的集体土地建设住房的，应当依法办理土地征收手续。
条件义务
-/
def check_d61771679628_22 : Clause := .duty "农村村民使用本集体经济组织以外的集体土地建设住房的" "" "依法办理土地征收手续"
theorem rule_d61771679628_22 (f : Key → Fact) :
    evaluate check_d61771679628_22 f = .opposed ↔ Opposed check_d61771679628_22 f :=
  opposed_iff _ _
example : probes check_d61771679628_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十七条（节选）　村民要求使用不合格的建筑材料、建筑构（配）件和设备的，农村建筑工匠或建筑施工企业应当劝阻、拒绝。
条件义务
-/
def check_d61771679628_27 : Clause := .duty "村民要求使用不合格的建筑材料、建筑构（配）件和设备的" "农村建筑工匠或建筑施工企业" "劝阻、拒绝"
theorem rule_d61771679628_27 (f : Key → Fact) :
    evaluate check_d61771679628_27 f = .opposed ↔ Opposed check_d61771679628_27 f :=
  opposed_iff _ _
example : probes check_d61771679628_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文节选
第六条（节选）　执行地乡（镇）人民政府、街道办事处收到决定社区戒毒、社区康复通知的，应当安排专人做好社区戒毒社区康复人员衔接管理工作。
条件义务
-/
def check_890f385df282_6 : Clause := .duty "执行地乡（镇）人民政府、街道办事处收到决定社区戒毒、社区康复通知的" "" "安排专人做好社区戒毒社区康复人员衔接管理工作"
theorem rule_890f385df282_6 (f : Key → Fact) :
    evaluate check_890f385df282_6 f = .opposed ↔ Opposed check_890f385df282_6 f :=
  opposed_iff _ _
example : probes check_890f385df282_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文节选
第十条（节选）　已变更执行地的，执行地公安机关应当在期满解除前七日内通知作出责令社区戒毒社区康复决定的原公安机关。
条件义务
-/
def check_890f385df282_10 : Clause := .duty "已变更执行地的" "执行地公安机关" "在期满解除前七日内通知作出责令社区戒毒社区康复决定的原公安机关"
theorem rule_890f385df282_10 (f : Key → Fact) :
    evaluate check_890f385df282_10 f = .opposed ↔ Opposed check_890f385df282_10 f :=
  opposed_iff _ _
example : probes check_890f385df282_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
