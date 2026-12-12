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

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第十六条（节选）　校外托管机构需要配餐的，应当向取得集体用餐配送单位资质的机构采购配餐服务。
条件义务
-/
def check_04e56690c44c_16 : Clause := .duty "校外托管机构需要配餐的" "" "向取得集体用餐配送单位资质的机构采购配餐服务"
theorem rule_04e56690c44c_16 (f : Key → Fact) :
    evaluate check_04e56690c44c_16 f = .opposed ↔ Opposed check_04e56690c44c_16 f :=
  opposed_iff _ _
example : probes check_04e56690c44c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第二十五条（节选）　卫生健康部门应当组织专家对营养与健康学校建设工作进行技术指导，并会同有关部门组织开展营养与健康学校评估工作。
并列义务
-/
def check_04e56690c44c_25 : Clause := .both "卫生健康部门" "组织专家对营养与健康学校建设工作进行技术指导" "会同有关部门组织开展营养与健康学校评估工作"
theorem rule_04e56690c44c_25 (f : Key → Fact) :
    evaluate check_04e56690c44c_25 f = .opposed ↔ Opposed check_04e56690c44c_25 f :=
  opposed_iff _ _
example : probes check_04e56690c44c_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十一条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开。
并列义务
-/
def check_fa8180bf238a_21 : Clause := .both "中介服务机构" "明确办理法定行政审批中介服务的条件、流程、时限、收费标准" "向社会公开"
theorem rule_fa8180bf238a_21 (f : Key → Fact) :
    evaluate check_fa8180bf238a_21 f = .opposed ↔ Opposed check_fa8180bf238a_21 f :=
  opposed_iff _ _
example : probes check_fa8180bf238a_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十三条（节选）　已经建立电子印章系统的，应当实现互认互通。
条件义务
-/
def check_fa8180bf238a_23 : Clause := .duty "已经建立电子印章系统的" "" "实现互认互通"
theorem rule_fa8180bf238a_23 (f : Key → Fact) :
    evaluate check_fa8180bf238a_23 f = .opposed ↔ Opposed check_fa8180bf238a_23 f :=
  opposed_iff _ _
example : probes check_fa8180bf238a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十一条（节选）　同意移交供热经营设施的，供热企业不得拒绝。
条件禁止
-/
def check_5d7cb166ef77_11 : Clause := .ban "同意移交供热经营设施的" "供热企业" "拒绝"
theorem rule_5d7cb166ef77_11 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_11 f = .opposed ↔ Opposed check_5d7cb166ef77_11 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第十二条（节选）　城市集中供热管线按照规划需要穿越单位、厂区、宅院等区域的，有关单位和个人应当予以配合。
条件义务
-/
def check_5d7cb166ef77_12 : Clause := .duty "城市集中供热管线按照规划需要穿越单位、厂区、宅院等区域的" "有关单位和个人" "予以配合"
theorem rule_5d7cb166ef77_12 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_12 f = .opposed ↔ Opposed check_5d7cb166ef77_12 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十八条（节选）　需要用热的，应当向供热企业提出用热申请。
条件义务
-/
def check_5d7cb166ef77_28 : Clause := .duty "需要用热的" "" "向供热企业提出用热申请"
theorem rule_5d7cb166ef77_28 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_28 f = .opposed ↔ Opposed check_5d7cb166ef77_28 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三十条（节选）　热用户具备分户用热计量条件的，供热企业应当按照用热量收费。
条件义务
-/
def check_5d7cb166ef77_30 : Clause := .duty "热用户具备分户用热计量条件的" "供热企业" "按照用热量收费"
theorem rule_5d7cb166ef77_30 (f : Key → Fact) :
    evaluate check_5d7cb166ef77_30 f = .opposed ↔ Opposed check_5d7cb166ef77_30 f :=
  opposed_iff _ _
example : probes check_5d7cb166ef77_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十一条（节选）　市、有关县（市、区）人民政府文化和旅游主管部门应当依法开展吕剧代表性传承人认定工作，并将代表性传承人名单向社会公布。
并列义务
-/
def check_a942eebba908_11 : Clause := .both "市、有关县（市、区）人民政府文化和旅游主管部门" "依法开展吕剧代表性传承人认定工作" "将代表性传承人名单向社会公布"
theorem rule_a942eebba908_11 (f : Key → Fact) :
    evaluate check_a942eebba908_11 f = .opposed ↔ Opposed check_a942eebba908_11 f :=
  opposed_iff _ _
example : probes check_a942eebba908_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第十四条（节选）　利用人防工程设置停车场的，应当遵守人防工程管理法律法规的规定。
条件义务
-/
def check_7656ce213235_14 : Clause := .duty "利用人防工程设置停车场的" "" "遵守人防工程管理法律法规的规定"
theorem rule_7656ce213235_14 (f : Key → Fact) :
    evaluate check_7656ce213235_14 f = .opposed ↔ Opposed check_7656ce213235_14 f :=
  opposed_iff _ _
example : probes check_7656ce213235_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十八条（节选）　市、有关县（市、区）人民政府及其有关部门应当支持企业、事业单位、社会团体、个人等开展冬枣新品种新技术研发和推广应用工作，并按照国家相关规定享受优惠政策。
并列义务
-/
def check_e613b7ffa3e3_18 : Clause := .both "市、有关县（市、区）人民政府及其有关部门" "支持企业、事业单位、社会团体、个人等开展冬枣新品种新技术研发和推广应用工作" "按照国家相关规定享受优惠政策"
theorem rule_e613b7ffa3e3_18 (f : Key → Fact) :
    evaluate check_e613b7ffa3e3_18 f = .opposed ↔ Opposed check_e613b7ffa3e3_18 f :=
  opposed_iff _ _
example : probes check_e613b7ffa3e3_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第三十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_de3dc0281809_38 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_de3dc0281809_38 (f : Key → Fact) :
    evaluate check_de3dc0281809_38 f = .opposed ↔ Opposed check_de3dc0281809_38 f :=
  opposed_iff _ _
example : probes check_de3dc0281809_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十六条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_de3dc0281809_46 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_de3dc0281809_46 (f : Key → Fact) :
    evaluate check_de3dc0281809_46 f = .opposed ↔ Opposed check_de3dc0281809_46 f :=
  opposed_iff _ _
example : probes check_de3dc0281809_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_de3dc0281809_71 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_de3dc0281809_71 (f : Key → Fact) :
    evaluate check_de3dc0281809_71 f = .opposed ↔ Opposed check_de3dc0281809_71 f :=
  opposed_iff _ _
example : probes check_de3dc0281809_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十三条（节选）　修建性详细规划自审定之日起三年内未实施或者五年内未实施完毕的，应当重新审定。
条件义务
-/
def check_0c9ba6bfcf7f_13 : Clause := .duty "修建性详细规划自审定之日起三年内未实施或者五年内未实施完毕的" "" "重新审定"
theorem rule_0c9ba6bfcf7f_13 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_13 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_13 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十九条（节选）　期满后确需延期的，建设单位或者个人应当于期满前三十日内向核发书、证的城乡规划主管部门提出延期申请。
条件义务
-/
def check_0c9ba6bfcf7f_19 : Clause := .duty "期满后确需延期的" "建设单位或者个人" "于期满前三十日内向核发书、证的城乡规划主管部门提出延期申请"
theorem rule_0c9ba6bfcf7f_19 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_19 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_19 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十条（节选）　国有土地使用权出让、划拨的，应当由城乡规划主管部门提出规划条件。
条件义务
-/
def check_0c9ba6bfcf7f_20 : Clause := .duty "国有土地使用权出让、划拨的" "" "由城乡规划主管部门提出规划条件"
theorem rule_0c9ba6bfcf7f_20 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_20 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_20 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十三条（节选）　使用农村集体土地进行农村村民住宅、乡镇企业、新型农村社区、乡村公共设施和公益事业建设的，应当依法申请乡村建设规划许可证。
条件义务
-/
def check_0c9ba6bfcf7f_23 : Clause := .duty "使用农村集体土地进行农村村民住宅、乡镇企业、新型农村社区、乡村公共设施和公益事业建设的" "" "依法申请乡村建设规划许可证"
theorem rule_0c9ba6bfcf7f_23 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_23 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_23 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第二十四条（节选）　规划许可内容需要变更的，应当向审批机关提出申请。
条件义务
-/
def check_0c9ba6bfcf7f_24 : Clause := .duty "规划许可内容需要变更的" "" "向审批机关提出申请"
theorem rule_0c9ba6bfcf7f_24 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_24 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_24 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十二条（节选）　自公告之日起经过十五日仍无法确定的，城乡规划执法部门应当向本级人民政府或者市属开发区管委会报告。
条件义务
-/
def check_0c9ba6bfcf7f_32 : Clause := .duty "自公告之日起经过十五日仍无法确定的" "城乡规划执法部门" "向本级人民政府或者市属开发区管委会报告"
theorem rule_0c9ba6bfcf7f_32 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_32 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_32 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第四十条（节选）　违法建设对公民、法人和其他组织的合法权益造成损害的，违法建设当事人应当依法承担民事责任。
条件义务
-/
def check_0c9ba6bfcf7f_40 : Clause := .duty "违法建设对公民、法人和其他组织的合法权益造成损害的" "违法建设当事人" "依法承担民事责任"
theorem rule_0c9ba6bfcf7f_40 (f : Key → Fact) :
    evaluate check_0c9ba6bfcf7f_40 f = .opposed ↔ Opposed check_0c9ba6bfcf7f_40 f :=
  opposed_iff _ _
example : probes check_0c9ba6bfcf7f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十二条（节选）　经批准占用、挖掘、穿越或者跨越城区道路的，应当按照批准的位置、面积、期限、用途组织施工。
条件义务
-/
def check_ab4a4b09ee0a_22 : Clause := .duty "经批准占用、挖掘、穿越或者跨越城区道路的" "" "按照批准的位置、面积、期限、用途组织施工"
theorem rule_ab4a4b09ee0a_22 (f : Key → Fact) :
    evaluate check_ab4a4b09ee0a_22 f = .opposed ↔ Opposed check_ab4a4b09ee0a_22 f :=
  opposed_iff _ _
example : probes check_ab4a4b09ee0a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三十条（节选）　因交通事故造成道路及附属设施损坏的，公安机关交通管理部门应当通知道路及附属设施行政主管部门参与事故处理。
条件义务
-/
def check_ab4a4b09ee0a_30 : Clause := .duty "因交通事故造成道路及附属设施损坏的" "公安机关交通管理部门" "通知道路及附属设施行政主管部门参与事故处理"
theorem rule_ab4a4b09ee0a_30 (f : Key → Fact) :
    evaluate check_ab4a4b09ee0a_30 f = .opposed ↔ Opposed check_ab4a4b09ee0a_30 f :=
  opposed_iff _ _
example : probes check_ab4a4b09ee0a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三十一条（节选）　各类建设工程施工可能损坏或者污染城区道路及附属设施的，建设单位或者施工单位应当在开工前与行政主管部门签订道路保护协议。
条件义务
-/
def check_ab4a4b09ee0a_31 : Clause := .duty "各类建设工程施工可能损坏或者污染城区道路及附属设施的" "建设单位或者施工单位" "在开工前与行政主管部门签订道路保护协议"
theorem rule_ab4a4b09ee0a_31 (f : Key → Fact) :
    evaluate check_ab4a4b09ee0a_31 f = .opposed ↔ Opposed check_ab4a4b09ee0a_31 f :=
  opposed_iff _ _
example : probes check_ab4a4b09ee0a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十九条（节选）　市、县（市）人民政府自然资源规划部门应当会同有关部门划定城市绿线、蓝线、紫线，并将对应区域的保护要求和控制指标纳入控制性详细规划。
并列义务
-/
def check_6b1adc7dcc75_19 : Clause := .both "市、县（市）人民政府自然资源规划部门" "会同有关部门划定城市绿线、蓝线、紫线" "将对应区域的保护要求和控制指标纳入控制性详细规划"
theorem rule_6b1adc7dcc75_19 (f : Key → Fact) :
    evaluate check_6b1adc7dcc75_19 f = .opposed ↔ Opposed check_6b1adc7dcc75_19 f :=
  opposed_iff _ _
example : probes check_6b1adc7dcc75_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十二条（节选）　城市绿地内的树木影响管线安全确需修剪的，管线权属单位、城市绿地保护管理责任人应当按照兼顾管线安全使用和树木美观、正常生长的原则进行规范修剪。
条件义务
-/
def check_2047fc9d98bc_22 : Clause := .duty "城市绿地内的树木影响管线安全确需修剪的" "管线权属单位、城市绿地保护管理责任人" "按照兼顾管线安全使用和树木美观、正常生长的原则进行规范修剪"
theorem rule_2047fc9d98bc_22 (f : Key → Fact) :
    evaluate check_2047fc9d98bc_22 f = .opposed ↔ Opposed check_2047fc9d98bc_22 f :=
  opposed_iff _ _
example : probes check_2047fc9d98bc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十八条（节选）　确需砍伐树木的，应当经行政审批服务主管部门批准。
条件义务
-/
def check_2047fc9d98bc_28 : Clause := .duty "确需砍伐树木的" "" "经行政审批服务主管部门批准"
theorem rule_2047fc9d98bc_28 (f : Key → Fact) :
    evaluate check_2047fc9d98bc_28 f = .opposed ↔ Opposed check_2047fc9d98bc_28 f :=
  opposed_iff _ _
example : probes check_2047fc9d98bc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十三条（节选）　开挖城镇道路、维修管道、清疏河道或者供排水管（沟）产生淤泥、污物的，施工单位或者个人应当及时清理。
条件义务
-/
def check_2db1b8a357d7_23 : Clause := .duty "开挖城镇道路、维修管道、清疏河道或者供排水管（沟）产生淤泥、污物的" "施工单位或者个人" "及时清理"
theorem rule_2db1b8a357d7_23 (f : Key → Fact) :
    evaluate check_2db1b8a357d7_23 f = .opposed ↔ Opposed check_2db1b8a357d7_23 f :=
  opposed_iff _ _
example : probes check_2db1b8a357d7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十一条（节选）　申请人逾期未补正的，审批部门应当作出不予审批的决定。
条件义务
-/
def check_69cd73b828e4_11 : Clause := .duty "申请人逾期未补正的" "审批部门" "作出不予审批的决定"
theorem rule_69cd73b828e4_11 (f : Key → Fact) :
    evaluate check_69cd73b828e4_11 f = .opposed ↔ Opposed check_69cd73b828e4_11 f :=
  opposed_iff _ _
example : probes check_69cd73b828e4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十四条（节选）　两个以上并联审批相关部门需要进行实地勘验的，牵头部门应当组织联合勘验。
条件义务
-/
def check_69cd73b828e4_14 : Clause := .duty "两个以上并联审批相关部门需要进行实地勘验的" "牵头部门" "组织联合勘验"
theorem rule_69cd73b828e4_14 (f : Key → Fact) :
    evaluate check_69cd73b828e4_14 f = .opposed ↔ Opposed check_69cd73b828e4_14 f :=
  opposed_iff _ _
example : probes check_69cd73b828e4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第五条（节选）　市、县（区）人民政府应当将革命遗址遗迹保护纳入国民经济和社会发展规划，并将革命遗址遗迹保护、管理和利用专项经费列入本级财政预算。
并列义务
-/
def check_c429629f25af_5 : Clause := .both "市、县（区）人民政府" "将革命遗址遗迹保护纳入国民经济和社会发展规划" "将革命遗址遗迹保护、管理和利用专项经费列入本级财政预算"
theorem rule_c429629f25af_5 (f : Key → Fact) :
    evaluate check_c429629f25af_5 f = .opposed ↔ Opposed check_c429629f25af_5 f :=
  opposed_iff _ _
example : probes check_c429629f25af_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第八条（节选）　既有住宅加装电梯的，应当根据建筑物结构的安全要求配置电梯。
条件义务
-/
def check_292afea25931_8 : Clause := .duty "既有住宅加装电梯的" "" "根据建筑物结构的安全要求配置电梯"
theorem rule_292afea25931_8 (f : Key → Fact) :
    evaluate check_292afea25931_8 f = .opposed ↔ Opposed check_292afea25931_8 f :=
  opposed_iff _ _
example : probes check_292afea25931_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第二十一条（节选）　对电梯进行安装、改造、重大修理的，施工单位应当在施工前向检验机构申请监督检验。
条件义务
-/
def check_292afea25931_21 : Clause := .duty "对电梯进行安装、改造、重大修理的" "施工单位" "在施工前向检验机构申请监督检验"
theorem rule_292afea25931_21 (f : Key → Fact) :
    evaluate check_292afea25931_21 f = .opposed ↔ Opposed check_292afea25931_21 f :=
  opposed_iff _ _
example : probes check_292afea25931_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第六条（节选）　内容变更的，应当及时更新。
条件义务
-/
def check_bdce0a67b747_6 : Clause := .duty "内容变更的" "" "及时更新"
theorem rule_bdce0a67b747_6 (f : Key → Fact) :
    evaluate check_bdce0a67b747_6 f = .opposed ↔ Opposed check_bdce0a67b747_6 f :=
  opposed_iff _ _
example : probes check_bdce0a67b747_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第九条（节选）　村民、居民是党员、国家公职人员的，应当带头做好网格化服务管理工作。
条件义务
-/
def check_bdce0a67b747_9 : Clause := .duty "村民、居民是党员、国家公职人员的" "" "带头做好网格化服务管理工作"
theorem rule_bdce0a67b747_9 (f : Key → Fact) :
    evaluate check_bdce0a67b747_9 f = .opposed ↔ Opposed check_bdce0a67b747_9 f :=
  opposed_iff _ _
example : probes check_bdce0a67b747_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十一条（节选）　流转事项不属于本部门和单位职责的，受理部门和单位应当及时向负责网格化服务管理工作的机构作出说明。
条件义务
-/
def check_bdce0a67b747_11 : Clause := .duty "流转事项不属于本部门和单位职责的" "受理部门和单位" "及时向负责网格化服务管理工作的机构作出说明"
theorem rule_bdce0a67b747_11 (f : Key → Fact) :
    evaluate check_bdce0a67b747_11 f = .opposed ↔ Opposed check_bdce0a67b747_11 f :=
  opposed_iff _ _
example : probes check_bdce0a67b747_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
