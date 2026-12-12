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

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十五条（节选）　建设单位在学校周边新建、改建、扩建建设项目的，应当在施工前告知学校有关注意事项。
条件义务
-/
def check_97450335b7fc_25 : Clause := .duty "建设单位在学校周边新建、改建、扩建建设项目的" "" "在施工前告知学校有关注意事项"
theorem rule_97450335b7fc_25 (f : Key → Fact) :
    evaluate check_97450335b7fc_25 f = .opposed ↔ Opposed check_97450335b7fc_25 f :=
  opposed_iff _ _
example : probes check_97450335b7fc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_97450335b7fc_37 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_97450335b7fc_37 (f : Key → Fact) :
    evaluate check_97450335b7fc_37 f = .opposed ↔ Opposed check_97450335b7fc_37 f :=
  opposed_iff _ _
example : probes check_97450335b7fc_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十九条（节选）　需要进行现场踏勘、现场核查、技术审查、听证论证等不能当场办结的，应当限时办结。
条件义务
-/
def check_41a42e14d482_29 : Clause := .duty "需要进行现场踏勘、现场核查、技术审查、听证论证等不能当场办结的" "" "限时办结"
theorem rule_41a42e14d482_29 (f : Key → Fact) :
    evaluate check_41a42e14d482_29 f = .opposed ↔ Opposed check_41a42e14d482_29 f :=
  opposed_iff _ _
example : probes check_41a42e14d482_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十四条（节选）　行政审批服务部门发现被许可人存在违法行为的，应当及时告知监管部门。
条件义务
-/
def check_41a42e14d482_44 : Clause := .duty "行政审批服务部门发现被许可人存在违法行为的" "" "及时告知监管部门"
theorem rule_41a42e14d482_44 (f : Key → Fact) :
    evaluate check_41a42e14d482_44 f = .opposed ↔ Opposed check_41a42e14d482_44 f :=
  opposed_iff _ _
example : probes check_41a42e14d482_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第九条（节选）　依法改变建筑物使用性质的，应当按照改变使用性质后的标准配建停车设施。
条件义务
-/
def check_69a74300a38c_9 : Clause := .duty "依法改变建筑物使用性质的" "" "按照改变使用性质后的标准配建停车设施"
theorem rule_69a74300a38c_9 (f : Key → Fact) :
    evaluate check_69a74300a38c_9 f = .opposed ↔ Opposed check_69a74300a38c_9 f :=
  opposed_iff _ _
example : probes check_69a74300a38c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五十四条（节选）　违法超限运输、违法涉路施工活动、交通事故等造成公路路产损坏或者他人人身、财产损害的，应当依法承担赔偿责任。
条件义务
-/
def check_896bd4a8338d_54 : Clause := .duty "违法超限运输、违法涉路施工活动、交通事故等造成公路路产损坏或者他人人身、财产损害的" "" "依法承担赔偿责任"
theorem rule_896bd4a8338d_54 (f : Key → Fact) :
    evaluate check_896bd4a8338d_54 f = .opposed ↔ Opposed check_896bd4a8338d_54 f :=
  opposed_iff _ _
example : probes check_896bd4a8338d_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第二十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1a1ff0c24bb8_25 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1a1ff0c24bb8_25 (f : Key → Fact) :
    evaluate check_1a1ff0c24bb8_25 f = .opposed ↔ Opposed check_1a1ff0c24bb8_25 f :=
  opposed_iff _ _
example : probes check_1a1ff0c24bb8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十二条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_1a1ff0c24bb8_32 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_1a1ff0c24bb8_32 (f : Key → Fact) :
    evaluate check_1a1ff0c24bb8_32 f = .opposed ↔ Opposed check_1a1ff0c24bb8_32 f :=
  opposed_iff _ _
example : probes check_1a1ff0c24bb8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_1a1ff0c24bb8_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_1a1ff0c24bb8_64 (f : Key → Fact) :
    evaluate check_1a1ff0c24bb8_64 f = .opposed ↔ Opposed check_1a1ff0c24bb8_64 f :=
  opposed_iff _ _
example : probes check_1a1ff0c24bb8_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第十八条（节选）　因建设施工对古树名木生长造成损害的，建设单位应当承担相应的复壮、养护费用。
条件义务
-/
def check_2063620f0223_18 : Clause := .duty "因建设施工对古树名木生长造成损害的" "建设单位" "承担相应的复壮、养护费用"
theorem rule_2063620f0223_18 (f : Key → Fact) :
    evaluate check_2063620f0223_18 f = .opposed ↔ Opposed check_2063620f0223_18 f :=
  opposed_iff _ _
example : probes check_2063620f0223_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第五条（节选）　市、区（市）人民政府应当将城市绿化纳入国民经济和社会发展计划，并按照国家和省有关规定安排城市绿化建设和养护资金。
并列义务
-/
def check_51c709f4ad2e_5 : Clause := .both "市、区（市）人民政府" "将城市绿化纳入国民经济和社会发展计划" "按照国家和省有关规定安排城市绿化建设和养护资金"
theorem rule_51c709f4ad2e_5 (f : Key → Fact) :
    evaluate check_51c709f4ad2e_5 f = .opposed ↔ Opposed check_51c709f4ad2e_5 f :=
  opposed_iff _ _
example : probes check_51c709f4ad2e_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十条（节选）　因调整绿线减少绿地规划用地的，应当就近补足相同等级、面积的绿地规划用地。
条件义务
-/
def check_51c709f4ad2e_10 : Clause := .duty "因调整绿线减少绿地规划用地的" "" "就近补足相同等级、面积的绿地规划用地"
theorem rule_51c709f4ad2e_10 (f : Key → Fact) :
    evaluate check_51c709f4ad2e_10 f = .opposed ↔ Opposed check_51c709f4ad2e_10 f :=
  opposed_iff _ _
example : probes check_51c709f4ad2e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第三十条（节选）　养护管理责任人对树木进行正常养护修剪的，公安、交通运输、供电、通信等部门单位应当予以配合。
条件义务
-/
def check_51c709f4ad2e_30 : Clause := .duty "养护管理责任人对树木进行正常养护修剪的" "公安、交通运输、供电、通信等部门单位" "予以配合"
theorem rule_51c709f4ad2e_30 (f : Key → Fact) :
    evaluate check_51c709f4ad2e_30 f = .opposed ↔ Opposed check_51c709f4ad2e_30 f :=
  opposed_iff _ _
example : probes check_51c709f4ad2e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十三条（节选）　山体保护范围内荒山、土地、林地等承包经营的，应当在依法签订的合同中明确山体保护责任。
条件义务
-/
def check_0970d1bafc92_23 : Clause := .duty "山体保护范围内荒山、土地、林地等承包经营的" "" "在依法签订的合同中明确山体保护责任"
theorem rule_0970d1bafc92_23 (f : Key → Fact) :
    evaluate check_0970d1bafc92_23 f = .opposed ↔ Opposed check_0970d1bafc92_23 f :=
  opposed_iff _ _
example : probes check_0970d1bafc92_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十条（节选）　燃气经营企业发现燃气安全事故隐患的，应当及时采取措施消除隐患。
条件义务
-/
def check_82a418a2be96_30 : Clause := .duty "燃气经营企业发现燃气安全事故隐患的" "" "及时采取措施消除隐患"
theorem rule_82a418a2be96_30 (f : Key → Fact) :
    evaluate check_82a418a2be96_30 f = .opposed ↔ Opposed check_82a418a2be96_30 f :=
  opposed_iff _ _
example : probes check_82a418a2be96_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第三十七条（节选）　紧急情况下要求有关单位采取紧急处置措施的，应当随后补发特种设备安全监察指令。
条件义务
-/
def check_89b9dfa76827_37 : Clause := .duty "紧急情况下要求有关单位采取紧急处置措施的" "" "随后补发特种设备安全监察指令"
theorem rule_89b9dfa76827_37 (f : Key → Fact) :
    evaluate check_89b9dfa76827_37 f = .opposed ↔ Opposed check_89b9dfa76827_37 f :=
  opposed_iff _ _
example : probes check_89b9dfa76827_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十五条（节选）　林业、城市绿化主管部门应当做好古石榴树及其后续资源的普查、编号、登记等工作，并进行定期检查和专业养护。
并列义务
-/
def check_48e95e2d42da_15 : Clause := .both "林业、城市绿化主管部门" "做好古石榴树及其后续资源的普查、编号、登记等工作" "进行定期检查和专业养护"
theorem rule_48e95e2d42da_15 (f : Key → Fact) :
    evaluate check_48e95e2d42da_15 f = .opposed ↔ Opposed check_48e95e2d42da_15 f :=
  opposed_iff _ _
example : probes check_48e95e2d42da_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十九条（节选）　市、区（市）人民政府应当组织开展与石榴生产活动密切相关、具有传承保护价值的传统工艺、节庆、民俗、文献、手稿等相关资源调查，并纳入保护利用范畴。
并列义务
-/
def check_48e95e2d42da_39 : Clause := .both "市、区（市）人民政府" "组织开展与石榴生产活动密切相关、具有传承保护价值的传统工艺、节庆、民俗、文献、手稿等相关资源调查" "纳入保护利用范畴"
theorem rule_48e95e2d42da_39 (f : Key → Fact) :
    evaluate check_48e95e2d42da_39 f = .opposed ↔ Opposed check_48e95e2d42da_39 f :=
  opposed_iff _ _
example : probes check_48e95e2d42da_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十四条（节选）　信息调整的，应当及时更新。
条件义务
-/
def check_6cfade724379_14 : Clause := .duty "信息调整的" "" "及时更新"
theorem rule_6cfade724379_14 (f : Key → Fact) :
    evaluate check_6cfade724379_14 f = .opposed ↔ Opposed check_6cfade724379_14 f :=
  opposed_iff _ _
example : probes check_6cfade724379_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十九条（节选）　承办单位应当在规定时间内办结，并反馈办理结果。
并列义务
-/
def check_6cfade724379_19 : Clause := .both "承办单位" "在规定时间内办结" "反馈办理结果"
theorem rule_6cfade724379_19 (f : Key → Fact) :
    evaluate check_6cfade724379_19 f = .opposed ↔ Opposed check_6cfade724379_19 f :=
  opposed_iff _ _
example : probes check_6cfade724379_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第七条（节选）　市、区（市）人民政府应当保障饮用水水源保护资金需求，并纳入年度财政预算。
并列义务
-/
def check_c4070f56d359_7 : Clause := .both "市、区（市）人民政府" "保障饮用水水源保护资金需求" "纳入年度财政预算"
theorem rule_c4070f56d359_7 (f : Key → Fact) :
    evaluate check_c4070f56d359_7 f = .opposed ↔ Opposed check_c4070f56d359_7 f :=
  opposed_iff _ _
example : probes check_c4070f56d359_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十条（节选）　接到举报的人民政府和部门应当及时组织处理，并将处理结果向举报人反馈。
并列义务
-/
def check_c4070f56d359_10 : Clause := .both "接到举报的人民政府和部门" "及时组织处理" "将处理结果向举报人反馈"
theorem rule_c4070f56d359_10 (f : Key → Fact) :
    evaluate check_c4070f56d359_10 f = .opposed ↔ Opposed check_c4070f56d359_10 f :=
  opposed_iff _ _
example : probes check_c4070f56d359_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
