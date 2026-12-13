import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十一条（节选）　公共数据主管部门、公共管理和服务机构应当结合公共数据具体应用场景，按照分类分级保护要求，建立健全公共数据安全防护技术标准和规范，采取身份认证、访问控制、数据加密、数据脱敏、数据溯源、数据备份、隐私计算等技术措施，提高数据安全保障能力。
同一主体整组行为的履行义务
-/
def check_45e0a4ea979f_41 : Rule :=
  ⟨"本条适用范围与共同条件", "公共数据主管部门、公共管理和服务机构", "", "结合公共数据具体应用场景，按照分类分级保护要求，建立健全公共数据安全防护技术标准和规范，采取身份认证、访问控制、数据加密、数据脱敏、数据溯源、数据备份、隐私计算等技术措施，提高数据安全保障能力", .duty⟩
theorem rule_45e0a4ea979f_41 (e : Evidence) :
    review check_45e0a4ea979f_41 e = outcome check_45e0a4ea979f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_45e0a4ea979f_41.context = .yes ∧ e.party check_45e0a4ea979f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45e0a4ea979f_41.action = .yes ∧ qualification check_45e0a4ea979f_41 e = .yes :=
  review_iff check_45e0a4ea979f_41 e
example : tests check_45e0a4ea979f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十条（节选）　设区的市、县（市、区）人民政府有关部门以及乡镇人民政府、街道办事处，应当按照规定职责做好流浪犬、猫的控制、收容以及狂犬病免疫接种等工作。
同一主体整组行为的履行义务
-/
def check_9948e00ffb02_10 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府有关部门以及乡镇人民政府、街道办事处", "", "按照规定职责做好流浪犬、猫的控制、收容以及狂犬病免疫接种等工作", .duty⟩
theorem rule_9948e00ffb02_10 (e : Evidence) :
    review check_9948e00ffb02_10 e = outcome check_9948e00ffb02_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9948e00ffb02_10.context = .yes ∧ e.party check_9948e00ffb02_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9948e00ffb02_10.action = .yes ∧ qualification check_9948e00ffb02_10 e = .yes :=
  review_iff check_9948e00ffb02_10 e
example : tests check_9948e00ffb02_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当按照随机抽查与重点检查相结合的方式，对排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者开展监督检查，主要检查偷排漏排、大气污染防治设施和监测设备运行等情况。
同一主体整组行为的履行义务
-/
def check_54f0da2e9810_20 : Rule :=
  ⟨"本条适用范围与共同条件", "生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "", "按照随机抽查与重点检查相结合的方式，对排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者开展监督检查，主要检查偷排漏排、大气污染防治设施和监测设备运行等情况", .duty⟩
theorem rule_54f0da2e9810_20 (e : Evidence) :
    review check_54f0da2e9810_20 e = outcome check_54f0da2e9810_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_20.context = .yes ∧ e.party check_54f0da2e9810_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_20.action = .yes ∧ qualification check_54f0da2e9810_20 e = .yes :=
  review_iff check_54f0da2e9810_20 e
example : tests check_54f0da2e9810_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十四条（节选）　公安、司法行政、教育、网信等部门和妇女联合会应当将妇女安全防范教育纳入普法宣传和公共安全教育体系，重点围绕人身安全保护、防范性侵害、防范电信网络诈骗等开展常态化宣传教育。
同一主体整组行为的履行义务
-/
def check_a5c2b52a8d2a_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、司法行政、教育、网信等部门和妇女联合会", "", "将妇女安全防范教育纳入普法宣传和公共安全教育体系，重点围绕人身安全保护、防范性侵害、防范电信网络诈骗等开展常态化宣传教育", .duty⟩
theorem rule_a5c2b52a8d2a_14 (e : Evidence) :
    review check_a5c2b52a8d2a_14 e = outcome check_a5c2b52a8d2a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5c2b52a8d2a_14.context = .yes ∧ e.party check_a5c2b52a8d2a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5c2b52a8d2a_14.action = .yes ∧ qualification check_a5c2b52a8d2a_14 e = .yes :=
  review_iff check_a5c2b52a8d2a_14 e
example : tests check_a5c2b52a8d2a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十三条（节选）　使用机械冲压设备的生产经营单位应当按照国家和省有关规定以及相关标准要求，安装和使用安全防护装置，并定期维护保养。
同一主体整组行为的履行义务
-/
def check_b5167ffa0dff_23 : Rule :=
  ⟨"本条适用范围与共同条件", "使用机械冲压设备的生产经营单位", "", "按照国家和省有关规定以及相关标准要求，安装和使用安全防护装置，并定期维护保养", .duty⟩
theorem rule_b5167ffa0dff_23 (e : Evidence) :
    review check_b5167ffa0dff_23 e = outcome check_b5167ffa0dff_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5167ffa0dff_23.context = .yes ∧ e.party check_b5167ffa0dff_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5167ffa0dff_23.action = .yes ∧ qualification check_b5167ffa0dff_23 e = .yes :=
  review_iff check_b5167ffa0dff_23 e
example : tests check_b5167ffa0dff_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六条（节选）　因拖移至机动车安全技术检验机构所发生的费用，公安机关交通管理部门不得向当事人收取。
同一主体整组行为的禁止行为
-/
def check_8466f6c8c5a3_6 : Rule :=
  ⟨"因拖移至机动车安全技术检验机构所发生的费用", "公安机关交通管理部门", "", "向当事人收取", .ban⟩
theorem rule_8466f6c8c5a3_6 (e : Evidence) :
    review check_8466f6c8c5a3_6 e = outcome check_8466f6c8c5a3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_6.context = .yes ∧ e.party check_8466f6c8c5a3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_6.action = .yes ∧ qualification check_8466f6c8c5a3_6 e = .yes :=
  review_iff check_8466f6c8c5a3_6 e
example : tests check_8466f6c8c5a3_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十二条（节选）　新建、改建、扩建的管道受地理条件限制，不能避开地震活动断层和容易发生洪灾、地质灾害的区域的，管道企业应当提出防护方案。
同一主体整组行为的履行义务
-/
def check_2076f8be197a_12 : Rule :=
  ⟨"新建、改建、扩建的管道受地理条件限制，不能避开地震活动断层和容易发生洪灾、地质灾害的区域的", "管道企业", "", "提出防护方案", .duty⟩
theorem rule_2076f8be197a_12 (e : Evidence) :
    review check_2076f8be197a_12 e = outcome check_2076f8be197a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2076f8be197a_12.context = .yes ∧ e.party check_2076f8be197a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2076f8be197a_12.action = .yes ∧ qualification check_2076f8be197a_12 e = .yes :=
  review_iff check_2076f8be197a_12 e
example : tests check_2076f8be197a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十条（节选）　施工结束后，管道企业应当参与有关管道安全防护方面的竣工验收。
同一主体整组行为的履行义务
-/
def check_2076f8be197a_30 : Rule :=
  ⟨"施工结束后", "管道企业", "", "参与有关管道安全防护方面的竣工验收", .duty⟩
theorem rule_2076f8be197a_30 (e : Evidence) :
    review check_2076f8be197a_30 e = outcome check_2076f8be197a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2076f8be197a_30.context = .yes ∧ e.party check_2076f8be197a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2076f8be197a_30.action = .yes ∧ qualification check_2076f8be197a_30 e = .yes :=
  review_iff check_2076f8be197a_30 e
example : tests check_2076f8be197a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第四条（节选）　应急管理、交通运输、市场监督管理、教育、广播电视、网信、邮政管理、民航安全监督管理等其他禁毒委员会成员单位，应当按照各自职责开展禁毒相关工作。
同一主体整组行为的履行义务
-/
def check_45cded9256a2_4 : Rule :=
  ⟨"本条适用范围与共同条件", "应急管理、交通运输、市场监督管理、教育、广播电视、网信、邮政管理、民航安全监督管理等其他禁毒委员会成员单位", "", "按照各自职责开展禁毒相关工作", .duty⟩
theorem rule_45cded9256a2_4 (e : Evidence) :
    review check_45cded9256a2_4 e = outcome check_45cded9256a2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_4.context = .yes ∧ e.party check_45cded9256a2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_4.action = .yes ∧ qualification check_45cded9256a2_4 e = .yes :=
  review_iff check_45cded9256a2_4 e
example : tests check_45cded9256a2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第十四条（节选）　报社、广播电台、电视台、电影院以及从事互联网、有线电视、移动通信等服务的运营单位，应当根据禁毒工作需要，刊登、播放禁毒公益广告，开展公益性禁毒宣传。
同一主体整组行为的履行义务
-/
def check_45cded9256a2_14 : Rule :=
  ⟨"本条适用范围与共同条件", "报社、广播电台、电视台、电影院以及从事互联网、有线电视、移动通信等服务的运营单位", "", "根据禁毒工作需要，刊登、播放禁毒公益广告，开展公益性禁毒宣传", .duty⟩
theorem rule_45cded9256a2_14 (e : Evidence) :
    review check_45cded9256a2_14 e = outcome check_45cded9256a2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_14.context = .yes ∧ e.party check_45cded9256a2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_14.action = .yes ∧ qualification check_45cded9256a2_14 e = .yes :=
  review_iff check_45cded9256a2_14 e
example : tests check_45cded9256a2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第十五条（节选）　各级人民政府以及公安、农业农村、林业等部门应当通过日常巡查等方式，做好禁种铲毒工作；
同一主体整组行为的履行义务
-/
def check_45cded9256a2_15 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府以及公安、农业农村、林业等部门", "", "通过日常巡查等方式，做好禁种铲毒工作", .duty⟩
theorem rule_45cded9256a2_15 (e : Evidence) :
    review check_45cded9256a2_15 e = outcome check_45cded9256a2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_15.context = .yes ∧ e.party check_45cded9256a2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_15.action = .yes ∧ qualification check_45cded9256a2_15 e = .yes :=
  review_iff check_45cded9256a2_15 e
example : tests check_45cded9256a2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第二十一条（节选）　省公安机关和省交通运输、市场监督管理、邮政管理等部门应当根据禁毒工作需要，建立健全邮政、快递、即时配送、物流、仓储等方面信息共享互通工作机制。
同一主体整组行为的履行义务
-/
def check_45cded9256a2_21 : Rule :=
  ⟨"本条适用范围与共同条件", "省公安机关和省交通运输、市场监督管理、邮政管理等部门", "", "根据禁毒工作需要，建立健全邮政、快递、即时配送、物流、仓储等方面信息共享互通工作机制", .duty⟩
theorem rule_45cded9256a2_21 (e : Evidence) :
    review check_45cded9256a2_21 e = outcome check_45cded9256a2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_21.context = .yes ∧ e.party check_45cded9256a2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_21.action = .yes ∧ qualification check_45cded9256a2_21 e = .yes :=
  review_iff check_45cded9256a2_21 e
example : tests check_45cded9256a2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
