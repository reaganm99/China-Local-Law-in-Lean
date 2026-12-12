import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十七条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
同案两步履行核对
-/
def check_f9df89fcc933_37 : Rule :=
  ⟨"向常务委员会提出地方性法规案，应当", "同时提出法规草案文本及其说明", "并", "提供必要的参阅资料", .must⟩
theorem rule_f9df89fcc933_37 (e : Evidence) :
    review check_f9df89fcc933_37 e = .met ↔ complete check_f9df89fcc933_37 e :=
  met_iff check_f9df89fcc933_37 e
example : tests check_f9df89fcc933_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十六条（节选）　市人民代表大会常务委员会关于重大事项的决议、决定，有关国家机关应当认真执行，并在决议、决定规定的时间内或者决议、决定生效后六个月内向市人民代表大会常务委员会报告执行情况。
同案两步履行核对
-/
def check_b0c5f2f61d67_16 : Rule :=
  ⟨"市人民代表大会常务委员会关于重大事项的决议、决定，有关国家机关应当", "认真执行", "并", "在决议、决定规定的时间内或者决议、决定生效后六个月内向市人民代表大会常务委员会报告执行情况", .must⟩
theorem rule_b0c5f2f61d67_16 (e : Evidence) :
    review check_b0c5f2f61d67_16 e = .met ↔ complete check_b0c5f2f61d67_16 e :=
  met_iff check_b0c5f2f61d67_16 e
example : tests check_b0c5f2f61d67_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十一条（节选）　对涉企行政事业性收费、政府性基金项目，以及实施政府定价或者指导价的经营服务性收费项目实行清单管理，财政、发改等部门每年应当依法核定，并在政府网站向社会公布清单目录。
同案两步履行核对
-/
def check_0935029951d5_11 : Rule :=
  ⟨"对涉企行政事业性收费、政府性基金项目，以及实施政府定价或者指导价的经营服务性收费项目实行清单管理，财政、发改等部门每年应当", "依法核定", "并", "在政府网站向社会公布清单目录", .must⟩
theorem rule_0935029951d5_11 (e : Evidence) :
    review check_0935029951d5_11 e = .met ↔ complete check_0935029951d5_11 e :=
  met_iff check_0935029951d5_11 e
example : tests check_0935029951d5_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十四条（节选）　市、县人民政府及其有关部门工作人员参加或者组织上述活动，应当遵守住宿、交通、就餐等公务管理有关规定，不得接受馈赠。
同案履行及禁止核对
-/
def check_0935029951d5_54 : Rule :=
  ⟨"市、县人民政府及其有关部门工作人员参加或者组织上述活动，应当", "遵守住宿、交通、就餐等公务管理有关规定", "不得", "接受馈赠", .mustNot⟩
theorem rule_0935029951d5_54 (e : Evidence) :
    review check_0935029951d5_54 e = .met ↔ complete check_0935029951d5_54 e :=
  met_iff check_0935029951d5_54 e
example : tests check_0935029951d5_54 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十九条（节选）　市管理中心应当实施资产保全，及时清理与回收贷款本金和利息。
并列行动分别核对
-/
def check_ed219cc9e0fa_29 : Rule :=
  ⟨"市管理中心应当", "实施资产保全", "", "及时清理与回收贷款本金和利息", .must⟩
theorem rule_ed219cc9e0fa_29 (e : Evidence) :
    review check_ed219cc9e0fa_29 e = .met ↔ complete check_ed219cc9e0fa_29 e :=
  met_iff check_ed219cc9e0fa_29 e
example : tests check_ed219cc9e0fa_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十五条（节选）　地方铁路通过城市居民居住区的路段，产权单位或者相关单位应当设置安全防护设施，并采取有效措施降低噪声、扬尘污染。
同案两步履行核对
-/
def check_cb0a7a86f671_15 : Rule :=
  ⟨"地方铁路通过城市居民居住区的路段，产权单位或者相关单位应当", "设置安全防护设施", "并", "采取有效措施降低噪声、扬尘污染", .must⟩
theorem rule_cb0a7a86f671_15 (e : Evidence) :
    review check_cb0a7a86f671_15 e = .met ↔ complete check_cb0a7a86f671_15 e :=
  met_iff check_cb0a7a86f671_15 e
example : tests check_cb0a7a86f671_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十八条（节选）　涉及有日照需求的建筑物时，建筑间距应当符合国家强制标准和技术规范有关日照的规定，并采取日照间距系数或者日照分析方法确定。
同案两步履行核对
-/
def check_57c46b0142f8_18 : Rule :=
  ⟨"涉及有日照需求的建筑物时，建筑间距应当", "符合国家强制标准和技术规范有关日照的规定", "并", "采取日照间距系数或者日照分析方法确定", .must⟩
theorem rule_57c46b0142f8_18 (e : Evidence) :
    review check_57c46b0142f8_18 e = .met ↔ complete check_57c46b0142f8_18 e :=
  met_iff check_57c46b0142f8_18 e
example : tests check_57c46b0142f8_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十三条（节选）　在本市实行相对集中行政处罚权的区域，城乡规划主管部门在进行施工放线、验线、验槽以及规划核实的过程中，应当通知行使相对集中行政处罚权的部门全程参与，并提供相关资料。
同案两步履行核对
-/
def check_57c46b0142f8_43 : Rule :=
  ⟨"在本市实行相对集中行政处罚权的区域，城乡规划主管部门在进行施工放线、验线、验槽以及规划核实的过程中，应当", "通知行使相对集中行政处罚权的部门全程参与", "并", "提供相关资料", .must⟩
theorem rule_57c46b0142f8_43 (e : Evidence) :
    review check_57c46b0142f8_43 e = .met ↔ complete check_57c46b0142f8_43 e :=
  met_iff check_57c46b0142f8_43 e
example : tests check_57c46b0142f8_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十四条（节选）　在工业遗产保护范围内从事生产经营活动，或者实施建设工程的，应当遵守工业遗产保护规定，不得危害工业遗产安全、破坏历史风貌和环境风貌。
同案履行及禁止核对
-/
def check_217b2e9e0490_24 : Rule :=
  ⟨"在工业遗产保护范围内从事生产经营活动，或者实施建设工程的，应当", "遵守工业遗产保护规定", "不得", "危害工业遗产安全、破坏历史风貌和环境风貌", .mustNot⟩
theorem rule_217b2e9e0490_24 (e : Evidence) :
    review check_217b2e9e0490_24 e = .met ↔ complete check_217b2e9e0490_24 e :=
  met_iff check_217b2e9e0490_24 e
example : tests check_217b2e9e0490_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十四条（节选）　志愿服务组织根据自身条件和实际需要，或者与志愿服务对象协商，在其组织的大型活动、抢险救灾、境外志愿服务及具有高风险志愿服务活动中，应当为志愿者办理相应的保险，并鼓励引导志愿者为自身购买保险。
同案两步履行核对
-/
def check_984b0df7da74_24 : Rule :=
  ⟨"志愿服务组织根据自身条件和实际需要，或者与志愿服务对象协商，在其组织的大型活动、抢险救灾、境外志愿服务及具有高风险志愿服务活动中，应当", "为志愿者办理相应的保险", "并", "鼓励引导志愿者为自身购买保险", .must⟩
theorem rule_984b0df7da74_24 (e : Evidence) :
    review check_984b0df7da74_24 e = .met ↔ complete check_984b0df7da74_24 e :=
  met_iff check_984b0df7da74_24 e
example : tests check_984b0df7da74_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_d40a66d9fc36_19 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_d40a66d9fc36_19 (e : Evidence) :
    review check_d40a66d9fc36_19 e = .met ↔ complete check_d40a66d9fc36_19 e :=
  met_iff check_d40a66d9fc36_19 e
example : tests check_d40a66d9fc36_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十六条（节选）　首次业主大会会议应当表决通过业主大会议事规则、管理规约，并选举产生业主委员会。
同案两步履行核对
-/
def check_88c5a80c8c16_16 : Rule :=
  ⟨"首次业主大会会议应当", "表决通过业主大会议事规则、管理规约", "并", "选举产生业主委员会", .must⟩
theorem rule_88c5a80c8c16_16 (e : Evidence) :
    review check_88c5a80c8c16_16 e = .met ↔ complete check_88c5a80c8c16_16 e :=
  met_iff check_88c5a80c8c16_16 e
example : tests check_88c5a80c8c16_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十条（节选）　供水、用水单位应当建立健全供水、用水原始记录和统计台账，并按照规定将供水、用水、节水情况和实际用水量等有关数据报送水行政主管部门或者城市节约用水行政主管部门。
同案两步履行核对
-/
def check_28f13bc2917b_10 : Rule :=
  ⟨"供水、用水单位应当", "建立健全供水、用水原始记录和统计台账", "并", "按照规定将供水、用水、节水情况和实际用水量等有关数据报送水行政主管部门或者城市节约用水行政主管部门", .must⟩
theorem rule_28f13bc2917b_10 (e : Evidence) :
    review check_28f13bc2917b_10 e = .met ↔ complete check_28f13bc2917b_10 e :=
  met_iff check_28f13bc2917b_10 e
example : tests check_28f13bc2917b_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
