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

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第四条（节选）　村（居）民委员会应当根据村（居）民需求开展群众性阅读活动，并协助做好其他全民阅读促进工作。
并列义务
-/
def check_e2026add92f2_4 : Clause := .both "村（居）民委员会" "根据村（居）民需求开展群众性阅读活动" "协助做好其他全民阅读促进工作"
theorem rule_e2026add92f2_4 (f : Key → Fact) :
    evaluate check_e2026add92f2_4 f = .opposed ↔ Opposed check_e2026add92f2_4 f :=
  opposed_iff _ _
example : probes check_e2026add92f2_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_2a8025cadf57_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_2a8025cadf57_36 (f : Key → Fact) :
    evaluate check_2a8025cadf57_36 f = .opposed ↔ Opposed check_2a8025cadf57_36 f :=
  opposed_iff _ _
example : probes check_2a8025cadf57_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十二条（节选）　对有关的专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的，应当向有关的专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_2a8025cadf57_42 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的" "" "向有关的专门委员会或者常务委员会有关工作机构反馈"
theorem rule_2a8025cadf57_42 (f : Key → Fact) :
    evaluate check_2a8025cadf57_42 f = .opposed ↔ Opposed check_2a8025cadf57_42 f :=
  opposed_iff _ _
example : probes check_2a8025cadf57_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十四条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_2a8025cadf57_54 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_2a8025cadf57_54 (f : Key → Fact) :
    evaluate check_2a8025cadf57_54 f = .opposed ↔ Opposed check_2a8025cadf57_54 f :=
  opposed_iff _ _
example : probes check_2a8025cadf57_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_2a8025cadf57_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_2a8025cadf57_64 (f : Key → Fact) :
    evaluate check_2a8025cadf57_64 f = .opposed ↔ Opposed check_2a8025cadf57_64 f :=
  opposed_iff _ _
example : probes check_2a8025cadf57_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第二十七条（节选）　现有环境卫生设施不符合国家、省的有关规定或者相关环境卫生标准的，应当予以改造。
条件义务
-/
def check_00aef399f7f7_27 : Clause := .duty "现有环境卫生设施不符合国家、省的有关规定或者相关环境卫生标准的" "" "予以改造"
theorem rule_00aef399f7f7_27 (f : Key → Fact) :
    evaluate check_00aef399f7f7_27 f = .opposed ↔ Opposed check_00aef399f7f7_27 f :=
  opposed_iff _ _
example : probes check_00aef399f7f7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对工业园区建设发展促进工作的经费保障，并鼓励和引导社会资本参与工业园区建设。
并列义务
-/
def check_116f64bd05ae_3 : Clause := .both "市、县（市、区）人民政府" "加强对工业园区建设发展促进工作的经费保障" "鼓励和引导社会资本参与工业园区建设"
theorem rule_116f64bd05ae_3 (f : Key → Fact) :
    evaluate check_116f64bd05ae_3 f = .opposed ↔ Opposed check_116f64bd05ae_3 f :=
  opposed_iff _ _
example : probes check_116f64bd05ae_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十六条（节选）　城镇排水主管部门应当在易涝点等重点部位设置积水深度监测和预警信息显示设施，并将监测和预警信息与应急管理、交通运输、公安等相关部门共享。
并列义务
-/
def check_a17d194bf51c_16 : Clause := .both "城镇排水主管部门" "在易涝点等重点部位设置积水深度监测和预警信息显示设施" "将监测和预警信息与应急管理、交通运输、公安等相关部门共享"
theorem rule_a17d194bf51c_16 (f : Key → Fact) :
    evaluate check_a17d194bf51c_16 f = .opposed ↔ Opposed check_a17d194bf51c_16 f :=
  opposed_iff _ _
example : probes check_a17d194bf51c_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十五条（节选）　未重建、改建或者采取临时措施的，不得拆除、改动城镇公共排水与污水处理设施。
条件禁止
-/
def check_a17d194bf51c_25 : Clause := .ban "未重建、改建或者采取临时措施的" "" "拆除、改动城镇公共排水与污水处理设施"
theorem rule_a17d194bf51c_25 (f : Key → Fact) :
    evaluate check_a17d194bf51c_25 f = .opposed ↔ Opposed check_a17d194bf51c_25 f :=
  opposed_iff _ _
example : probes check_a17d194bf51c_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十二条（节选）　县（市、区）人民政府应当根据当地实际制定农村生活污水处理专项规划（方案）和年度计划，并组织实施。
并列义务
-/
def check_a17d194bf51c_42 : Clause := .both "县（市、区）人民政府" "根据当地实际制定农村生活污水处理专项规划（方案）和年度计划" "组织实施"
theorem rule_a17d194bf51c_42 (f : Key → Fact) :
    evaluate check_a17d194bf51c_42 f = .opposed ↔ Opposed check_a17d194bf51c_42 f :=
  opposed_iff _ _
example : probes check_a17d194bf51c_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十五条（节选）　对于群众反映的不文明行为无责任单位处理的，县（市、区）人民政府应当指定责任单位。
条件义务
-/
def check_d797307f3cdf_25 : Clause := .duty "对于群众反映的不文明行为无责任单位处理的" "县（市、区）人民政府" "指定责任单位"
theorem rule_d797307f3cdf_25 (f : Key → Fact) :
    evaluate check_d797307f3cdf_25 f = .opposed ↔ Opposed check_d797307f3cdf_25 f :=
  opposed_iff _ _
example : probes check_d797307f3cdf_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十八条（节选）　在大型活动中因发生不文明行为造成严重不良影响的，市、县（市、区）精神文明建设委员会办事机构应当约谈活动的主办、承办单位。
条件义务
-/
def check_d797307f3cdf_28 : Clause := .duty "在大型活动中因发生不文明行为造成严重不良影响的" "市、县（市、区）精神文明建设委员会办事机构" "约谈活动的主办、承办单位"
theorem rule_d797307f3cdf_28 (f : Key → Fact) :
    evaluate check_d797307f3cdf_28 f = .opposed ↔ Opposed check_d797307f3cdf_28 f :=
  opposed_iff _ _
example : probes check_d797307f3cdf_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第六条（节选）　有暴雨灾害防御任务的有关部门和单位应当明确本部门、本单位的相应责任人，并向社会公布。
并列义务
-/
def check_a3bfdf7b4694_6 : Clause := .both "有暴雨灾害防御任务的有关部门和单位" "明确本部门、本单位的相应责任人" "向社会公布"
theorem rule_a3bfdf7b4694_6 (f : Key → Fact) :
    evaluate check_a3bfdf7b4694_6 f = .opposed ↔ Opposed check_a3bfdf7b4694_6 f :=
  opposed_iff _ _
example : probes check_a3bfdf7b4694_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十二条（节选）　暴雨灾害应急预案编制单位应当建立定期评估制度，并根据实际情况对暴雨灾害应急预案适时修改。
并列义务
-/
def check_a3bfdf7b4694_12 : Clause := .both "暴雨灾害应急预案编制单位" "建立定期评估制度" "根据实际情况对暴雨灾害应急预案适时修改"
theorem rule_a3bfdf7b4694_12 (f : Key → Fact) :
    evaluate check_a3bfdf7b4694_12 f = .opposed ↔ Opposed check_a3bfdf7b4694_12 f :=
  opposed_iff _ _
example : probes check_a3bfdf7b4694_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当每年向本级人民代表大会常务委员会报告上一年度村庄规划建设管理的实施情况，并接受监督。
并列义务
-/
def check_598401ebae92_51 : Clause := .both "市、县（市、区）人民政府" "每年向本级人民代表大会常务委员会报告上一年度村庄规划建设管理的实施情况" "接受监督"
theorem rule_598401ebae92_51 (f : Key → Fact) :
    evaluate check_598401ebae92_51 f = .opposed ↔ Opposed check_598401ebae92_51 f :=
  opposed_iff _ _
example : probes check_598401ebae92_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十八条（节选）　已经建成的生活垃圾处理设施不符合国家和省的有关技术标准和要求的，应当予以改造。
条件义务
-/
def check_00da94801d25_28 : Clause := .duty "已经建成的生活垃圾处理设施不符合国家和省的有关技术标准和要求的" "" "予以改造"
theorem rule_00da94801d25_28 (f : Key → Fact) :
    evaluate check_00da94801d25_28 f = .opposed ↔ Opposed check_00da94801d25_28 f :=
  opposed_iff _ _
example : probes check_00da94801d25_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第六条（节选）　采取公司加农户模式进行畜禽养殖的，公司应当指导农户采取措施做好畜禽养殖污染防治工作。
条件义务
-/
def check_212ff0d5ddb7_6 : Clause := .duty "采取公司加农户模式进行畜禽养殖的" "公司" "指导农户采取措施做好畜禽养殖污染防治工作"
theorem rule_212ff0d5ddb7_6 (f : Key → Fact) :
    evaluate check_212ff0d5ddb7_6 f = .opposed ↔ Opposed check_212ff0d5ddb7_6 f :=
  opposed_iff _ _
example : probes check_212ff0d5ddb7_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第七条（节选）　发现本区域内畜禽养殖污染行为的，应当予以制止并向生态环境等主管部门或者镇人民政府、街道办事处报告。
条件义务
-/
def check_212ff0d5ddb7_7 : Clause := .duty "发现本区域内畜禽养殖污染行为的" "" "予以制止并向生态环境等主管部门或者镇人民政府、街道办事处报告"
theorem rule_212ff0d5ddb7_7 (f : Key → Fact) :
    evaluate check_212ff0d5ddb7_7 f = .opposed ↔ Opposed check_212ff0d5ddb7_7 f :=
  opposed_iff _ _
example : probes check_212ff0d5ddb7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十八条（节选）　采取公司加农户模式进行畜禽养殖的，公司应当协助农户采取有效措施对畜禽养殖废弃物进行综合利用和无害化处理。
条件义务
-/
def check_212ff0d5ddb7_18 : Clause := .duty "采取公司加农户模式进行畜禽养殖的" "公司" "协助农户采取有效措施对畜禽养殖废弃物进行综合利用和无害化处理"
theorem rule_212ff0d5ddb7_18 (f : Key → Fact) :
    evaluate check_212ff0d5ddb7_18 f = .opposed ↔ Opposed check_212ff0d5ddb7_18 f :=
  opposed_iff _ _
example : probes check_212ff0d5ddb7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二十一条（节选）　石材生产加工经营者应当按照国家规定安装、使用用于收集处理含挥发性有机物废气的污染防治设施，并且保证设施正常运行。
并列义务
-/
def check_4f588c050059_21 : Clause := .both "石材生产加工经营者" "按照国家规定安装、使用用于收集处理含挥发性有机物废气的污染防治设施" "保证设施正常运行"
theorem rule_4f588c050059_21 (f : Key → Fact) :
    evaluate check_4f588c050059_21 f = .opposed ↔ Opposed check_4f588c050059_21 f :=
  opposed_iff _ _
example : probes check_4f588c050059_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十条（节选）　磨刀山遗址保护管理机构应当及时派员保护现场，并报郁南县人民政府文物行政部门。
并列义务
-/
def check_ff5339fdfd24_20 : Clause := .both "磨刀山遗址保护管理机构" "及时派员保护现场" "报郁南县人民政府文物行政部门"
theorem rule_ff5339fdfd24_20 (f : Key → Fact) :
    evaluate check_ff5339fdfd24_20 f = .opposed ↔ Opposed check_ff5339fdfd24_20 f :=
  opposed_iff _ _
example : probes check_ff5339fdfd24_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十七条（节选）　使用郁南无核黄皮地理标志证明商标的，生产经营者应当向商标注册人提出申请。
条件义务
-/
def check_1f38f23d24cc_27 : Clause := .duty "使用郁南无核黄皮地理标志证明商标的" "生产经营者" "向商标注册人提出申请"
theorem rule_1f38f23d24cc_27 (f : Key → Fact) :
    evaluate check_1f38f23d24cc_27 f = .opposed ↔ Opposed check_1f38f23d24cc_27 f :=
  opposed_iff _ _
example : probes check_1f38f23d24cc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第三十二条（节选）　郁南县人民政府应当推动建设郁南无核黄皮品牌展示馆和产品体验地，并根据当地实际开展郁南无核黄皮采摘体验等特色文旅活动。
并列义务
-/
def check_1f38f23d24cc_32 : Clause := .both "郁南县人民政府" "推动建设郁南无核黄皮品牌展示馆和产品体验地" "根据当地实际开展郁南无核黄皮采摘体验等特色文旅活动"
theorem rule_1f38f23d24cc_32 (f : Key → Fact) :
    evaluate check_1f38f23d24cc_32 f = .opposed ↔ Opposed check_1f38f23d24cc_32 f :=
  opposed_iff _ _
example : probes check_1f38f23d24cc_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
