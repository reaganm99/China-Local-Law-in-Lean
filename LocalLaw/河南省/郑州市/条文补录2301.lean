import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第八条（节选）　市文物行政部门应当建立投诉举报处理制度，对破坏遗址等行为及时调查处理并反馈处理结果。
并列行为核对
-/
def check_842378fc4b13_8 : Rule := ⟨"市文物行政部门", "建立投诉举报处理制度，对破坏遗址等行为及时调查处理", .none, "反馈处理结果"⟩
theorem rule_842378fc4b13_8 (e : Evidence) :
    review check_842378fc4b13_8 e = .met ↔ fulfilled check_842378fc4b13_8 e :=
  met_iff check_842378fc4b13_8 e
example : tests check_842378fc4b13_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十一条（节选）　不动产登记服务场所应当配建无障碍设施，并保持完好状态。
并列行为核对
-/
def check_6aed884532a2_21 : Rule := ⟨"不动产登记服务场所", "配建无障碍设施", .none, "保持完好状态"⟩
theorem rule_6aed884532a2_21 (e : Evidence) :
    review check_6aed884532a2_21 e = .met ↔ fulfilled check_6aed884532a2_21 e :=
  met_iff check_6aed884532a2_21 e
example : tests check_6aed884532a2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十八条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供相关的论证、听证、评估报告、条文依据等参阅资料。
并列行为核对
-/
def check_c00845561029_18 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供相关的论证、听证、评估报告、条文依据等参阅资料"⟩
theorem rule_c00845561029_18 (e : Evidence) :
    review check_c00845561029_18 e = .met ↔ fulfilled check_c00845561029_18 e :=
  met_iff check_c00845561029_18 e
example : tests check_c00845561029_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第五条（节选）　编制城乡规划，应当依据国民经济和社会发展规划，与土地利用总体规划相衔接，并符合相关法律、法规规定。
并列行为核对
-/
def check_61601bbe5521_5 : Rule := ⟨"编制城乡规划，", "依据国民经济和社会发展规划，与土地利用总体规划相衔接", .none, "符合相关法律、法规规定"⟩
theorem rule_61601bbe5521_5 (e : Evidence) :
    review check_61601bbe5521_5 e = .met ↔ fulfilled check_61601bbe5521_5 e :=
  met_iff check_61601bbe5521_5 e
example : tests check_61601bbe5521_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十四条（节选）　市、县（市）、区人民政府应当采取措施，鼓励境内外的组织和个人捐资建设中小学校、幼儿园，并按照国家有关规定给予优惠政策。
并列行为核对
-/
def check_8967444abba4_14 : Rule := ⟨"市、县（市）、区人民政府", "采取措施，鼓励境内外的组织和个人捐资建设中小学校、幼儿园", .none, "按照国家有关规定给予优惠政策"⟩
theorem rule_8967444abba4_14 (e : Evidence) :
    review check_8967444abba4_14 e = .met ↔ fulfilled check_8967444abba4_14 e :=
  met_iff check_8967444abba4_14 e
example : tests check_8967444abba4_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十六条（节选）　从事城市供水工程设计、施工、监理的单位，应当具有相应资质证书，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_9ce0e58db64b_16 : Rule := ⟨"从事城市供水工程设计、施工、监理的单位，", "具有相应资质证书", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_9ce0e58db64b_16 (e : Evidence) :
    review check_9ce0e58db64b_16 e = .met ↔ fulfilled check_9ce0e58db64b_16 e :=
  met_iff check_9ce0e58db64b_16 e
example : tests check_9ce0e58db64b_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十七条（节选）　使用城市公共供水的已建成二次供水设施，城市公共供水企业未参加竣工验收的，应当向城市公共供水企业提供技术资料，并按照要求采取安全保护措施。
并列行为核对
-/
def check_9ce0e58db64b_47 : Rule := ⟨"使用城市公共供水的已建成二次供水设施，城市公共供水企业未参加竣工验收的，", "向城市公共供水企业提供技术资料", .none, "按照要求采取安全保护措施"⟩
theorem rule_9ce0e58db64b_47 (e : Evidence) :
    review check_9ce0e58db64b_47 e = .met ↔ fulfilled check_9ce0e58db64b_47 e :=
  met_iff check_9ce0e58db64b_47 e
example : tests check_9ce0e58db64b_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十条（节选）　清扫作业应当避开上下班人流高峰时段，并采取措施，
并列行为核对
-/
def check_6c397e3ba8c3_30 : Rule := ⟨"清扫作业", "避开上下班人流高峰时段", .none, "采取措施"⟩
theorem rule_6c397e3ba8c3_30 (e : Evidence) :
    review check_6c397e3ba8c3_30 e = .met ↔ fulfilled check_6c397e3ba8c3_30 e :=
  met_iff check_6c397e3ba8c3_30 e
example : tests check_6c397e3ba8c3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十二条（节选）　商品房预售单位刊发预售广告，应当向广告经营单位交验商品房预售许可证，并在广告内容中载明商品房预售许可证编号。
并列行为核对
-/
def check_1f60d6f30c91_12 : Rule := ⟨"商品房预售单位刊发预售广告，", "向广告经营单位交验商品房预售许可证", .none, "在广告内容中载明商品房预售许可证编号"⟩
theorem rule_1f60d6f30c91_12 (e : Evidence) :
    review check_1f60d6f30c91_12 e = .met ↔ fulfilled check_1f60d6f30c91_12 e :=
  met_iff check_1f60d6f30c91_12 e
example : tests check_1f60d6f30c91_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十七条（节选）　市、县（市）、上街区人民政府应当根据上一级人民政府下达的重点大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少重点大气污染物排放的年度计划和控制措施，并将重点大气污染物排放总量控制指标和削减指标公开分解落实到排污单位。
并列行为核对
-/
def check_9879d3c21ec6_17 : Rule := ⟨"市、县（市）、上街区人民政府", "根据上一级人民政府下达的重点大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少重点大气污染物排放的年度计划和控制措施", .none, "将重点大气污染物排放总量控制指标和削减指标公开分解落实到排污单位"⟩
theorem rule_9879d3c21ec6_17 (e : Evidence) :
    review check_9879d3c21ec6_17 e = .met ↔ fulfilled check_9879d3c21ec6_17 e :=
  met_iff check_9879d3c21ec6_17 e
example : tests check_9879d3c21ec6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十条（节选）　从事以上运输作业的车辆应当符合规定的条件，并按照规定安装卫星定位系统，
并列行为核对
-/
def check_9879d3c21ec6_40 : Rule := ⟨"从事以上运输作业的车辆", "符合规定的条件", .none, "按照规定安装卫星定位系统"⟩
theorem rule_9879d3c21ec6_40 (e : Evidence) :
    review check_9879d3c21ec6_40 e = .met ↔ fulfilled check_9879d3c21ec6_40 e :=
  met_iff check_9879d3c21ec6_40 e
example : tests check_9879d3c21ec6_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第六条（节选）　新开办的企业、事业单位应当依法在开业一年内建立工会并开展活动。
并列行为核对
-/
def check_f4fa7755f77a_6 : Rule := ⟨"新开办的企业、事业单位", "依法在开业一年内建立工会", .none, "开展活动"⟩
theorem rule_f4fa7755f77a_6 (e : Evidence) :
    review check_f4fa7755f77a_6 e = .met ↔ fulfilled check_f4fa7755f77a_6 e :=
  met_iff check_f4fa7755f77a_6 e
example : tests check_f4fa7755f77a_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十七条（节选）　举办方应当按照批准的时间、地点、范围举办活动，并采取文物保护措施，
并列行为核对
-/
def check_77057484193a_17 : Rule := ⟨"举办方", "按照批准的时间、地点、范围举办活动", .none, "采取文物保护措施"⟩
theorem rule_77057484193a_17 (e : Evidence) :
    review check_77057484193a_17 e = .met ↔ fulfilled check_77057484193a_17 e :=
  met_iff check_77057484193a_17 e
example : tests check_77057484193a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第二十三条（节选）　修缮、保养经费应当专款专用，并接受财政、审计部门依法监督。
并列行为核对
-/
def check_77057484193a_23 : Rule := ⟨"修缮、保养经费", "专款专用", .none, "接受财政、审计部门依法监督"⟩
theorem rule_77057484193a_23 (e : Evidence) :
    review check_77057484193a_23 e = .met ↔ fulfilled check_77057484193a_23 e :=
  met_iff check_77057484193a_23 e
example : tests check_77057484193a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第二十四条（节选）　从事建设工程施工安全评价、检测、监测、审计等业务的单位，应当具备相应资质，并对所出具报告的真实性、准确性负责。
并列行为核对
-/
def check_679eae8673c3_24 : Rule := ⟨"从事建设工程施工安全评价、检测、监测、审计等业务的单位，", "具备相应资质", .none, "对所出具报告的真实性、准确性负责"⟩
theorem rule_679eae8673c3_24 (e : Evidence) :
    review check_679eae8673c3_24 e = .met ↔ fulfilled check_679eae8673c3_24 e :=
  met_iff check_679eae8673c3_24 e
example : tests check_679eae8673c3_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二十一条（节选）　湿地名录应当明确湿地的名称、类型、保护级别和保护管理部门等事项，并向社会公布。
并列公开核对
-/
def check_2f7b9219ebfa_21 : Rule := ⟨"湿地名录", "明确湿地的名称、类型、保护级别和保护管理部门等事项", .audience "向社会", "公布"⟩
theorem rule_2f7b9219ebfa_21 (e : Evidence) :
    review check_2f7b9219ebfa_21 e = .met ↔ fulfilled check_2f7b9219ebfa_21 e :=
  met_iff check_2f7b9219ebfa_21 e
example : tests check_2f7b9219ebfa_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十五条（节选）　管道燃气用户需要变更用户名称、扩大用气范围、改变燃气用途和安装、改装、拆迁固定的燃气设施，应当向管道燃气企业申请办理有关手续，并承担所需费用。
并列行为核对
-/
def check_c436ee3d9097_25 : Rule := ⟨"管道燃气用户需要变更用户名称、扩大用气范围、改变燃气用途和安装、改装、拆迁固定的燃气设施，", "向管道燃气企业申请办理有关手续", .none, "承担所需费用"⟩
theorem rule_c436ee3d9097_25 (e : Evidence) :
    review check_c436ee3d9097_25 e = .met ↔ fulfilled check_c436ee3d9097_25 e :=
  met_iff check_c436ee3d9097_25 e
example : tests check_c436ee3d9097_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十九条（节选）　市住房保障和房地产管理部门、区县（市）物业管理主管部门应当在物业管理信息平台中设定业主议事功能，供业主、业主大会、业主委员会、物业服务人免费使用，并提供指导。
并列行为核对
-/
def check_b41c2e8766ba_59 : Rule := ⟨"市住房保障和房地产管理部门、区县（市）物业管理主管部门", "在物业管理信息平台中设定业主议事功能，供业主、业主大会、业主委员会、物业服务人免费使用", .none, "提供指导"⟩
theorem rule_b41c2e8766ba_59 (e : Evidence) :
    review check_b41c2e8766ba_59 e = .met ↔ fulfilled check_b41c2e8766ba_59 e :=
  met_iff check_b41c2e8766ba_59 e
example : tests check_b41c2e8766ba_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
