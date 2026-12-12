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

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十六条（节选）　签订物业服务合同前，业主委员会应当将拟签订的物业服务合同等资料在物业管理区域的显著位置和信息化系统公示五日以上。
阶段义务
-/
def check_d79d5dd38fd4_36 : Clause := .duty "签订物业服务合同前" "业主委员会" "将拟签订的物业服务合同等资料在物业管理区域的显著位置和信息化系统公示五日以上"
theorem rule_d79d5dd38fd4_36 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_36 f = .opposed ↔ Opposed check_d79d5dd38fd4_36 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十九条（节选）　业主委员会成立后，物业服务人应当将经审计的公共收益会计资料及款项移交业主委员会。
阶段义务
-/
def check_d79d5dd38fd4_59 : Clause := .duty "业主委员会成立后" "物业服务人" "将经审计的公共收益会计资料及款项移交业主委员会"
theorem rule_d79d5dd38fd4_59 (f : Key → Fact) :
    evaluate check_d79d5dd38fd4_59 f = .opposed ↔ Opposed check_d79d5dd38fd4_59 f :=
  opposed_iff _ _
example : probes check_d79d5dd38fd4_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第九条（节选）　立法建议项目列入立法规划和立法计划前，应当进行立项论证。
阶段义务
-/
def check_2dca31dee04a_9 : Clause := .duty "立法建议项目列入立法规划和立法计划前" "" "进行立项论证"
theorem rule_2dca31dee04a_9 (f : Key → Fact) :
    evaluate check_2dca31dee04a_9 f = .opposed ↔ Opposed check_2dca31dee04a_9 f :=
  opposed_iff _ _
example : probes check_2dca31dee04a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十九条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_2dca31dee04a_39 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_2dca31dee04a_39 (f : Key → Fact) :
    evaluate check_2dca31dee04a_39 f = .opposed ↔ Opposed check_2dca31dee04a_39 f :=
  opposed_iff _ _
example : probes check_2dca31dee04a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第三十条（节选）　企业重整计划执行完毕后，市、区人民政府有关部门以及人民法院应当协助重整企业进行信用修复。
阶段义务
-/
def check_72e00d8bb50e_30 : Clause := .duty "企业重整计划执行完毕后" "市、区人民政府有关部门以及人民法院" "协助重整企业进行信用修复"
theorem rule_72e00d8bb50e_30 (f : Key → Fact) :
    evaluate check_72e00d8bb50e_30 f = .opposed ↔ Opposed check_72e00d8bb50e_30 f :=
  opposed_iff _ _
example : probes check_72e00d8bb50e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第七条（节选）　有关部门接到投诉、举报后，应当及时调查处理。
阶段义务
-/
def check_c1a3000fc9b2_7 : Clause := .duty "有关部门接到投诉、举报后" "" "及时调查处理"
theorem rule_c1a3000fc9b2_7 (f : Key → Fact) :
    evaluate check_c1a3000fc9b2_7 f = .opposed ↔ Opposed check_c1a3000fc9b2_7 f :=
  opposed_iff _ _
example : probes check_c1a3000fc9b2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十二条（节选）　其他企业事业单位和生产经营者在作业时，应当采取有效的扬尘污染防治措施。
阶段义务
-/
def check_c1a3000fc9b2_12 : Clause := .duty "其他企业事业单位和生产经营者在作业时" "" "采取有效的扬尘污染防治措施"
theorem rule_c1a3000fc9b2_12 (f : Key → Fact) :
    evaluate check_c1a3000fc9b2_12 f = .opposed ↔ Opposed check_c1a3000fc9b2_12 f :=
  opposed_iff _ _
example : probes check_c1a3000fc9b2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十六条（节选）　紧急情况消除后，市、区人民政府应当及时发布公告终止应急预案。
阶段义务
-/
def check_c1a3000fc9b2_26 : Clause := .duty "紧急情况消除后" "市、区人民政府" "及时发布公告终止应急预案"
theorem rule_c1a3000fc9b2_26 (f : Key → Fact) :
    evaluate check_c1a3000fc9b2_26 f = .opposed ↔ Opposed check_c1a3000fc9b2_26 f :=
  opposed_iff _ _
example : probes check_c1a3000fc9b2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十条（节选）　地下综合管廊（网）专项规划编制时，相关单位应当征求排水主管部门意见。
阶段义务
-/
def check_a285240b510d_10 : Clause := .duty "地下综合管廊（网）专项规划编制时" "相关单位" "征求排水主管部门意见"
theorem rule_a285240b510d_10 (f : Key → Fact) :
    evaluate check_a285240b510d_10 f = .opposed ↔ Opposed check_a285240b510d_10 f :=
  opposed_iff _ _
example : probes check_a285240b510d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第十三条（节选）　建设用地出让、划拨前，市、区人民政府应当配套或者同步计划建设公共排水设施。
阶段义务
-/
def check_a285240b510d_13 : Clause := .duty "建设用地出让、划拨前" "市、区人民政府" "配套或者同步计划建设公共排水设施"
theorem rule_a285240b510d_13 (f : Key → Fact) :
    evaluate check_a285240b510d_13 f = .opposed ↔ Opposed check_a285240b510d_13 f :=
  opposed_iff _ _
example : probes check_a285240b510d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十四条（节选）　海绵城市建设项目竣工验收合格后，应当与建设项目主体工程同步移交。
阶段义务
-/
def check_8bd2d2edc5cc_14 : Clause := .duty "海绵城市建设项目竣工验收合格后" "" "与建设项目主体工程同步移交"
theorem rule_8bd2d2edc5cc_14 (f : Key → Fact) :
    evaluate check_8bd2d2edc5cc_14 f = .opposed ↔ Opposed check_8bd2d2edc5cc_14 f :=
  opposed_iff _ _
example : probes check_8bd2d2edc5cc_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
