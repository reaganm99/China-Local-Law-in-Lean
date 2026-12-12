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

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第十五条（节选）　未经批准，任何单位和个人不得在遗址内进行调查、勘探和发掘。
批准或同意等前提
-/
def check_842378fc4b13_15 : Clause := .ban "未经批准" "任何单位和个人" "在遗址内进行调查、勘探和发掘"
theorem rule_842378fc4b13_15 (f : Key → Fact) :
    evaluate check_842378fc4b13_15 f = .opposed ↔ Opposed check_842378fc4b13_15 f :=
  opposed_iff _ _
example : probes check_842378fc4b13_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四十四条（节选）　在确定中医医疗服务价格项目和标准时，应当征求同级中医药主管部门和中医药专家的意见。
阶段义务
-/
def check_43a6e3d02a74_44 : Clause := .duty "在确定中医医疗服务价格项目和标准时" "" "征求同级中医药主管部门和中医药专家的意见"
theorem rule_43a6e3d02a74_44 (f : Key → Fact) :
    evaluate check_43a6e3d02a74_44 f = .opposed ↔ Opposed check_43a6e3d02a74_44 f :=
  opposed_iff _ _
example : probes check_43a6e3d02a74_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第九条（节选）　发展改革、自然资源和规划、城乡建设等部门在办理会展场馆建设项目的相关行政许可手续时，应当征求商务部门的意见。
阶段义务
-/
def check_a8758115b564_9 : Clause := .duty "发展改革、自然资源和规划、城乡建设等部门在办理会展场馆建设项目的相关行政许可手续时" "" "征求商务部门的意见"
theorem rule_a8758115b564_9 (f : Key → Fact) :
    evaluate check_a8758115b564_9 f = .opposed ↔ Opposed check_a8758115b564_9 f :=
  opposed_iff _ _
example : probes check_a8758115b564_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十一条（节选）　市自然资源和规划行政主管部门在编制国土空间规划时，应当规划公共停车场建设用地。
阶段义务
-/
def check_35b11c7e1a24_11 : Clause := .duty "市自然资源和规划行政主管部门在编制国土空间规划时" "" "规划公共停车场建设用地"
theorem rule_35b11c7e1a24_11 (f : Key → Fact) :
    evaluate check_35b11c7e1a24_11 f = .opposed ↔ Opposed check_35b11c7e1a24_11 f :=
  opposed_iff _ _
example : probes check_35b11c7e1a24_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十二条（节选）　对当事人罚款时，必须出具省财政部门统一制发的罚款收据。
阶段义务
-/
def check_c7120acc21f7_12 : Clause := .duty "对当事人罚款时" "" "出具省财政部门统一制发的罚款收据"
theorem rule_c7120acc21f7_12 (f : Key → Fact) :
    evaluate check_c7120acc21f7_12 f = .opposed ↔ Opposed check_c7120acc21f7_12 f :=
  opposed_iff _ _
example : probes check_c7120acc21f7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十二条（节选）　财会人员离任时，必须与接管人员办清交接手续。
阶段义务
-/
def check_ca8aee5d1914_12 : Clause := .duty "财会人员离任时" "" "与接管人员办清交接手续"
theorem rule_ca8aee5d1914_12 (f : Key → Fact) :
    evaluate check_ca8aee5d1914_12 f = .opposed ↔ Opposed check_ca8aee5d1914_12 f :=
  opposed_iff _ _
example : probes check_ca8aee5d1914_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第十一条（节选）　用人单位招收劳动者时，应当要求劳动者提供真实有效的身份证明。
阶段义务
-/
def check_2dff372d98cb_11 : Clause := .duty "用人单位招收劳动者时" "" "要求劳动者提供真实有效的身份证明"
theorem rule_2dff372d98cb_11 (f : Key → Fact) :
    evaluate check_2dff372d98cb_11 f = .opposed ↔ Opposed check_2dff372d98cb_11 f :=
  opposed_iff _ _
example : probes check_2dff372d98cb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二十一条（节选）　未经批准，任何单位和个人不得在遗址内从事调查、勘探、发掘和文物考古标本采集等活动。
批准或同意等前提
-/
def check_999762774db8_21 : Clause := .ban "未经批准" "任何单位和个人" "在遗址内从事调查、勘探、发掘和文物考古标本采集等活动"
theorem rule_999762774db8_21 (f : Key → Fact) :
    evaluate check_999762774db8_21 f = .opposed ↔ Opposed check_999762774db8_21 f :=
  opposed_iff _ _
example : probes check_999762774db8_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十九条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c00845561029_39 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c00845561029_39 (f : Key → Fact) :
    evaluate check_c00845561029_39 f = .opposed ↔ Opposed check_c00845561029_39 f :=
  opposed_iff _ _
example : probes check_c00845561029_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十一条（节选）　组织编制机关报送审批城市总体规划或者镇总体规划前，应当将本级人民代表大会常务委员会或者镇人民代表大会的审议意见和根据审议意见修改情况一并报送。
阶段义务
-/
def check_61601bbe5521_11 : Clause := .duty "组织编制机关报送审批城市总体规划或者镇总体规划前" "" "将本级人民代表大会常务委员会或者镇人民代表大会的审议意见和根据审议意见修改情况一并报送"
theorem rule_61601bbe5521_11 (f : Key → Fact) :
    evaluate check_61601bbe5521_11 f = .opposed ↔ Opposed check_61601bbe5521_11 f :=
  opposed_iff _ _
example : probes check_61601bbe5521_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第八条（节选）　自然资源和规划行政主管部门在编制或审批新区开发、住宅小区规划、易地扶贫搬迁和城市旧区、棚户区改造方案时，必须规划预留中小学校、幼儿园建设用地。
阶段义务
-/
def check_8967444abba4_8 : Clause := .duty "自然资源和规划行政主管部门在编制或审批新区开发、住宅小区规划、易地扶贫搬迁和城市旧区、棚户区改造方案时" "" "规划预留中小学校、幼儿园建设用地"
theorem rule_8967444abba4_8 (f : Key → Fact) :
    evaluate check_8967444abba4_8 f = .opposed ↔ Opposed check_8967444abba4_8 f :=
  opposed_iff _ _
example : probes check_8967444abba4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十二条（节选）　城市新区开发、旧城区成片改造或城市零星开发时，市、县（市）、区人民政府应当采取多种措施配套新建或改建、扩建中小学校。
阶段义务
-/
def check_8967444abba4_12 : Clause := .duty "城市新区开发、旧城区成片改造或城市零星开发时" "市、县（市）、区人民政府" "采取多种措施配套新建或改建、扩建中小学校"
theorem rule_8967444abba4_12 (f : Key → Fact) :
    evaluate check_8967444abba4_12 f = .opposed ↔ Opposed check_8967444abba4_12 f :=
  opposed_iff _ _
example : probes check_8967444abba4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十条（节选）　有关部门在组织编制控制性详细规划时，应当落实城市公共汽车客运专项规划确定的城市公共汽车客运停车场、首末站、换乘枢纽站等设施用地。
阶段义务
-/
def check_30f08d120002_10 : Clause := .duty "有关部门在组织编制控制性详细规划时" "" "落实城市公共汽车客运专项规划确定的城市公共汽车客运停车场、首末站、换乘枢纽站等设施用地"
theorem rule_30f08d120002_10 (f : Key → Fact) :
    evaluate check_30f08d120002_10 f = .opposed ↔ Opposed check_30f08d120002_10 f :=
  opposed_iff _ _
example : probes check_30f08d120002_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十四条（节选）　城市公共汽车客运经营者依照法定程序确定后，城市公共交通主管部门应当与其签订特许经营协议。
阶段义务
-/
def check_30f08d120002_24 : Clause := .duty "城市公共汽车客运经营者依照法定程序确定后" "城市公共交通主管部门" "与其签订特许经营协议"
theorem rule_30f08d120002_24 (f : Key → Fact) :
    evaluate check_30f08d120002_24 f = .opposed ↔ Opposed check_30f08d120002_24 f :=
  opposed_iff _ _
example : probes check_30f08d120002_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第六条（节选）　个人在养犬前，应当与居（村）民委员会、业主委员会签订养犬义务保证书。
阶段义务
-/
def check_09c82f26625d_6 : Clause := .duty "个人在养犬前" "" "与居（村）民委员会、业主委员会签订养犬义务保证书"
theorem rule_09c82f26625d_6 (f : Key → Fact) :
    evaluate check_09c82f26625d_6 f = .opposed ↔ Opposed check_09c82f26625d_6 f :=
  opposed_iff _ _
example : probes check_09c82f26625d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第二十三条（节选）　城市管理行政执法部门接到举报后，应当及时查处。
阶段义务
-/
def check_09c82f26625d_23 : Clause := .duty "城市管理行政执法部门接到举报后" "" "及时查处"
theorem rule_09c82f26625d_23 (f : Key → Fact) :
    evaluate check_09c82f26625d_23 f = .opposed ↔ Opposed check_09c82f26625d_23 f :=
  opposed_iff _ _
example : probes check_09c82f26625d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第九条（节选）　绿线确定后，不得擅自调整。
阶段禁止
-/
def check_69f5f8104f3f_9 : Clause := .ban "绿线确定后" "" "擅自调整"
theorem rule_69f5f8104f3f_9 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_9 f = .opposed ↔ Opposed check_69f5f8104f3f_9 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十九条（节选）　市、县（市）、上街区城乡规划行政主管部门在依法办理有关规划许可手续前，应当征求同级城市园林绿化行政主管部门的意见。
阶段义务
-/
def check_69f5f8104f3f_19 : Clause := .duty "市、县（市）、上街区城乡规划行政主管部门在依法办理有关规划许可手续前" "" "征求同级城市园林绿化行政主管部门的意见"
theorem rule_69f5f8104f3f_19 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_19 f = .opposed ↔ Opposed check_69f5f8104f3f_19 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十八条（节选）　未经批准，不得砍伐、移植树木。
批准或同意等前提
-/
def check_69f5f8104f3f_38 : Clause := .ban "未经批准" "" "砍伐、移植树木"
theorem rule_69f5f8104f3f_38 (f : Key → Fact) :
    evaluate check_69f5f8104f3f_38 f = .opposed ↔ Opposed check_69f5f8104f3f_38 f :=
  opposed_iff _ _
example : probes check_69f5f8104f3f_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十一条（节选）　房地产开发企业取得房地产开发项目后，政府有关部门应当依照法律、法规规定的条件、程序和时限为房地产开发企业办理相关手续。
阶段义务
-/
def check_5ff23682b654_31 : Clause := .duty "房地产开发企业取得房地产开发项目后" "政府有关部门" "依照法律、法规规定的条件、程序和时限为房地产开发企业办理相关手续"
theorem rule_5ff23682b654_31 (f : Key → Fact) :
    evaluate check_5ff23682b654_31 f = .opposed ↔ Opposed check_5ff23682b654_31 f :=
  opposed_iff _ _
example : probes check_5ff23682b654_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十二条（节选）　未经生态环境主管部门批准，不得擅自拆除或者闲置大气污染防治设施。
批准或同意等前提
-/
def check_9879d3c21ec6_22 : Clause := .ban "未经生态环境主管部门批准" "" "擅自拆除或者闲置大气污染防治设施"
theorem rule_9879d3c21ec6_22 (f : Key → Fact) :
    evaluate check_9879d3c21ec6_22 f = .opposed ↔ Opposed check_9879d3c21ec6_22 f :=
  opposed_iff _ _
example : probes check_9879d3c21ec6_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十二条（节选）　外商投资企业、中外合资经营企业、中外合作经营企业和私营企业研究决定有关职工奖惩、工资制度、生活福利、安全生产、劳动保护、劳动保险等事项时，应当事先听取工会的意见和建议。
阶段义务
-/
def check_f4fa7755f77a_32 : Clause := .duty "外商投资企业、中外合资经营企业、中外合作经营企业和私营企业研究决定有关职工奖惩、工资制度、生活福利、安全生产、劳动保护、劳动保险等事项时" "" "事先听取工会的意见和建议"
theorem rule_f4fa7755f77a_32 (f : Key → Fact) :
    evaluate check_f4fa7755f77a_32 f = .opposed ↔ Opposed check_f4fa7755f77a_32 f :=
  opposed_iff _ _
example : probes check_f4fa7755f77a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十一条（节选）　临时占用城市道路经批准后，应当按规定向市政工程管理机构缴纳道路占用费。
阶段义务
-/
def check_dacd27a390c5_11 : Clause := .duty "临时占用城市道路经批准后" "" "按规定向市政工程管理机构缴纳道路占用费"
theorem rule_dacd27a390c5_11 (f : Key → Fact) :
    evaluate check_dacd27a390c5_11 f = .opposed ↔ Opposed check_dacd27a390c5_11 f :=
  opposed_iff _ _
example : probes check_dacd27a390c5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十四条（节选）　城市排水设施发生故障或者遇到险情需要断水抢修时，市市政工程管理机构应当通知用户。
阶段义务
-/
def check_dacd27a390c5_34 : Clause := .duty "城市排水设施发生故障或者遇到险情需要断水抢修时" "市市政工程管理机构" "通知用户"
theorem rule_dacd27a390c5_34 (f : Key → Fact) :
    evaluate check_dacd27a390c5_34 f = .opposed ↔ Opposed check_dacd27a390c5_34 f :=
  opposed_iff _ _
example : probes check_dacd27a390c5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十三条（节选）　建设工程完工后，建设单位应当按照有关规定组织竣工验收。
阶段义务
-/
def check_3cff60a6dfe5_23 : Clause := .duty "建设工程完工后" "建设单位" "按照有关规定组织竣工验收"
theorem rule_3cff60a6dfe5_23 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_23 f = .opposed ↔ Opposed check_3cff60a6dfe5_23 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十四条（节选）　建设工程竣工验收合格后，建设单位应当按照规定报城乡建设行政主管部门或者其他有关部门备案。
阶段义务
-/
def check_3cff60a6dfe5_24 : Clause := .duty "建设工程竣工验收合格后" "建设单位" "按照规定报城乡建设行政主管部门或者其他有关部门备案"
theorem rule_3cff60a6dfe5_24 (f : Key → Fact) :
    evaluate check_3cff60a6dfe5_24 f = .opposed ↔ Opposed check_3cff60a6dfe5_24 f :=
  opposed_iff _ _
example : probes check_3cff60a6dfe5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十七条（节选）　未经行政许可，任何单位和个人不得擅自设置户外广告。
批准或同意等前提
-/
def check_f317c6cba3f7_17 : Clause := .ban "未经行政许可" "任何单位和个人" "擅自设置户外广告"
theorem rule_f317c6cba3f7_17 (f : Key → Fact) :
    evaluate check_f317c6cba3f7_17 f = .opposed ↔ Opposed check_f317c6cba3f7_17 f :=
  opposed_iff _ _
example : probes check_f317c6cba3f7_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十三条（节选）　新建房屋交付使用时，建设单位应当按照规定向房屋受让人交付房屋质量保证书、房屋使用说明书以及房屋竣工的其他有关资料。
阶段义务
-/
def check_46296775661d_13 : Clause := .duty "新建房屋交付使用时" "建设单位" "按照规定向房屋受让人交付房屋质量保证书、房屋使用说明书以及房屋竣工的其他有关资料"
theorem rule_46296775661d_13 (f : Key → Fact) :
    evaluate check_46296775661d_13 f = .opposed ↔ Opposed check_46296775661d_13 f :=
  opposed_iff _ _
example : probes check_46296775661d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第八条（节选）　可行性研究报告批准后，建设单位应当委托具有相应资质的设计单位依照经批准的可行性研究报告编制初步设计。
阶段义务
-/
def check_e6eb2030c465_8 : Clause := .duty "可行性研究报告批准后" "建设单位" "委托具有相应资质的设计单位依照经批准的可行性研究报告编制初步设计"
theorem rule_e6eb2030c465_8 (f : Key → Fact) :
    evaluate check_e6eb2030c465_8 f = .opposed ↔ Opposed check_e6eb2030c465_8 f :=
  opposed_iff _ _
example : probes check_e6eb2030c465_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十条（节选）　稽察特派员每次对政府投资项目进行的稽察工作结束后，应当结合稽察内容及时向其主管部门提交稽察报告。
阶段义务
-/
def check_e6eb2030c465_30 : Clause := .duty "稽察特派员每次对政府投资项目进行的稽察工作结束后" "" "结合稽察内容及时向其主管部门提交稽察报告"
theorem rule_e6eb2030c465_30 (f : Key → Fact) :
    evaluate check_e6eb2030c465_30 f = .opposed ↔ Opposed check_e6eb2030c465_30 f :=
  opposed_iff _ _
example : probes check_e6eb2030c465_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第二十七条（节选）　机动车辆大修、总成修理和二级维护竣工后，必须进行出厂技术检测或者委托具有相应资质等级的机动车辆综合性能检测机构检测。
阶段义务
-/
def check_cb80a7714523_27 : Clause := .duty "机动车辆大修、总成修理和二级维护竣工后" "" "进行出厂技术检测或者委托具有相应资质等级的机动车辆综合性能检测机构检测"
theorem rule_cb80a7714523_27 (f : Key → Fact) :
    evaluate check_cb80a7714523_27 f = .opposed ↔ Opposed check_cb80a7714523_27 f :=
  opposed_iff _ _
example : probes check_cb80a7714523_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十一条（节选）　市、县（市）、区人民政府有关部门在编制部门应急预案时，应当包含涉及本行业、本领域极端天气防范应对内容。
阶段义务
-/
def check_9eb365395497_11 : Clause := .duty "市、县（市）、区人民政府有关部门在编制部门应急预案时" "" "包含涉及本行业、本领域极端天气防范应对内容"
theorem rule_9eb365395497_11 (f : Key → Fact) :
    evaluate check_9eb365395497_11 f = .opposed ↔ Opposed check_9eb365395497_11 f :=
  opposed_iff _ _
example : probes check_9eb365395497_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十六条（节选）　生态环境主管部门在依法审批生态环境影响报告书、生态环境影响报告表前，应当征求湿地保护管理部门的意见。
阶段义务
-/
def check_2f7b9219ebfa_36 : Clause := .duty "生态环境主管部门在依法审批生态环境影响报告书、生态环境影响报告表前" "" "征求湿地保护管理部门的意见"
theorem rule_2f7b9219ebfa_36 (f : Key → Fact) :
    evaluate check_2f7b9219ebfa_36 f = .opposed ↔ Opposed check_2f7b9219ebfa_36 f :=
  opposed_iff _ _
example : probes check_2f7b9219ebfa_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十九条（节选）　业主委员会成立后，物业服务人应当将经审计的公共收益会计资料及款项移交业主委员会。
阶段义务
-/
def check_b41c2e8766ba_49 : Clause := .duty "业主委员会成立后" "物业服务人" "将经审计的公共收益会计资料及款项移交业主委员会"
theorem rule_b41c2e8766ba_49 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_49 f = .opposed ↔ Opposed check_b41c2e8766ba_49 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十七条（节选）　专项维修资金管理机构接到申请后，应当即时核准并予以拨付。
阶段义务
-/
def check_b41c2e8766ba_57 : Clause := .duty "专项维修资金管理机构接到申请后" "" "即时核准并予以拨付"
theorem rule_b41c2e8766ba_57 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_57 f = .opposed ↔ Opposed check_b41c2e8766ba_57 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六十四条（节选）　县级以上人民政府在抢险救灾、疫情防控等公共突发事件应对期间，应当按照应急措施妥善安排业主、物业使用人的生产生活。
阶段义务
-/
def check_b41c2e8766ba_64 : Clause := .duty "县级以上人民政府在抢险救灾、疫情防控等公共突发事件应对期间" "" "按照应急措施妥善安排业主、物业使用人的生产生活"
theorem rule_b41c2e8766ba_64 (f : Key → Fact) :
    evaluate check_b41c2e8766ba_64 f = .opposed ↔ Opposed check_b41c2e8766ba_64 f :=
  opposed_iff _ _
example : probes check_b41c2e8766ba_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第六条（节选）　因国家建设和城市、村镇规划建设需要调整土地权属时，任何单位和个人必须服从市、县（市）、区人民政府根据城市规划和村镇规划作出的调整用地决定。
阶段义务
-/
def check_3a24525bf72e_6 : Clause := .duty "因国家建设和城市、村镇规划建设需要调整土地权属时" "任何单位和个人" "服从市、县（市）、区人民政府根据城市规划和村镇规划作出的调整用地决定"
theorem rule_3a24525bf72e_6 (f : Key → Fact) :
    evaluate check_3a24525bf72e_6 f = .opposed ↔ Opposed check_3a24525bf72e_6 f :=
  opposed_iff _ _
example : probes check_3a24525bf72e_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十七条（节选）　当其生产的产品结构和工艺发生变化时，应当在半年内及时复测。
阶段义务
-/
def check_93431f97273a_27 : Clause := .duty "当其生产的产品结构和工艺发生变化时" "" "在半年内及时复测"
theorem rule_93431f97273a_27 (f : Key → Fact) :
    evaluate check_93431f97273a_27 f = .opposed ↔ Opposed check_93431f97273a_27 f :=
  opposed_iff _ _
example : probes check_93431f97273a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第十六条（节选）　市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时，应当加强与开封市、许昌市、周口市在立项、起草等环节的沟通协调。
阶段义务
-/
def check_630ed554cab9_16 : Clause := .duty "市人民代表大会及其常务委员会制定涉及贾鲁河保护的地方性法规时" "" "加强与开封市、许昌市、周口市在立项、起草等环节的沟通协调"
theorem rule_630ed554cab9_16 (f : Key → Fact) :
    evaluate check_630ed554cab9_16 f = .opposed ↔ Opposed check_630ed554cab9_16 f :=
  opposed_iff _ _
example : probes check_630ed554cab9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第十六条（节选）　在制定涉及郑韩故城遗址保护的建设规划、工程审批及决定与遗址保护有关的其他重大事项时，应当组织有关专家进行论证。
阶段义务
-/
def check_bfe2488d6c84_16 : Clause := .duty "在制定涉及郑韩故城遗址保护的建设规划、工程审批及决定与遗址保护有关的其他重大事项时" "" "组织有关专家进行论证"
theorem rule_bfe2488d6c84_16 (f : Key → Fact) :
    evaluate check_bfe2488d6c84_16 f = .opposed ↔ Opposed check_bfe2488d6c84_16 f :=
  opposed_iff _ _
example : probes check_bfe2488d6c84_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十五条（节选）　居民委员会、村民委员会在协助人民政府从事有关公务活动时，应当接受检查、监督。
阶段义务
-/
def check_16219c7d61df_15 : Clause := .duty "居民委员会、村民委员会在协助人民政府从事有关公务活动时" "" "接受检查、监督"
theorem rule_16219c7d61df_15 (f : Key → Fact) :
    evaluate check_16219c7d61df_15 f = .opposed ↔ Opposed check_16219c7d61df_15 f :=
  opposed_iff _ _
example : probes check_16219c7d61df_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第二十九条（节选）　市、县（市）、区人民政府及其相关部门在制定社会治理领域的规范性文件时，应当将网格化服务管理要求纳入统筹考量。
阶段义务
-/
def check_a143e5bd4fff_29 : Clause := .duty "市、县（市）、区人民政府及其相关部门在制定社会治理领域的规范性文件时" "" "将网格化服务管理要求纳入统筹考量"
theorem rule_a143e5bd4fff_29 (f : Key → Fact) :
    evaluate check_a143e5bd4fff_29 f = .opposed ↔ Opposed check_a143e5bd4fff_29 f :=
  opposed_iff _ _
example : probes check_a143e5bd4fff_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
