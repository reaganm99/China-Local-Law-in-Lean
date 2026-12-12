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

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十七条（节选）　对经营性停车场进行依法征用的，应当予以补偿。
条件义务
-/
def check_3a606ca755fe_17 : Clause := .duty "对经营性停车场进行依法征用的" "" "予以补偿"
theorem rule_3a606ca755fe_17 (f : Key → Fact) :
    evaluate check_3a606ca755fe_17 f = .opposed ↔ Opposed check_3a606ca755fe_17 f :=
  opposed_iff _ _
example : probes check_3a606ca755fe_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十一条（节选）　被检查单位应当如实反映情况，并提供必要的资料。
并列义务
-/
def check_81b68c1c9d14_31 : Clause := .both "被检查单位" "如实反映情况" "提供必要的资料"
theorem rule_81b68c1c9d14_31 (f : Key → Fact) :
    evaluate check_81b68c1c9d14_31 f = .opposed ↔ Opposed check_81b68c1c9d14_31 f :=
  opposed_iff _ _
example : probes check_81b68c1c9d14_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第九条（节选）　对于实名举报的，相关部门应当将处理情况告知举报人、投诉人。
条件义务
-/
def check_f0827efcffa1_9 : Clause := .duty "对于实名举报的" "相关部门" "将处理情况告知举报人、投诉人"
theorem rule_f0827efcffa1_9 (f : Key → Fact) :
    evaluate check_f0827efcffa1_9 f = .opposed ↔ Opposed check_f0827efcffa1_9 f :=
  opposed_iff _ _
example : probes check_f0827efcffa1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十条（节选）　不允许携犬进入的，应当在入口处设置明显的犬只禁入标识。
条件义务
-/
def check_f0827efcffa1_20 : Clause := .duty "不允许携犬进入的" "" "在入口处设置明显的犬只禁入标识"
theorem rule_f0827efcffa1_20 (f : Key → Fact) :
    evaluate check_f0827efcffa1_20 f = .opposed ↔ Opposed check_f0827efcffa1_20 f :=
  opposed_iff _ _
example : probes check_f0827efcffa1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十一条（节选）　携犬人不听从劝阻或者违规进入的，相关管理者或者经营者应当固定证据并向有关部门报告。
条件义务
-/
def check_f0827efcffa1_21 : Clause := .duty "携犬人不听从劝阻或者违规进入的" "相关管理者或者经营者" "固定证据并向有关部门报告"
theorem rule_f0827efcffa1_21 (f : Key → Fact) :
    evaluate check_f0827efcffa1_21 f = .opposed ↔ Opposed check_f0827efcffa1_21 f :=
  opposed_iff _ _
example : probes check_f0827efcffa1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十九条（节选）　养犬人发现饲养的犬只有疑似狂犬病症状的，应当立即向农业农村部门动物防疫机构报告。
条件义务
-/
def check_f0827efcffa1_29 : Clause := .duty "养犬人发现饲养的犬只有疑似狂犬病症状的" "" "立即向农业农村部门动物防疫机构报告"
theorem rule_f0827efcffa1_29 (f : Key → Fact) :
    evaluate check_f0827efcffa1_29 f = .opposed ↔ Opposed check_f0827efcffa1_29 f :=
  opposed_iff _ _
example : probes check_f0827efcffa1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_cc8a510eee99_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_cc8a510eee99_34 (f : Key → Fact) :
    evaluate check_cc8a510eee99_34 f = .opposed ↔ Opposed check_cc8a510eee99_34 f :=
  opposed_iff _ _
example : probes check_cc8a510eee99_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十一条（节选）　对有关的专门委员会提出的审议意见没有采纳的，应当向其反馈。
条件义务
-/
def check_cc8a510eee99_41 : Clause := .duty "对有关的专门委员会提出的审议意见没有采纳的" "" "向其反馈"
theorem rule_cc8a510eee99_41 (f : Key → Fact) :
    evaluate check_cc8a510eee99_41 f = .opposed ↔ Opposed check_cc8a510eee99_41 f :=
  opposed_iff _ _
example : probes check_cc8a510eee99_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十七条（节选）　未按时作出配套具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_cc8a510eee99_67 : Clause := .duty "未按时作出配套具体规定的" "" "向常务委员会说明情况"
theorem rule_cc8a510eee99_67 (f : Key → Fact) :
    evaluate check_cc8a510eee99_67 f = .opposed ↔ Opposed check_cc8a510eee99_67 f :=
  opposed_iff _ _
example : probes check_cc8a510eee99_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十八条（节选）　依法利用自然保护地、海洋、沙滩、山体、森林、湿地、河湖等自然资源开发旅游项目的，应当保护其生物多样性和生态系统完整性。
条件义务
-/
def check_c2c9a1e27bee_18 : Clause := .duty "依法利用自然保护地、海洋、沙滩、山体、森林、湿地、河湖等自然资源开发旅游项目的" "" "保护其生物多样性和生态系统完整性"
theorem rule_c2c9a1e27bee_18 (f : Key → Fact) :
    evaluate check_c2c9a1e27bee_18 f = .opposed ↔ Opposed check_c2c9a1e27bee_18 f :=
  opposed_iff _ _
example : probes check_c2c9a1e27bee_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第九条（节选）　城市更新涉及城镇排水与污水处理设施更新改造的，应当与城市更新同步实施。
条件义务
-/
def check_fad214dbd945_9 : Clause := .duty "城市更新涉及城镇排水与污水处理设施更新改造的" "" "与城市更新同步实施"
theorem rule_fad214dbd945_9 (f : Key → Fact) :
    evaluate check_fad214dbd945_9 f = .opposed ↔ Opposed check_fad214dbd945_9 f :=
  opposed_iff _ _
example : probes check_fad214dbd945_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第十四条（节选）　新建、改建、扩建的建设工程接入自建排水设施的，应当征得自建排水设施产权人或者管理人同意。
条件义务
-/
def check_fad214dbd945_14 : Clause := .duty "新建、改建、扩建的建设工程接入自建排水设施的" "" "征得自建排水设施产权人或者管理人同意"
theorem rule_fad214dbd945_14 (f : Key → Fact) :
    evaluate check_fad214dbd945_14 f = .opposed ↔ Opposed check_fad214dbd945_14 f :=
  opposed_iff _ _
example : probes check_fad214dbd945_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十条（节选）　市、县级人民政府城镇排水与污水处理主管部门应当加强对使用自备水源的单位和个人污水排放行为的监督管理，并按照国家有关规定收取污水处理费。
并列义务
-/
def check_fad214dbd945_30 : Clause := .both "市、县级人民政府城镇排水与污水处理主管部门" "加强对使用自备水源的单位和个人污水排放行为的监督管理" "按照国家有关规定收取污水处理费"
theorem rule_fad214dbd945_30 (f : Key → Fact) :
    evaluate check_fad214dbd945_30 f = .opposed ↔ Opposed check_fad214dbd945_30 f :=
  opposed_iff _ _
example : probes check_fad214dbd945_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十九条（节选）　在公共排水设施保护范围内从事可能影响城镇排水设施安全活动的，应当遵守《城镇排水与污水处理条例》的相关规定。
条件义务
-/
def check_fad214dbd945_39 : Clause := .duty "在公共排水设施保护范围内从事可能影响城镇排水设施安全活动的" "" "遵守《城镇排水与污水处理条例》的相关规定"
theorem rule_fad214dbd945_39 (f : Key → Fact) :
    evaluate check_fad214dbd945_39 f = .opposed ↔ Opposed check_fad214dbd945_39 f :=
  opposed_iff _ _
example : probes check_fad214dbd945_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第八条（节选）　确实需要改变建（构）筑物的样式、材料、色彩的，应当重新申请办理建设工程规划许可。
条件义务
-/
def check_8187ee855d7d_8 : Clause := .duty "确实需要改变建（构）筑物的样式、材料、色彩的" "" "重新申请办理建设工程规划许可"
theorem rule_8187ee855d7d_8 (f : Key → Fact) :
    evaluate check_8187ee855d7d_8 f = .opposed ↔ Opposed check_8187ee855d7d_8 f :=
  opposed_iff _ _
example : probes check_8187ee855d7d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十二条（节选）　景观照明设施出现显示不全或者污浊、陈旧的，其所有人、管理人应当及时维护、修复或者更换。
条件义务
-/
def check_8187ee855d7d_12 : Clause := .duty "景观照明设施出现显示不全或者污浊、陈旧的" "其所有人、管理人" "及时维护、修复或者更换"
theorem rule_8187ee855d7d_12 (f : Key → Fact) :
    evaluate check_8187ee855d7d_12 f = .opposed ↔ Opposed check_8187ee855d7d_12 f :=
  opposed_iff _ _
example : probes check_8187ee855d7d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十八条（节选）　养护、维修和经批准挖掘城市道路的，应当在施工场地设置明显标志和整洁、美观、安全的防围设施。
条件义务
-/
def check_8187ee855d7d_18 : Clause := .duty "养护、维修和经批准挖掘城市道路的" "" "在施工场地设置明显标志和整洁、美观、安全的防围设施"
theorem rule_8187ee855d7d_18 (f : Key → Fact) :
    evaluate check_8187ee855d7d_18 f = .opposed ↔ Opposed check_8187ee855d7d_18 f :=
  opposed_iff _ _
example : probes check_8187ee855d7d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十六条（节选）　市、县（区）人民政府应当明确允许摆设摊点的区域和时间，并向社会公布。
并列义务
-/
def check_8187ee855d7d_26 : Clause := .both "市、县（区）人民政府" "明确允许摆设摊点的区域和时间" "向社会公布"
theorem rule_8187ee855d7d_26 (f : Key → Fact) :
    evaluate check_8187ee855d7d_26 f = .opposed ↔ Opposed check_8187ee855d7d_26 f :=
  opposed_iff _ _
example : probes check_8187ee855d7d_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六条（节选）　未取得质量等级的，不得使用质量等级标志进行宣传和经营。
条件禁止
-/
def check_c815a808ddc9_6 : Clause := .ban "未取得质量等级的" "" "使用质量等级标志进行宣传和经营"
theorem rule_c815a808ddc9_6 (f : Key → Fact) :
    evaluate check_c815a808ddc9_6 f = .opposed ↔ Opposed check_c815a808ddc9_6 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十六条（节选）　在景区及其周边和海水浴场内从事销售旅游纪念品、食品饮料等经营活动的，应当有固定的经营场所或者摊位。
条件义务
-/
def check_c815a808ddc9_26 : Clause := .duty "在景区及其周边和海水浴场内从事销售旅游纪念品、食品饮料等经营活动的" "" "有固定的经营场所或者摊位"
theorem rule_c815a808ddc9_26 (f : Key → Fact) :
    evaluate check_c815a808ddc9_26 f = .opposed ↔ Opposed check_c815a808ddc9_26 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十一条（节选）　在房间内摆放收费物品的，应当在收费物品摆放处显著位置明示物品价格。
条件义务
-/
def check_c815a808ddc9_31 : Clause := .duty "在房间内摆放收费物品的" "" "在收费物品摆放处显著位置明示物品价格"
theorem rule_c815a808ddc9_31 (f : Key → Fact) :
    evaluate check_c815a808ddc9_31 f = .opposed ↔ Opposed check_c815a808ddc9_31 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十五条（节选）　餐饮经营者提供加工服务时需要另收加工费的，应当明示收费办法和标准。
条件义务
-/
def check_c815a808ddc9_35 : Clause := .duty "餐饮经营者提供加工服务时需要另收加工费的" "" "明示收费办法和标准"
theorem rule_c815a808ddc9_35 (f : Key → Fact) :
    evaluate check_c815a808ddc9_35 f = .opposed ↔ Opposed check_c815a808ddc9_35 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四十二条（节选）　停车场经营者应当严格执行价格主管部门核定的收费标准，并在停车场入口处显著位置公示。
并列义务
-/
def check_c815a808ddc9_42 : Clause := .both "停车场经营者" "严格执行价格主管部门核定的收费标准" "在停车场入口处显著位置公示"
theorem rule_c815a808ddc9_42 (f : Key → Fact) :
    evaluate check_c815a808ddc9_42 f = .opposed ↔ Opposed check_c815a808ddc9_42 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四十七条（节选）　自驾游旅游者携带犬只进入本市的，应当遵守《秦皇岛市养犬管理条例》的有关规定。
条件义务
-/
def check_c815a808ddc9_47 : Clause := .duty "自驾游旅游者携带犬只进入本市的" "" "遵守《秦皇岛市养犬管理条例》的有关规定"
theorem rule_c815a808ddc9_47 (f : Key → Fact) :
    evaluate check_c815a808ddc9_47 f = .opposed ↔ Opposed check_c815a808ddc9_47 f :=
  opposed_iff _ _
example : probes check_c815a808ddc9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第五条（节选）　涉及林地转为建设用地的，应当在报告中详细说明。
条件义务
-/
def check_ca4279ab4aa8_5 : Clause := .duty "涉及林地转为建设用地的" "" "在报告中详细说明"
theorem rule_ca4279ab4aa8_5 (f : Key → Fact) :
    evaluate check_ca4279ab4aa8_5 f = .opposed ↔ Opposed check_ca4279ab4aa8_5 f :=
  opposed_iff _ _
example : probes check_ca4279ab4aa8_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十二条（节选）　商业性项目毗邻海水浴场的，应当为公众进入海水浴场设置便捷的通道。
条件义务
-/
def check_89e5066661fc_12 : Clause := .duty "商业性项目毗邻海水浴场的" "" "为公众进入海水浴场设置便捷的通道"
theorem rule_89e5066661fc_12 (f : Key → Fact) :
    evaluate check_89e5066661fc_12 f = .opposed ↔ Opposed check_89e5066661fc_12 f :=
  opposed_iff _ _
example : probes check_89e5066661fc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十七条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_0b9e448314bf_17 : Clause := .ban "海绵城市设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_0b9e448314bf_17 (f : Key → Fact) :
    evaluate check_0b9e448314bf_17 f = .opposed ↔ Opposed check_0b9e448314bf_17 f :=
  opposed_iff _ _
example : probes check_0b9e448314bf_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二十一条（节选）　电力建设项目需要征收土地的，应当按照有关法律、法规的规定办理。
条件义务
-/
def check_c52397c7c526_21 : Clause := .duty "电力建设项目需要征收土地的" "" "按照有关法律、法规的规定办理"
theorem rule_c52397c7c526_21 (f : Key → Fact) :
    evaluate check_c52397c7c526_21 f = .opposed ↔ Opposed check_c52397c7c526_21 f :=
  opposed_iff _ _
example : probes check_c52397c7c526_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十条（节选）　工程建设涉及到长城的，应当绕过长城。
条件义务
-/
def check_c9e49466a76d_10 : Clause := .duty "工程建设涉及到长城的" "" "绕过长城"
theorem rule_c9e49466a76d_10 (f : Key → Fact) :
    evaluate check_c9e49466a76d_10 f = .opposed ↔ Opposed check_c9e49466a76d_10 f :=
  opposed_iff _ _
example : probes check_c9e49466a76d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十二条（节选）　市、县（区）人民政府文物主管部门应当建立本辖区内的长城档案，并根据每年对长城保存现状的检查、评估情况及时进行完善。
并列义务
-/
def check_c9e49466a76d_12 : Clause := .both "市、县（区）人民政府文物主管部门" "建立本辖区内的长城档案" "根据每年对长城保存现状的检查、评估情况及时进行完善"
theorem rule_c9e49466a76d_12 (f : Key → Fact) :
    evaluate check_c9e49466a76d_12 f = .opposed ↔ Opposed check_c9e49466a76d_12 f :=
  opposed_iff _ _
example : probes check_c9e49466a76d_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十八条（节选）　已辟为参观游览区的，应当制定相应的保护管理制度。
条件义务
-/
def check_c9e49466a76d_18 : Clause := .duty "已辟为参观游览区的" "" "制定相应的保护管理制度"
theorem rule_c9e49466a76d_18 (f : Key → Fact) :
    evaluate check_c9e49466a76d_18 f = .opposed ↔ Opposed check_c9e49466a76d_18 f :=
  opposed_iff _ _
example : probes check_c9e49466a76d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第二十九条（节选）　市、县级人民政府应当依据相关规定编制饮用水安全突发事件应急预案，并根据实际情况及时修改完善。
并列义务
-/
def check_52659eff2075_29 : Clause := .both "市、县级人民政府" "依据相关规定编制饮用水安全突发事件应急预案" "根据实际情况及时修改完善"
theorem rule_52659eff2075_29 (f : Key → Fact) :
    evaluate check_52659eff2075_29 f = .opposed ↔ Opposed check_52659eff2075_29 f :=
  opposed_iff _ _
example : probes check_52659eff2075_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
