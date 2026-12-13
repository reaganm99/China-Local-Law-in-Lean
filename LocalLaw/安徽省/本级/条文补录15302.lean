import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十七条（节选）　生产、销售、进口和维修的无线电发射设备，其工作频率、频段、功率等技术指标应当符合国家无线电管理的有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679c8df46a00_27 : Rule :=
  ⟨"生产、销售、进口和维修的无线电发射设备，其工作频率、频段、功率等技术指标", "本分句依上下文确定的适用主体", "", "符合国家无线电管理的有关规定", .duty⟩
theorem rule_679c8df46a00_27 (e : Evidence) :
    review check_679c8df46a00_27 e = outcome check_679c8df46a00_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_679c8df46a00_27.context = .yes ∧ e.party check_679c8df46a00_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679c8df46a00_27.action = .yes ∧ qualification check_679c8df46a00_27 e = .yes :=
  review_iff check_679c8df46a00_27 e
example : tests check_679c8df46a00_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十五条（节选）　采伐疫木的单位或者个人应当按照疫区和疫木管理规定作业，并做好采伐山场和疫木堆场监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60c97001bf12_35 : Rule :=
  ⟨"采伐疫木的单位或者个人", "采伐疫木的单位或者个人", "", "按照疫区和疫木管理规定作业，并做好采伐山场和疫木堆场监管", .duty⟩
theorem rule_60c97001bf12_35 (e : Evidence) :
    review check_60c97001bf12_35 e = outcome check_60c97001bf12_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_60c97001bf12_35.context = .yes ∧ e.party check_60c97001bf12_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60c97001bf12_35.action = .yes ∧ qualification check_60c97001bf12_35 e = .yes :=
  review_iff check_60c97001bf12_35 e
example : tests check_60c97001bf12_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第四十一条（节选）　森林公园所在地的公安机关，可以根据需要在森林公园设置公安派出机构，维护森林公园内的治安秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7ee7db05ead_41 : Rule :=
  ⟨"森林公园所在地的公安机关，", "本分句依上下文确定的适用主体", "", "根据需要在森林公园设置公安派出机构，维护森林公园内的治安秩序", .choice⟩
theorem rule_e7ee7db05ead_41 (e : Evidence) :
    review check_e7ee7db05ead_41 e = outcome check_e7ee7db05ead_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7ee7db05ead_41.context = .yes ∧ e.party check_e7ee7db05ead_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7ee7db05ead_41.action = .yes ∧ qualification check_e7ee7db05ead_41 e = .yes :=
  review_iff check_e7ee7db05ead_41 e
example : tests check_e7ee7db05ead_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十八条（节选）　船舶、浮动设施发生水上交通事故，其所有人或者经营人应当在事故发生后二十四小时内向事故发生地海事管理机构提交事故报告书和有关资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43af8a84b3e8_28 : Rule :=
  ⟨"船舶、浮动设施发生水上交通事故", "其所有人或者经营人", "", "在事故发生后二十四小时内向事故发生地海事管理机构提交事故报告书和有关资料", .duty⟩
theorem rule_43af8a84b3e8_28 (e : Evidence) :
    review check_43af8a84b3e8_28 e = outcome check_43af8a84b3e8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_43af8a84b3e8_28.context = .yes ∧ e.party check_43af8a84b3e8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43af8a84b3e8_28.action = .yes ∧ qualification check_43af8a84b3e8_28 e = .yes :=
  review_iff check_43af8a84b3e8_28 e
example : tests check_43af8a84b3e8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十六条（节选）　公路管理机构和公安机关交通管理部门应当依托固定超限超载检测站点或者公路稽查站，对货运车辆进行超限超载检测、检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63873c4e4175_16 : Rule :=
  ⟨"公路管理机构和公安机关交通管理部门", "公路管理机构和公安机关交通管理部门", "", "依托固定超限超载检测站点或者公路稽查站，对货运车辆进行超限超载检测、检查", .duty⟩
theorem rule_63873c4e4175_16 (e : Evidence) :
    review check_63873c4e4175_16 e = outcome check_63873c4e4175_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_63873c4e4175_16.context = .yes ∧ e.party check_63873c4e4175_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63873c4e4175_16.action = .yes ∧ qualification check_63873c4e4175_16 e = .yes :=
  review_iff check_63873c4e4175_16 e
example : tests check_63873c4e4175_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第五条（节选）　法治宣传教育应当与法治实践相结合、与精神文明建设实践相结合、与生产生活实践相结合，坚持围绕中心，服务大局；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c3c4f340eb3_5 : Rule :=
  ⟨"法治宣传教育", "本分句依上下文确定的适用主体", "", "与法治实践相结合、与精神文明建设实践相结合、与生产生活实践相结合，坚持围绕中心，服务大局", .duty⟩
theorem rule_2c3c4f340eb3_5 (e : Evidence) :
    review check_2c3c4f340eb3_5 e = outcome check_2c3c4f340eb3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c3c4f340eb3_5.context = .yes ∧ e.party check_2c3c4f340eb3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c3c4f340eb3_5.action = .yes ∧ qualification check_2c3c4f340eb3_5 e = .yes :=
  review_iff check_2c3c4f340eb3_5 e
example : tests check_2c3c4f340eb3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十四条（节选）　车站、机场、港口、医院、银行、邮政等管理单位，应当在其管理的公共区域建立法治宣传教育设施，开展多种形式的公益法治宣传教育活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c3c4f340eb3_24 : Rule :=
  ⟨"车站、机场、港口、医院、银行、邮政等管理单位，", "本分句依上下文确定的适用主体", "", "在其管理的公共区域建立法治宣传教育设施，开展多种形式的公益法治宣传教育活动", .duty⟩
theorem rule_2c3c4f340eb3_24 (e : Evidence) :
    review check_2c3c4f340eb3_24 e = outcome check_2c3c4f340eb3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c3c4f340eb3_24.context = .yes ∧ e.party check_2c3c4f340eb3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c3c4f340eb3_24.action = .yes ∧ qualification check_2c3c4f340eb3_24 e = .yes :=
  review_iff check_2c3c4f340eb3_24 e
example : tests check_2c3c4f340eb3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十二条（节选）　有关行政部门在各自的职责范围内，应当定期或者不定期对经营者提供的商品和服务进行抽查、检验，通过本部门网站等媒体向社会公布抽查、检验结果，发布消费警示信息，查处侵害消费者合法权益的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb3019d1c5c5_42 : Rule :=
  ⟨"有关行政部门在各自的职责范围内，", "本分句依上下文确定的适用主体", "", "定期或者不定期对经营者提供的商品和服务进行抽查、检验，通过本部门网站等媒体向社会公布抽查、检验结果，发布消费警示信息，查处侵害消费者合法权益的违法行为", .duty⟩
theorem rule_eb3019d1c5c5_42 (e : Evidence) :
    review check_eb3019d1c5c5_42 e = outcome check_eb3019d1c5c5_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb3019d1c5c5_42.context = .yes ∧ e.party check_eb3019d1c5c5_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb3019d1c5c5_42.action = .yes ∧ qualification check_eb3019d1c5c5_42 e = .yes :=
  review_iff check_eb3019d1c5c5_42 e
example : tests check_eb3019d1c5c5_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十一条（节选）　有固定生产经营场所且具有一定规模的个体工商户，应当履行单位消防安全职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_797aea3f5e44_21 : Rule :=
  ⟨"有固定生产经营场所且具有一定规模的个体工商户，", "本分句依上下文确定的适用主体", "", "履行单位消防安全职责", .duty⟩
theorem rule_797aea3f5e44_21 (e : Evidence) :
    review check_797aea3f5e44_21 e = outcome check_797aea3f5e44_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_797aea3f5e44_21.context = .yes ∧ e.party check_797aea3f5e44_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797aea3f5e44_21.action = .yes ∧ qualification check_797aea3f5e44_21 e = .yes :=
  review_iff check_797aea3f5e44_21 e
example : tests check_797aea3f5e44_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十六条（节选）　高层建筑的业主、使用人、物业服务企业或者统一管理人，应当落实消防安全责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_797aea3f5e44_26 : Rule :=
  ⟨"高层建筑的业主、使用人、物业服务企业或者统一管理人，", "本分句依上下文确定的适用主体", "", "落实消防安全责任", .duty⟩
theorem rule_797aea3f5e44_26 (e : Evidence) :
    review check_797aea3f5e44_26 e = outcome check_797aea3f5e44_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_797aea3f5e44_26.context = .yes ∧ e.party check_797aea3f5e44_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797aea3f5e44_26.action = .yes ∧ qualification check_797aea3f5e44_26 e = .yes :=
  review_iff check_797aea3f5e44_26 e
example : tests check_797aea3f5e44_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十二条（节选）　公共交通运输工具应当配置必要的灭火、逃生、救生器材，在明显位置标明紧急疏散警示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_797aea3f5e44_42 : Rule :=
  ⟨"公共交通运输工具", "本分句依上下文确定的适用主体", "", "配置必要的灭火、逃生、救生器材，在明显位置标明紧急疏散警示", .duty⟩
theorem rule_797aea3f5e44_42 (e : Evidence) :
    review check_797aea3f5e44_42 e = outcome check_797aea3f5e44_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_797aea3f5e44_42.context = .yes ∧ e.party check_797aea3f5e44_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797aea3f5e44_42.action = .yes ∧ qualification check_797aea3f5e44_42 e = .yes :=
  review_iff check_797aea3f5e44_42 e
example : tests check_797aea3f5e44_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十四条（节选）　任何单位发生火灾，应当立即组织力量扑救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_797aea3f5e44_54 : Rule :=
  ⟨"任何单位发生火灾，", "本分句依上下文确定的适用主体", "立即", "组织力量扑救", .duty⟩
theorem rule_797aea3f5e44_54 (e : Evidence) :
    review check_797aea3f5e44_54 e = outcome check_797aea3f5e44_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_797aea3f5e44_54.context = .yes ∧ e.party check_797aea3f5e44_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797aea3f5e44_54.action = .yes ∧ qualification check_797aea3f5e44_54 e = .yes :=
  review_iff check_797aea3f5e44_54 e
example : tests check_797aea3f5e44_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第六条（节选）　淮河流域排放水污染物的企业事业单位和其他生产经营者（以下简称排污单位），不得超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标排放水污染物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf22a455649_6 : Rule :=
  ⟨"淮河流域排放水污染物的企业事业单位和其他生产经营者（以下简称排污单位），", "本分句依上下文确定的适用主体", "", "超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标排放水污染物", .ban⟩
theorem rule_4cf22a455649_6 (e : Evidence) :
    review check_4cf22a455649_6 e = outcome check_4cf22a455649_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf22a455649_6.context = .yes ∧ e.party check_4cf22a455649_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf22a455649_6.action = .yes ∧ qualification check_4cf22a455649_6 e = .yes :=
  review_iff check_4cf22a455649_6 e
example : tests check_4cf22a455649_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十条（节选）　向水体排放含热废水，应当采取措施，保证水体的水温符合水环境质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4cf22a455649_20 : Rule :=
  ⟨"向水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证水体的水温符合水环境质量标准", .duty⟩
theorem rule_4cf22a455649_20 (e : Evidence) :
    review check_4cf22a455649_20 e = outcome check_4cf22a455649_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf22a455649_20.context = .yes ∧ e.party check_4cf22a455649_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf22a455649_20.action = .yes ∧ qualification check_4cf22a455649_20 e = .yes :=
  review_iff check_4cf22a455649_20 e
example : tests check_4cf22a455649_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十四条（节选）　县级以上人民政府农业（渔业）部门编制湖泊养殖规划，划定用于种植、养殖的区域和面积，确定种植、养殖的方式和规模，应当符合湖泊保护规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_859254ef0180_34 : Rule :=
  ⟨"县级以上人民政府农业（渔业）部门编制湖泊养殖规划，划定用于种植、养殖的区域和面积，确定种植、养殖的方式和规模，", "本分句依上下文确定的适用主体", "", "符合湖泊保护规划", .duty⟩
theorem rule_859254ef0180_34 (e : Evidence) :
    review check_859254ef0180_34 e = outcome check_859254ef0180_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_859254ef0180_34.context = .yes ∧ e.party check_859254ef0180_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_859254ef0180_34.action = .yes ∧ qualification check_859254ef0180_34 e = .yes :=
  review_iff check_859254ef0180_34 e
example : tests check_859254ef0180_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第十一条（节选）　公共场所的空气质量、水质、采光、照明、噪音、顾客用具和卫生设施等应当符合国家卫生标准和要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5f7a5454c9e_11 : Rule :=
  ⟨"公共场所的空气质量、水质、采光、照明、噪音、顾客用具和卫生设施等", "本分句依上下文确定的适用主体", "", "符合国家卫生标准和要求", .duty⟩
theorem rule_e5f7a5454c9e_11 (e : Evidence) :
    review check_e5f7a5454c9e_11 e = outcome check_e5f7a5454c9e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f7a5454c9e_11.context = .yes ∧ e.party check_e5f7a5454c9e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f7a5454c9e_11.action = .yes ∧ qualification check_e5f7a5454c9e_11 e = .yes :=
  review_iff check_e5f7a5454c9e_11 e
example : tests check_e5f7a5454c9e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十条（节选）　建设工程的设计、施工应当符合预防控制病媒生物的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5f7a5454c9e_30 : Rule :=
  ⟨"建设工程的设计、施工", "本分句依上下文确定的适用主体", "", "符合预防控制病媒生物的要求", .duty⟩
theorem rule_e5f7a5454c9e_30 (e : Evidence) :
    review check_e5f7a5454c9e_30 e = outcome check_e5f7a5454c9e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f7a5454c9e_30.context = .yes ∧ e.party check_e5f7a5454c9e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f7a5454c9e_30.action = .yes ∧ qualification check_e5f7a5454c9e_30 e = .yes :=
  review_iff check_e5f7a5454c9e_30 e
example : tests check_e5f7a5454c9e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十三条（节选）　从事病媒生物预防控制的社会服务机构和个人应当依法提供科学有效的社会化服务，并接受爱卫会的指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5f7a5454c9e_33 : Rule :=
  ⟨"从事病媒生物预防控制的社会服务机构和个人", "从事病媒生物预防控制的社会服务机构和个人", "依法", "提供科学有效的社会化服务，并接受爱卫会的指导", .duty⟩
theorem rule_e5f7a5454c9e_33 (e : Evidence) :
    review check_e5f7a5454c9e_33 e = outcome check_e5f7a5454c9e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f7a5454c9e_33.context = .yes ∧ e.party check_e5f7a5454c9e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f7a5454c9e_33.action = .yes ∧ qualification check_e5f7a5454c9e_33 e = .yes :=
  review_iff check_e5f7a5454c9e_33 e
example : tests check_e5f7a5454c9e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十三条（节选）　制止无效的，物业服务企业、业主委员会应当及时报告有关行政管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e5abe519af4_83 : Rule :=
  ⟨"制止无效的", "物业服务企业、业主委员会", "及时", "报告有关行政管理部门", .duty⟩
theorem rule_4e5abe519af4_83 (e : Evidence) :
    review check_4e5abe519af4_83 e = outcome check_4e5abe519af4_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e5abe519af4_83.context = .yes ∧ e.party check_4e5abe519af4_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e5abe519af4_83.action = .yes ∧ qualification check_4e5abe519af4_83 e = .yes :=
  review_iff check_4e5abe519af4_83 e
example : tests check_4e5abe519af4_83 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十六条（节选）　取得特种行业许可证的单位和个人，营业执照或者相关行政许可证件依法被吊销的，公安机关应当注销特种行业许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87282fd196db_26 : Rule :=
  ⟨"取得特种行业许可证的单位和个人，营业执照或者相关行政许可证件依法被吊销的", "公安机关", "", "注销特种行业许可证", .duty⟩
theorem rule_87282fd196db_26 (e : Evidence) :
    review check_87282fd196db_26 e = outcome check_87282fd196db_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_87282fd196db_26.context = .yes ∧ e.party check_87282fd196db_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87282fd196db_26.action = .yes ∧ qualification check_87282fd196db_26 e = .yes :=
  review_iff check_87282fd196db_26 e
example : tests check_87282fd196db_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十三条（节选）　因窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电人应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d623e5a040e0_43 : Rule :=
  ⟨"因窃电行为造成供用电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电人", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_d623e5a040e0_43 (e : Evidence) :
    review check_d623e5a040e0_43 e = outcome check_d623e5a040e0_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d623e5a040e0_43.context = .yes ∧ e.party check_d623e5a040e0_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d623e5a040e0_43.action = .yes ∧ qualification check_d623e5a040e0_43 e = .yes :=
  review_iff check_d623e5a040e0_43 e
example : tests check_d623e5a040e0_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十四条（节选）　申请电动自行车登记的，应当自购车之日起十五日内向公安机关交通管理部门申请登记，填写申请表，交验车辆，提交身份证明、购车发票等来历证明、车辆产品合格证或者进口凭证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b0b2a698710_14 : Rule :=
  ⟨"申请电动自行车登记的，", "本分句依上下文确定的适用主体", "", "自购车之日起十五日内向公安机关交通管理部门申请登记，填写申请表，交验车辆，提交身份证明、购车发票等来历证明、车辆产品合格证或者进口凭证", .duty⟩
theorem rule_8b0b2a698710_14 (e : Evidence) :
    review check_8b0b2a698710_14 e = outcome check_8b0b2a698710_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b0b2a698710_14.context = .yes ∧ e.party check_8b0b2a698710_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b0b2a698710_14.action = .yes ∧ qualification check_8b0b2a698710_14 e = .yes :=
  review_iff check_8b0b2a698710_14 e
example : tests check_8b0b2a698710_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十九条（节选）　长途运输鲜、冻畜禽产品应当具备保质、保鲜条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bf7acbd44e9_19 : Rule :=
  ⟨"长途运输鲜、冻畜禽产品", "长途运输鲜、冻畜禽产品", "", "具备保质、保鲜条件", .duty⟩
theorem rule_5bf7acbd44e9_19 (e : Evidence) :
    review check_5bf7acbd44e9_19 e = outcome check_5bf7acbd44e9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf7acbd44e9_19.context = .yes ∧ e.party check_5bf7acbd44e9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf7acbd44e9_19.action = .yes ∧ qualification check_5bf7acbd44e9_19 e = .yes :=
  review_iff check_5bf7acbd44e9_19 e
example : tests check_5bf7acbd44e9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十一条（节选）　畜产品批发市场、农贸市场等市场举办者，应当依法与进入本市场的畜产品经营者签订质量安全协议，并建立质量安全信用管理制度，引导经营者合法、诚信经营。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bf7acbd44e9_21 : Rule :=
  ⟨"畜产品批发市场、农贸市场等市场举办者，", "本分句依上下文确定的适用主体", "", "依法与进入本市场的畜产品经营者签订质量安全协议，并建立质量安全信用管理制度，引导经营者合法、诚信经营", .duty⟩
theorem rule_5bf7acbd44e9_21 (e : Evidence) :
    review check_5bf7acbd44e9_21 e = outcome check_5bf7acbd44e9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf7acbd44e9_21.context = .yes ∧ e.party check_5bf7acbd44e9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf7acbd44e9_21.action = .yes ∧ qualification check_5bf7acbd44e9_21 e = .yes :=
  review_iff check_5bf7acbd44e9_21 e
example : tests check_5bf7acbd44e9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第三十条（节选）　任何单位和个人有权就畜产品质量安全问题向农业农村、市场监督管理等有关行政管理部门举报和投诉。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bf7acbd44e9_30 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "就畜产品质量安全问题向农业农村、市场监督管理等有关行政管理部门举报和投诉", .right⟩
theorem rule_5bf7acbd44e9_30 (e : Evidence) :
    review check_5bf7acbd44e9_30 e = outcome check_5bf7acbd44e9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf7acbd44e9_30.context = .yes ∧ e.party check_5bf7acbd44e9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf7acbd44e9_30.action = .yes ∧ qualification check_5bf7acbd44e9_30 e = .yes :=
  review_iff check_5bf7acbd44e9_30 e
example : tests check_5bf7acbd44e9_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十四条（节选）　邮政、快递、物流企业应当依照国家和省有关规定实行寄递、托运实名登记制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5438c35b5889_24 : Rule :=
  ⟨"邮政、快递、物流企业", "邮政、快递、物流企业", "", "依照国家和省有关规定实行寄递、托运实名登记制度", .duty⟩
theorem rule_5438c35b5889_24 (e : Evidence) :
    review check_5438c35b5889_24 e = outcome check_5438c35b5889_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_24.context = .yes ∧ e.party check_5438c35b5889_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_24.action = .yes ∧ qualification check_5438c35b5889_24 e = .yes :=
  review_iff check_5438c35b5889_24 e
example : tests check_5438c35b5889_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十一条（节选）　中小学校应当配备专职或者兼职科普辅导员，提供科普读物，开设科普讲座，定期组织科普辅导员进行培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_253f3f6f4997_21 : Rule :=
  ⟨"中小学校", "中小学校", "", "配备专职或者兼职科普辅导员，提供科普读物，开设科普讲座，定期组织科普辅导员进行培训", .duty⟩
theorem rule_253f3f6f4997_21 (e : Evidence) :
    review check_253f3f6f4997_21 e = outcome check_253f3f6f4997_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_253f3f6f4997_21.context = .yes ∧ e.party check_253f3f6f4997_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_253f3f6f4997_21.action = .yes ∧ qualification check_253f3f6f4997_21 e = .yes :=
  review_iff check_253f3f6f4997_21 e
example : tests check_253f3f6f4997_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十三条（节选）　高等院校、科研机构和自然科学、社会科学类社会团体应当组织和支持教师、学生、科研人员开展科普活动、科普研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_253f3f6f4997_23 : Rule :=
  ⟨"高等院校、科研机构和自然科学、社会科学类社会团体", "本分句依上下文确定的适用主体", "", "组织和支持教师、学生、科研人员开展科普活动、科普研究", .duty⟩
theorem rule_253f3f6f4997_23 (e : Evidence) :
    review check_253f3f6f4997_23 e = outcome check_253f3f6f4997_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_253f3f6f4997_23.context = .yes ∧ e.party check_253f3f6f4997_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_253f3f6f4997_23.action = .yes ∧ qualification check_253f3f6f4997_23 e = .yes :=
  review_iff check_253f3f6f4997_23 e
example : tests check_253f3f6f4997_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第四条（节选）　县级以上人民政府有关部门应当在突发事件应急指挥机构的领导下，依法开展各项应对处置工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afac3910cb48_4 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "在突发事件应急指挥机构的领导下，依法开展各项应对处置工作", .duty⟩
theorem rule_afac3910cb48_4 (e : Evidence) :
    review check_afac3910cb48_4 e = outcome check_afac3910cb48_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_afac3910cb48_4.context = .yes ∧ e.party check_afac3910cb48_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afac3910cb48_4.action = .yes ∧ qualification check_afac3910cb48_4 e = .yes :=
  review_iff check_afac3910cb48_4 e
example : tests check_afac3910cb48_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三条（节选）　红色资源的保护和传承，必须坚持中国共产党的领导，增强政治意识、大局意识、核心意识、看齐意识，坚定中国特色社会主义道路自信、理论自信、制度自信、文化自信，坚决维护习近平总书记党中央的核心、全党的核心地位，坚决维护党中央权威和集中统一领导，遵循尊重史实、科学认定、分类保护、合理利用、永续传承的原则，实行党委领导、政府负责、部门协同、社会参与的工作机制，确保历史真实性、风貌完整性和文化延续性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e62c607305a7_3 : Rule :=
  ⟨"红色资源的保护和传承，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，增强政治意识、大局意识、核心意识、看齐意识，坚定中国特色社会主义道路自信、理论自信、制度自信、文化自信，坚决维护习近平总书记党中央的核心、全党的核心地位，坚决维护党中央权威和集中统一领导，遵循尊重史实、科学认定、分类保护、合理利用、永续传承的原则，实行党委领导、政府负责、部门协同、社会参与的工作机制，确保历史真实性、风貌完整性和文化延续性", .duty⟩
theorem rule_e62c607305a7_3 (e : Evidence) :
    review check_e62c607305a7_3 e = outcome check_e62c607305a7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e62c607305a7_3.context = .yes ∧ e.party check_e62c607305a7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e62c607305a7_3.action = .yes ∧ qualification check_e62c607305a7_3 e = .yes :=
  review_iff check_e62c607305a7_3 e
example : tests check_e62c607305a7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十六条（节选）　属于不可移动文物、历史建筑、烈士纪念设施的旧址、遗址、纪念设施或者场所的，应当依法划定保护范围、建设控制地带，并采取相应的保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e62c607305a7_16 : Rule :=
  ⟨"属于不可移动文物、历史建筑、烈士纪念设施的旧址、遗址、纪念设施或者场所的，", "本分句依上下文确定的适用主体", "依法", "划定保护范围、建设控制地带，并采取相应的保护措施", .duty⟩
theorem rule_e62c607305a7_16 (e : Evidence) :
    review check_e62c607305a7_16 e = outcome check_e62c607305a7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e62c607305a7_16.context = .yes ∧ e.party check_e62c607305a7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e62c607305a7_16.action = .yes ∧ qualification check_e62c607305a7_16 e = .yes :=
  review_iff check_e62c607305a7_16 e
example : tests check_e62c607305a7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十四条（节选）　收藏研究单位应当尊重捐赠人或者出借人的意愿，对捐赠或者出借的物品妥善收藏、保管和展示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e62c607305a7_24 : Rule :=
  ⟨"收藏研究单位", "收藏研究单位", "", "尊重捐赠人或者出借人的意愿，对捐赠或者出借的物品妥善收藏、保管和展示", .duty⟩
theorem rule_e62c607305a7_24 (e : Evidence) :
    review check_e62c607305a7_24 e = outcome check_e62c607305a7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e62c607305a7_24.context = .yes ∧ e.party check_e62c607305a7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e62c607305a7_24.action = .yes ∧ qualification check_e62c607305a7_24 e = .yes :=
  review_iff check_e62c607305a7_24 e
example : tests check_e62c607305a7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三十一条（节选）　文化和旅游、退役军人事务、广播电视、电影、教育等部门和单位应当深入挖掘红色资源，组织推出红色题材的舞台艺术、电影、广播、电视、美术、音乐作品，以及群众文艺、网络文艺作品，以优秀的文艺作品讲好红色故事。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e62c607305a7_31 : Rule :=
  ⟨"文化和旅游、退役军人事务、广播电视、电影、教育等部门和单位", "文化和旅游、退役军人事务、广播电视、电影、教育等部门和单位", "", "深入挖掘红色资源，组织推出红色题材的舞台艺术、电影、广播、电视、美术、音乐作品，以及群众文艺、网络文艺作品，以优秀的文艺作品讲好红色故事", .duty⟩
theorem rule_e62c607305a7_31 (e : Evidence) :
    review check_e62c607305a7_31 e = outcome check_e62c607305a7_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e62c607305a7_31.context = .yes ∧ e.party check_e62c607305a7_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e62c607305a7_31.action = .yes ∧ qualification check_e62c607305a7_31 e = .yes :=
  review_iff check_e62c607305a7_31 e
example : tests check_e62c607305a7_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十九条（节选）　老年教育机构应当为老年人接受教育提供便利条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43e4e6395104_19 : Rule :=
  ⟨"老年教育机构", "老年教育机构", "", "为老年人接受教育提供便利条件", .duty⟩
theorem rule_43e4e6395104_19 (e : Evidence) :
    review check_43e4e6395104_19 e = outcome check_43e4e6395104_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_43e4e6395104_19.context = .yes ∧ e.party check_43e4e6395104_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43e4e6395104_19.action = .yes ∧ qualification check_43e4e6395104_19 e = .yes :=
  review_iff check_43e4e6395104_19 e
example : tests check_43e4e6395104_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第三条（节选）　节能工作应当坚持节约资源的基本国策，实施节约与开发并举、把节约放在首位的能源发展战略；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b082d3eb167_3 : Rule :=
  ⟨"节能工作", "节能工作", "", "坚持节约资源的基本国策，实施节约与开发并举、把节约放在首位的能源发展战略", .duty⟩
theorem rule_2b082d3eb167_3 (e : Evidence) :
    review check_2b082d3eb167_3 e = outcome check_2b082d3eb167_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b082d3eb167_3.context = .yes ∧ e.party check_2b082d3eb167_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b082d3eb167_3.action = .yes ∧ qualification check_2b082d3eb167_3 e = .yes :=
  review_iff check_2b082d3eb167_3 e
example : tests check_2b082d3eb167_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第七条（节选）　省人民政府、血防区各级人民政府对在血防工作中作出显著成绩的组织和个人，应当给予奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8719fa7cbd7e_7 : Rule :=
  ⟨"省人民政府、血防区各级人民政府对在血防工作中作出显著成绩的组织和个人，", "本分句依上下文确定的适用主体", "", "给予奖励", .duty⟩
theorem rule_8719fa7cbd7e_7 (e : Evidence) :
    review check_8719fa7cbd7e_7 e = outcome check_8719fa7cbd7e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8719fa7cbd7e_7.context = .yes ∧ e.party check_8719fa7cbd7e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8719fa7cbd7e_7.action = .yes ∧ qualification check_8719fa7cbd7e_7 e = .yes :=
  review_iff check_8719fa7cbd7e_7 e
example : tests check_8719fa7cbd7e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十条（节选）　在有钉螺地带应当结合农田改造、水利建设、植树造林和水产养殖，改造钉螺孳生环境，灭杀钉螺，防止钉螺扩散。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8719fa7cbd7e_20 : Rule :=
  ⟨"在有钉螺地带", "本分句依上下文确定的适用主体", "", "结合农田改造、水利建设、植树造林和水产养殖，改造钉螺孳生环境，灭杀钉螺，防止钉螺扩散", .duty⟩
theorem rule_8719fa7cbd7e_20 (e : Evidence) :
    review check_8719fa7cbd7e_20 e = outcome check_8719fa7cbd7e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8719fa7cbd7e_20.context = .yes ∧ e.party check_8719fa7cbd7e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8719fa7cbd7e_20.action = .yes ∧ qualification check_8719fa7cbd7e_20 e = .yes :=
  review_iff check_8719fa7cbd7e_20 e
example : tests check_8719fa7cbd7e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十四条（节选）　施药地的乡（镇）人民政府、街道办事处，应当在施药前10日，采取适当的形式公告施药的时间、地点、药品种类、影响范围和注意事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8719fa7cbd7e_24 : Rule :=
  ⟨"施药地的乡（镇）人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "在施药前10日，采取适当的形式公告施药的时间、地点、药品种类、影响范围和注意事项", .duty⟩
theorem rule_8719fa7cbd7e_24 (e : Evidence) :
    review check_8719fa7cbd7e_24 e = outcome check_8719fa7cbd7e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8719fa7cbd7e_24.context = .yes ∧ e.party check_8719fa7cbd7e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8719fa7cbd7e_24.action = .yes ∧ qualification check_8719fa7cbd7e_24 e = .yes :=
  review_iff check_8719fa7cbd7e_24 e
example : tests check_8719fa7cbd7e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十九条（节选）　制造的计量器具，不得低于原批准型式的技术指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8ba5ef856ed_29 : Rule :=
  ⟨"制造的计量器具，", "本分句依上下文确定的适用主体", "", "低于原批准型式的技术指标", .ban⟩
theorem rule_e8ba5ef856ed_29 (e : Evidence) :
    review check_e8ba5ef856ed_29 e = outcome check_e8ba5ef856ed_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8ba5ef856ed_29.context = .yes ∧ e.party check_e8ba5ef856ed_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8ba5ef856ed_29.action = .yes ∧ qualification check_e8ba5ef856ed_29 e = .yes :=
  review_iff check_e8ba5ef856ed_29 e
example : tests check_e8ba5ef856ed_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十一条（节选）　从事危险货物运输的人员、车辆、容器、装卸机械工具等，应当符合国家有关危险货物运输的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36842c2a0965_31 : Rule :=
  ⟨"从事危险货物运输的人员、车辆、容器、装卸机械工具等，", "本分句依上下文确定的适用主体", "", "符合国家有关危险货物运输的规定", .duty⟩
theorem rule_36842c2a0965_31 (e : Evidence) :
    review check_36842c2a0965_31 e = outcome check_36842c2a0965_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_36842c2a0965_31.context = .yes ∧ e.party check_36842c2a0965_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36842c2a0965_31.action = .yes ∧ qualification check_36842c2a0965_31 e = .yes :=
  review_iff check_36842c2a0965_31 e
example : tests check_36842c2a0965_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十六条（节选）　客运经营者、货运经营者应当加强对从业人员的安全教育、职业道德教育、心理健康教育，开展心理健康状况排查，确保道路运输安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36842c2a0965_36 : Rule :=
  ⟨"客运经营者、货运经营者", "客运经营者、货运经营者", "", "加强对从业人员的安全教育、职业道德教育、心理健康教育，开展心理健康状况排查，确保道路运输安全", .duty⟩
theorem rule_36842c2a0965_36 (e : Evidence) :
    review check_36842c2a0965_36 e = outcome check_36842c2a0965_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_36842c2a0965_36.context = .yes ∧ e.party check_36842c2a0965_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36842c2a0965_36.action = .yes ∧ qualification check_36842c2a0965_36 e = .yes :=
  review_iff check_36842c2a0965_36 e
example : tests check_36842c2a0965_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十七条（节选）　发生交通事故、自然灾害、公共卫生以及其他突发事件时，县级以上人民政府或者有关部门可以统一调度、指挥客运经营者、货运经营者，并依法对承担运输任务的客运经营者、货运经营者给予补偿。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36842c2a0965_37 : Rule :=
  ⟨"发生交通事故、自然灾害、公共卫生以及其他突发事件时", "县级以上人民政府或者有关部门", "", "统一调度、指挥客运经营者、货运经营者，并依法对承担运输任务的客运经营者、货运经营者给予补偿", .choice⟩
theorem rule_36842c2a0965_37 (e : Evidence) :
    review check_36842c2a0965_37 e = outcome check_36842c2a0965_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_36842c2a0965_37.context = .yes ∧ e.party check_36842c2a0965_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36842c2a0965_37.action = .yes ∧ qualification check_36842c2a0965_37 e = .yes :=
  review_iff check_36842c2a0965_37 e
example : tests check_36842c2a0965_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第五条（节选）　邮政企业、快递企业应当加强服务质量管理和用户信息保密工作，完善安全保障措施，为用户提供迅速、准确、安全、方便的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38ca8aab94c8_5 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "加强服务质量管理和用户信息保密工作，完善安全保障措施，为用户提供迅速、准确、安全、方便的服务", .duty⟩
theorem rule_38ca8aab94c8_5 (e : Evidence) :
    review check_38ca8aab94c8_5 e = outcome check_38ca8aab94c8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_38ca8aab94c8_5.context = .yes ∧ e.party check_38ca8aab94c8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38ca8aab94c8_5.action = .yes ∧ qualification check_38ca8aab94c8_5 e = .yes :=
  review_iff check_38ca8aab94c8_5 e
example : tests check_38ca8aab94c8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十四条（节选）　作业单位应当按照规定向海事管理机构报告作业时间、作业内容等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0207cd7bf41_34 : Rule :=
  ⟨"作业单位", "作业单位", "", "按照规定向海事管理机构报告作业时间、作业内容等信息", .duty⟩
theorem rule_a0207cd7bf41_34 (e : Evidence) :
    review check_a0207cd7bf41_34 e = outcome check_a0207cd7bf41_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0207cd7bf41_34.context = .yes ∧ e.party check_a0207cd7bf41_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0207cd7bf41_34.action = .yes ∧ qualification check_a0207cd7bf41_34 e = .yes :=
  review_iff check_a0207cd7bf41_34 e
example : tests check_a0207cd7bf41_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十五条（节选）　船舶为水上服务区、水上加油站趸船补给散装货物燃料，或者水上服务区、水上加油站趸船为供油船补给散装货物燃料，应当采取相应的船舶污染防治措施，依法办理水上过驳手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0207cd7bf41_35 : Rule :=
  ⟨"船舶为水上服务区、水上加油站趸船补给散装货物燃料，或者水上服务区、水上加油站趸船为供油船补给散装货物燃料，", "本分句依上下文确定的适用主体", "", "采取相应的船舶污染防治措施，依法办理水上过驳手续", .duty⟩
theorem rule_a0207cd7bf41_35 (e : Evidence) :
    review check_a0207cd7bf41_35 e = outcome check_a0207cd7bf41_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0207cd7bf41_35.context = .yes ∧ e.party check_a0207cd7bf41_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0207cd7bf41_35.action = .yes ∧ qualification check_a0207cd7bf41_35 e = .yes :=
  review_iff check_a0207cd7bf41_35 e
example : tests check_a0207cd7bf41_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十四条（节选）　新建、扩建、改建建设工程，应当达到抗震设防要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef08af2fbc0a_14 : Rule :=
  ⟨"新建、扩建、改建建设工程，", "本分句依上下文确定的适用主体", "", "达到抗震设防要求", .duty⟩
theorem rule_ef08af2fbc0a_14 (e : Evidence) :
    review check_ef08af2fbc0a_14 e = outcome check_ef08af2fbc0a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef08af2fbc0a_14.context = .yes ∧ e.party check_ef08af2fbc0a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef08af2fbc0a_14.action = .yes ∧ qualification check_ef08af2fbc0a_14 e = .yes :=
  review_iff check_ef08af2fbc0a_14 e
example : tests check_ef08af2fbc0a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第二十六条（节选）　地震预报意见发布后，省人民政府根据预报的震情，可以宣布有关区域进入临震应急期。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef08af2fbc0a_26 : Rule :=
  ⟨"地震预报意见发布后，省人民政府根据预报的震情，", "本分句依上下文确定的适用主体", "", "宣布有关区域进入临震应急期", .choice⟩
theorem rule_ef08af2fbc0a_26 (e : Evidence) :
    review check_ef08af2fbc0a_26 e = outcome check_ef08af2fbc0a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef08af2fbc0a_26.context = .yes ∧ e.party check_ef08af2fbc0a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef08af2fbc0a_26.action = .yes ∧ qualification check_ef08af2fbc0a_26 e = .yes :=
  review_iff check_ef08af2fbc0a_26 e
example : tests check_ef08af2fbc0a_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第十六条（节选）　非煤矿山的安全、水土保持、环境保护设施，应当与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a6a6185dab3_16 : Rule :=
  ⟨"非煤矿山的安全、水土保持、环境保护设施，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_9a6a6185dab3_16 (e : Evidence) :
    review check_9a6a6185dab3_16 e = outcome check_9a6a6185dab3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a6a6185dab3_16.context = .yes ∧ e.party check_9a6a6185dab3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a6a6185dab3_16.action = .yes ∧ qualification check_9a6a6185dab3_16 e = .yes :=
  review_iff check_9a6a6185dab3_16 e
example : tests check_9a6a6185dab3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第二十八条（节选）　非煤矿山企业建设生产专用道路应当避开生态环境敏感区和脆弱区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a6a6185dab3_28 : Rule :=
  ⟨"非煤矿山企业建设生产专用道路", "非煤矿山企业建设生产专用道路", "", "避开生态环境敏感区和脆弱区", .duty⟩
theorem rule_9a6a6185dab3_28 (e : Evidence) :
    review check_9a6a6185dab3_28 e = outcome check_9a6a6185dab3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a6a6185dab3_28.context = .yes ∧ e.party check_9a6a6185dab3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a6a6185dab3_28.action = .yes ∧ qualification check_9a6a6185dab3_28 e = .yes :=
  review_iff check_9a6a6185dab3_28 e
example : tests check_9a6a6185dab3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第九条（节选）　国有资源有偿使用收入，应当依据法律、法规或者按照国务院和省人民政府及其财政部门的规定设立。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_375558b297a5_9 : Rule :=
  ⟨"国有资源有偿使用收入，", "本分句依上下文确定的适用主体", "", "依据法律、法规或者按照国务院和省人民政府及其财政部门的规定设立", .duty⟩
theorem rule_375558b297a5_9 (e : Evidence) :
    review check_375558b297a5_9 e = outcome check_375558b297a5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_375558b297a5_9.context = .yes ∧ e.party check_375558b297a5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375558b297a5_9.action = .yes ∧ qualification check_375558b297a5_9 e = .yes :=
  review_iff check_375558b297a5_9 e
example : tests check_375558b297a5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第四条（节选）　新闻出版、广播电视等有关部门应当做好预防接种的宣传工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03ed492b3fcc_4 : Rule :=
  ⟨"新闻出版、广播电视等有关部门", "新闻出版、广播电视等有关部门", "", "做好预防接种的宣传工作", .duty⟩
theorem rule_03ed492b3fcc_4 (e : Evidence) :
    review check_03ed492b3fcc_4 e = outcome check_03ed492b3fcc_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_03ed492b3fcc_4.context = .yes ∧ e.party check_03ed492b3fcc_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03ed492b3fcc_4.action = .yes ∧ qualification check_03ed492b3fcc_4 e = .yes :=
  review_iff check_03ed492b3fcc_4 e
example : tests check_03ed492b3fcc_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十三条（节选）　疾病预防控制机构应当为托幼机构、学校查验预防接种证等提供技术指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03ed492b3fcc_13 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制机构", "", "为托幼机构、学校查验预防接种证等提供技术指导", .duty⟩
theorem rule_03ed492b3fcc_13 (e : Evidence) :
    review check_03ed492b3fcc_13 e = outcome check_03ed492b3fcc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_03ed492b3fcc_13.context = .yes ∧ e.party check_03ed492b3fcc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03ed492b3fcc_13.action = .yes ∧ qualification check_03ed492b3fcc_13 e = .yes :=
  review_iff check_03ed492b3fcc_13 e
example : tests check_03ed492b3fcc_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第三十条（节选）　预防接种异常反应补偿应当及时、便民、合理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03ed492b3fcc_30 : Rule :=
  ⟨"预防接种异常反应补偿", "预防接种异常反应补偿", "", "及时、便民、合理", .duty⟩
theorem rule_03ed492b3fcc_30 (e : Evidence) :
    review check_03ed492b3fcc_30 e = outcome check_03ed492b3fcc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_03ed492b3fcc_30.context = .yes ∧ e.party check_03ed492b3fcc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03ed492b3fcc_30.action = .yes ∧ qualification check_03ed492b3fcc_30 e = .yes :=
  review_iff check_03ed492b3fcc_30 e
example : tests check_03ed492b3fcc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十一条（节选）　设区的市、县级人民政府应当按照方便群众生活、促进食品安全的需要，统筹规划、合理布局适合食品小作坊、小餐饮、食品摊贩集中生产经营的场所，配套建设必要的给水、排污等设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc44524b33ec_31 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "按照方便群众生活、促进食品安全的需要，统筹规划、合理布局适合食品小作坊、小餐饮、食品摊贩集中生产经营的场所，配套建设必要的给水、排污等设施", .duty⟩
theorem rule_fc44524b33ec_31 (e : Evidence) :
    review check_fc44524b33ec_31 e = outcome check_fc44524b33ec_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_31.context = .yes ∧ e.party check_fc44524b33ec_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_31.action = .yes ∧ qualification check_fc44524b33ec_31 e = .yes :=
  review_iff check_fc44524b33ec_31 e
example : tests check_fc44524b33ec_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十条（节选）　县级以上人民政府食品安全监督管理部门可以委托具有法定资质的食品检验机构或者专业机构承担食品安全抽样工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc44524b33ec_60 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "县级以上人民政府食品安全监督管理部门", "", "委托具有法定资质的食品检验机构或者专业机构承担食品安全抽样工作", .choice⟩
theorem rule_fc44524b33ec_60 (e : Evidence) :
    review check_fc44524b33ec_60 e = outcome check_fc44524b33ec_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc44524b33ec_60.context = .yes ∧ e.party check_fc44524b33ec_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc44524b33ec_60.action = .yes ∧ qualification check_fc44524b33ec_60 e = .yes :=
  review_iff check_fc44524b33ec_60 e
example : tests check_fc44524b33ec_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第十三条（节选）　地表水饮用水水源一级保护区内的水质，不得低于国家《地表水环境质量标准》Ⅱ类标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b619e11c8a_13 : Rule :=
  ⟨"地表水饮用水水源一级保护区内的水质，", "本分句依上下文确定的适用主体", "", "低于国家《地表水环境质量标准》Ⅱ类标准", .ban⟩
theorem rule_18b619e11c8a_13 (e : Evidence) :
    review check_18b619e11c8a_13 e = outcome check_18b619e11c8a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b619e11c8a_13.context = .yes ∧ e.party check_18b619e11c8a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b619e11c8a_13.action = .yes ∧ qualification check_18b619e11c8a_13 e = .yes :=
  review_iff check_18b619e11c8a_13 e
example : tests check_18b619e11c8a_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四条（节选）　巢湖流域水污染防治，必须践行绿水青山就是金山银山理念，贯彻落实国家有关决策部署，坚持保护优先、预防为主、统一规划、综合治理、公众参与、损害担责的原则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2a9deaf6849_4 : Rule :=
  ⟨"巢湖流域水污染防治，", "本分句依上下文确定的适用主体", "", "践行绿水青山就是金山银山理念，贯彻落实国家有关决策部署，坚持保护优先、预防为主、统一规划、综合治理、公众参与、损害担责的原则", .duty⟩
theorem rule_f2a9deaf6849_4 (e : Evidence) :
    review check_f2a9deaf6849_4 e = outcome check_f2a9deaf6849_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2a9deaf6849_4.context = .yes ∧ e.party check_f2a9deaf6849_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2a9deaf6849_4.action = .yes ∧ qualification check_f2a9deaf6849_4 e = .yes :=
  review_iff check_f2a9deaf6849_4 e
example : tests check_f2a9deaf6849_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第八条（节选）　汤口镇等与风景名胜区毗邻乡镇的建设规划、建筑物的设计，应当与风景名胜区的景观相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f60178427837_8 : Rule :=
  ⟨"汤口镇等与风景名胜区毗邻乡镇的建设规划、建筑物的设计，", "本分句依上下文确定的适用主体", "", "与风景名胜区的景观相协调", .duty⟩
theorem rule_f60178427837_8 (e : Evidence) :
    review check_f60178427837_8 e = outcome check_f60178427837_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f60178427837_8.context = .yes ∧ e.party check_f60178427837_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f60178427837_8.action = .yes ∧ qualification check_f60178427837_8 e = .yes :=
  review_iff check_f60178427837_8 e
example : tests check_f60178427837_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
