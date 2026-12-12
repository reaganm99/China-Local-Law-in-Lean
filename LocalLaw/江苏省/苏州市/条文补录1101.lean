import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当组织电力、通信、广播电视等部门和管线运营单位，协调推进乡村管线整治工作。
并列两项任务
-/
def check_c2dd2bc45fb5_21 : Rule := ⟨"市、县级市（区）人民政府", "组织电力、通信、广播电视等部门和管线运营单位", "协调推进乡村管线整治工作", []⟩
theorem rule_c2dd2bc45fb5_21 (x : Record) :
    review check_c2dd2bc45fb5_21 x = .missing ↔ gap check_c2dd2bc45fb5_21 x :=
  missing_iff check_c2dd2bc45fb5_21 x
example : tests check_c2dd2bc45fb5_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第三十条（节选）　市、县级市（区）人民政府应当健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系，推进乡村的教育、医疗卫生、文化体育、养老托育、法律服务等公共服务设施建设。
并列两项任务
-/
def check_c2dd2bc45fb5_30 : Rule := ⟨"市、县级市（区）人民政府", "健全城乡一体、全民覆盖、均衡发展、普惠共享的基本公共服务体系", "推进乡村的教育、医疗卫生、文化体育、养老托育、法律服务等公共服务设施建设", []⟩
theorem rule_c2dd2bc45fb5_30 (x : Record) :
    review check_c2dd2bc45fb5_30 x = .missing ↔ gap check_c2dd2bc45fb5_30 x :=
  missing_iff check_c2dd2bc45fb5_30 x
example : tests check_c2dd2bc45fb5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第三十二条（节选）　本市各级人民政府应当加强农产品仓储保鲜冷链物流设施建设，提供农产品收购、仓储、销售便利；
并列两项任务
-/
def check_c2dd2bc45fb5_32 : Rule := ⟨"本市各级人民政府", "加强农产品仓储保鲜冷链物流设施建设", "提供农产品收购、仓储、销售便利", []⟩
theorem rule_c2dd2bc45fb5_32 (x : Record) :
    review check_c2dd2bc45fb5_32 x = .missing ↔ gap check_c2dd2bc45fb5_32 x :=
  missing_iff check_c2dd2bc45fb5_32 x
example : tests check_c2dd2bc45fb5_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第五十条（节选）　市、县级市（区）人民政府应当合理安排农村新增建设用地指标，规范开展城乡建设用地增减挂钩，保障乡村建设项目的合理用地需求。
并列三项任务
-/
def check_c2dd2bc45fb5_50 : Rule := ⟨"市、县级市（区）人民政府", "合理安排农村新增建设用地指标", "规范开展城乡建设用地增减挂钩", ["保障乡村建设项目的合理用地需求"]⟩
theorem rule_c2dd2bc45fb5_50 (x : Record) :
    review check_c2dd2bc45fb5_50 x = .missing ↔ gap check_c2dd2bc45fb5_50 x :=
  missing_iff check_c2dd2bc45fb5_50 x
example : tests check_c2dd2bc45fb5_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第七条（节选）　人工智能领域的行业协会、商会、学会等社会组织应当加强行业自律，引导和督促会员单位合法经营、良性竞争，并提供政策宣传、信息共享、技术交流、业务培训等服务，促进行业健康发展。
并列四项任务
-/
def check_0bcad175eeac_7 : Rule := ⟨"人工智能领域的行业协会、商会、学会等社会组织", "加强行业自律", "引导和督促会员单位合法经营、良性竞争", ["并提供政策宣传、信息共享、技术交流、业务培训等服务", "促进行业健康发展"]⟩
theorem rule_0bcad175eeac_7 (x : Record) :
    review check_0bcad175eeac_7 x = .missing ↔ gap check_0bcad175eeac_7 x :=
  missing_iff check_0bcad175eeac_7 x
example : tests check_0bcad175eeac_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第八条（节选）　市、县级市（区）人民政府及其有关部门应当加强对人工智能知识和技能的宣传、教育和培训，推动人工智能产品和服务的普及应用，强化人工智能伦理安全和社会价值观引导，提升全社会人工智能应用能力和风险防范意识。
并列四项任务
-/
def check_0bcad175eeac_8 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "加强对人工智能知识和技能的宣传、教育和培训", "推动人工智能产品和服务的普及应用", ["强化人工智能伦理安全和社会价值观引导", "提升全社会人工智能应用能力和风险防范意识"]⟩
theorem rule_0bcad175eeac_8 (x : Record) :
    review check_0bcad175eeac_8 x = .missing ↔ gap check_0bcad175eeac_8 x :=
  missing_iff check_0bcad175eeac_8 x
example : tests check_0bcad175eeac_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十条（节选）　市发展和改革、数据等部门应当推动人工智能公共服务平台建设，提供高质量数据集共享交换和流通交易、算法模型调用、算力统筹、场景应用供需对接等普惠性服务。
并列两项任务
-/
def check_0bcad175eeac_10 : Rule := ⟨"市发展和改革、数据等部门", "推动人工智能公共服务平台建设", "提供高质量数据集共享交换和流通交易、算法模型调用、算力统筹、场景应用供需对接等普惠性服务", []⟩
theorem rule_0bcad175eeac_10 (x : Record) :
    review check_0bcad175eeac_10 x = .missing ↔ gap check_0bcad175eeac_10 x :=
  missing_iff check_0bcad175eeac_10 x
example : tests check_0bcad175eeac_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十三条（节选）　数据、发展和改革、工业和信息化、科技等部门应当推进通用数据中心、超级计算中心、智能计算中心、量子计算中心等数据中心建设，构建多元算力供给体系。
并列两项任务
-/
def check_0bcad175eeac_13 : Rule := ⟨"数据、发展和改革、工业和信息化、科技等部门", "推进通用数据中心、超级计算中心、智能计算中心、量子计算中心等数据中心建设", "构建多元算力供给体系", []⟩
theorem rule_0bcad175eeac_13 (x : Record) :
    review check_0bcad175eeac_13 x = .missing ↔ gap check_0bcad175eeac_13 x :=
  missing_iff check_0bcad175eeac_13 x
example : tests check_0bcad175eeac_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十六条（节选）　工业和信息化、发展和改革、数据等部门应当推进人工智能开源生态建设，建立健全人工智能开源激励机制。
并列两项任务
-/
def check_0bcad175eeac_16 : Rule := ⟨"工业和信息化、发展和改革、数据等部门", "推进人工智能开源生态建设", "建立健全人工智能开源激励机制", []⟩
theorem rule_0bcad175eeac_16 (x : Record) :
    review check_0bcad175eeac_16 x = .missing ↔ gap check_0bcad175eeac_16 x :=
  missing_iff check_0bcad175eeac_16 x
example : tests check_0bcad175eeac_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十八条（节选）　发展和改革、科技、工业和信息化等部门应当推进人工智能企业梯度培育，支持独角兽企业、瞪羚企业、高新技术企业、科技型中小企业、专精特新企业等技术水平高、市场竞争力强、具有自主知识产权的企业发展。
并列两项任务
-/
def check_0bcad175eeac_18 : Rule := ⟨"发展和改革、科技、工业和信息化等部门", "推进人工智能企业梯度培育", "支持独角兽企业、瞪羚企业、高新技术企业、科技型中小企业、专精特新企业等技术水平高、市场竞争力强、具有自主知识产权的企业发展", []⟩
theorem rule_0bcad175eeac_18 (x : Record) :
    review check_0bcad175eeac_18 x = .missing ↔ gap check_0bcad175eeac_18 x :=
  missing_iff check_0bcad175eeac_18 x
example : tests check_0bcad175eeac_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十七条（节选）　工业和信息化、科技等部门应当推动具身智能技术研发与场景应用双向赋能、协同推进，加快具身智能机器人产业化发展。
并列两项任务
-/
def check_0bcad175eeac_27 : Rule := ⟨"工业和信息化、科技等部门", "推动具身智能技术研发与场景应用双向赋能、协同推进", "加快具身智能机器人产业化发展", []⟩
theorem rule_0bcad175eeac_27 (x : Record) :
    review check_0bcad175eeac_27 x = .missing ↔ gap check_0bcad175eeac_27 x :=
  missing_iff check_0bcad175eeac_27 x
example : tests check_0bcad175eeac_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十五条（节选）　数据等部门应当推动人工智能在公文处理、资料检索、数据分析等国家机关内部事务中的应用，提升行政效能。
并列两项任务
-/
def check_0bcad175eeac_45 : Rule := ⟨"数据等部门", "推动人工智能在公文处理、资料检索、数据分析等国家机关内部事务中的应用", "提升行政效能", []⟩
theorem rule_0bcad175eeac_45 (x : Record) :
    review check_0bcad175eeac_45 x = .missing ↔ gap check_0bcad175eeac_45 x :=
  missing_iff check_0bcad175eeac_45 x
example : tests check_0bcad175eeac_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十七条（节选）　市、县级市（区）人民政府及其财政部门应当加大财政支持力度，统筹各级各类资金支持人工智能发展。
并列两项任务
-/
def check_0bcad175eeac_47 : Rule := ⟨"市、县级市（区）人民政府及其财政部门", "加大财政支持力度", "统筹各级各类资金支持人工智能发展", []⟩
theorem rule_0bcad175eeac_47 (x : Record) :
    review check_0bcad175eeac_47 x = .missing ↔ gap check_0bcad175eeac_47 x :=
  missing_iff check_0bcad175eeac_47 x
example : tests check_0bcad175eeac_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四十九条（节选）　市、县级市（区）人民政府及其有关部门应当健全人工智能人才培养、引进、使用和激励机制，建立人工智能人才储备库，吸引国内外高端人才，加强人工智能领域关键核心技术人才培养。
并列四项任务
-/
def check_0bcad175eeac_49 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "健全人工智能人才培养、引进、使用和激励机制", "建立人工智能人才储备库", ["吸引国内外高端人才", "加强人工智能领域关键核心技术人才培养"]⟩
theorem rule_0bcad175eeac_49 (x : Record) :
    review check_0bcad175eeac_49 x = .missing ↔ gap check_0bcad175eeac_49 x :=
  missing_iff check_0bcad175eeac_49 x
example : tests check_0bcad175eeac_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当完善公共资源交易制度和价格形成机制，实行交易目录清单管理，健全出让、转让规则。
并列三项任务
-/
def check_2395f509a9ed_29 : Rule := ⟨"市、县级市（区）人民政府", "完善公共资源交易制度和价格形成机制", "实行交易目录清单管理", ["健全出让、转让规则"]⟩
theorem rule_2395f509a9ed_29 (x : Record) :
    review check_2395f509a9ed_29 x = .missing ↔ gap check_2395f509a9ed_29 x :=
  missing_iff check_2395f509a9ed_29 x
example : tests check_2395f509a9ed_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十五条（节选）　市、县级市（区）人民政府应当完善政务服务大厅建设，推进政务服务事项一窗受理、集成办理。
并列两项任务
-/
def check_2395f509a9ed_35 : Rule := ⟨"市、县级市（区）人民政府", "完善政务服务大厅建设", "推进政务服务事项一窗受理、集成办理", []⟩
theorem rule_2395f509a9ed_35 (x : Record) :
    review check_2395f509a9ed_35 x = .missing ↔ gap check_2395f509a9ed_35 x :=
  missing_iff check_2395f509a9ed_35 x
example : tests check_2395f509a9ed_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十六条（节选）　人民法院、人民检察院应当加强一站式诉讼服务中心建设，完善综合诉讼服务平台，提高民商事案件诉讼指引、审判事务、诉讼监督等诉讼服务网上办理水平。
并列三项任务
-/
def check_2395f509a9ed_56 : Rule := ⟨"人民法院、人民检察院", "加强一站式诉讼服务中心建设", "完善综合诉讼服务平台", ["提高民商事案件诉讼指引、审判事务、诉讼监督等诉讼服务网上办理水平"]⟩
theorem rule_2395f509a9ed_56 (x : Record) :
    review check_2395f509a9ed_56 x = .missing ↔ gap check_2395f509a9ed_56 x :=
  missing_iff check_2395f509a9ed_56 x
example : tests check_2395f509a9ed_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第七条（节选）　低空经济行业协会、商会、学会等社会组织应当建立健全行业自律规范机制，提供政策宣传、信息共享、技术交流、业务培训等服务，促进行业健康发展。
并列三项任务
-/
def check_5960372a926a_7 : Rule := ⟨"低空经济行业协会、商会、学会等社会组织", "建立健全行业自律规范机制", "提供政策宣传、信息共享、技术交流、业务培训等服务", ["促进行业健康发展"]⟩
theorem rule_5960372a926a_7 (x : Record) :
    review check_5960372a926a_7 x = .missing ↔ gap check_5960372a926a_7 x :=
  missing_iff check_5960372a926a_7 x
example : tests check_5960372a926a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十三条（节选）　发展和改革、科技、工业和信息化等部门应当推进低空经济企业梯度培育，支持独角兽企业、瞪羚企业、高新技术企业、科技型中小企业、专精特新中小企业等技术水平高、市场竞争力强、具有自主知识产权的企业发展，支持引导低空经济重点企业通过兼并重组、资产收购等方式做大做强。
并列三项任务
-/
def check_5960372a926a_13 : Rule := ⟨"发展和改革、科技、工业和信息化等部门", "推进低空经济企业梯度培育", "支持独角兽企业、瞪羚企业、高新技术企业、科技型中小企业、专精特新中小企业等技术水平高、市场竞争力强、具有自主知识产权的企业发展", ["支持引导低空经济重点企业通过兼并重组、资产收购等方式做大做强"]⟩
theorem rule_5960372a926a_13 (x : Record) :
    review check_5960372a926a_13 x = .missing ↔ gap check_5960372a926a_13 x :=
  missing_iff check_5960372a926a_13 x
example : tests check_5960372a926a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十四条（节选）　市、县级市（区）人民政府及其有关部门应当制定政策措施培育市场需求，推动低空飞行在公共管理和服务、客运服务、物流配送、文体旅游、生产作业等方面的创新应用，探索推进水陆空全空间智能无人体系应用。
并列三项任务
-/
def check_5960372a926a_34 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "制定政策措施培育市场需求", "推动低空飞行在公共管理和服务、客运服务、物流配送、文体旅游、生产作业等方面的创新应用", ["探索推进水陆空全空间智能无人体系应用"]⟩
theorem rule_5960372a926a_34 (x : Record) :
    review check_5960372a926a_34 x = .missing ↔ gap check_5960372a926a_34 x :=
  missing_iff check_5960372a926a_34 x
example : tests check_5960372a926a_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十六条（节选）　应急管理、公安、卫生健康等部门和消防救援机构应当推进低空应急救援体系建设，探索建立由政府部门、医疗卫生机构、低空飞行企业等共同参与的联动救援机制，推动低空飞行在应急救援、医疗救护、消防救援等场景的应用。
并列三项任务
-/
def check_5960372a926a_36 : Rule := ⟨"应急管理、公安、卫生健康等部门和消防救援机构", "推进低空应急救援体系建设", "探索建立由政府部门、医疗卫生机构、低空飞行企业等共同参与的联动救援机制", ["推动低空飞行在应急救援、医疗救护、消防救援等场景的应用"]⟩
theorem rule_5960372a926a_36 (x : Record) :
    review check_5960372a926a_36 x = .missing ↔ gap check_5960372a926a_36 x :=
  missing_iff check_5960372a926a_36 x
example : tests check_5960372a926a_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十四条（节选）　市场监督管理、科技等部门应当加大低空经济领域技术创新支持和知识产权保护力度，提供专利导航等服务，推进低空经济产业专利池建设，支持苏州知识产权法庭发挥跨区域管辖职能，建立健全企业海外知识产权纠纷应对机制，促进知识产权价值实现。
并列六项任务
-/
def check_5960372a926a_44 : Rule := ⟨"市场监督管理、科技等部门", "加大低空经济领域技术创新支持和知识产权保护力度", "提供专利导航等服务", ["推进低空经济产业专利池建设", "支持苏州知识产权法庭发挥跨区域管辖职能", "建立健全企业海外知识产权纠纷应对机制", "促进知识产权价值实现"]⟩
theorem rule_5960372a926a_44 (x : Record) :
    review check_5960372a926a_44 x = .missing ↔ gap check_5960372a926a_44 x :=
  missing_iff check_5960372a926a_44 x
example : tests check_5960372a926a_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十六条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全低空航空器报废拆解、回收处置工作机制，促进低空航空器及其零部件的回收利用。
并列两项任务
-/
def check_5960372a926a_46 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立健全低空航空器报废拆解、回收处置工作机制", "促进低空航空器及其零部件的回收利用", []⟩
theorem rule_5960372a926a_46 (x : Record) :
    review check_5960372a926a_46 x = .missing ↔ gap check_5960372a926a_46 x :=
  missing_iff check_5960372a926a_46 x
example : tests check_5960372a926a_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十七条（节选）　市、县级市（区）人民政府应当组织公安、交通运输等部门，建立健全低空违法飞行跨部门联动处置与执法机制。
并列两项任务
-/
def check_5960372a926a_47 : Rule := ⟨"市、县级市（区）人民政府", "组织公安、交通运输等部门", "建立健全低空违法飞行跨部门联动处置与执法机制", []⟩
theorem rule_5960372a926a_47 (x : Record) :
    review check_5960372a926a_47 x = .missing ↔ gap check_5960372a926a_47 x :=
  missing_iff check_5960372a926a_47 x
example : tests check_5960372a926a_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十五条（节选）　交通运输、水务部门应当设置标志，保护跨水域的公路桥梁。
并列两项任务
-/
def check_730129860432_15 : Rule := ⟨"交通运输、水务部门", "设置标志", "保护跨水域的公路桥梁", []⟩
theorem rule_730129860432_15 (x : Record) :
    review check_730129860432_15 x = .missing ↔ gap check_730129860432_15 x :=
  missing_iff check_730129860432_15 x
example : tests check_730129860432_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三条（节选）　市和县级市、区人民政府应当加强本行政区域内的内河交通安全管理，建立、健全内河交通安全管理责任制。
并列两项任务
-/
def check_633b3e8c3d07_3 : Rule := ⟨"市和县级市、区人民政府", "加强本行政区域内的内河交通安全管理", "建立、健全内河交通安全管理责任制", []⟩
theorem rule_633b3e8c3d07_3 (x : Record) :
    review check_633b3e8c3d07_3 x = .missing ↔ gap check_633b3e8c3d07_3 x :=
  missing_iff check_633b3e8c3d07_3 x
example : tests check_633b3e8c3d07_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十四条（节选）　市和县级市、区人民政府应当设立水上搜救中心，落实经费，配备必要的设施、设备，建立水上搜救体系，完善水上突发事件应急反应机制，提高水上搜救能力。
并列六项任务
-/
def check_633b3e8c3d07_34 : Rule := ⟨"市和县级市、区人民政府", "设立水上搜救中心", "落实经费", ["配备必要的设施、设备", "建立水上搜救体系", "完善水上突发事件应急反应机制", "提高水上搜救能力"]⟩
theorem rule_633b3e8c3d07_34 (x : Record) :
    review check_633b3e8c3d07_34 x = .missing ↔ gap check_633b3e8c3d07_34 x :=
  missing_iff check_633b3e8c3d07_34 x
example : tests check_633b3e8c3d07_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十九条（节选）　市、县级市（区）人民政府及其有关部门应当深化制度创新，建立健全可持续的城市更新模式和政策措施，支持和保障城市更新。
并列三项任务
-/
def check_58fa8103b34b_19 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "深化制度创新", "建立健全可持续的城市更新模式和政策措施", ["支持和保障城市更新"]⟩
theorem rule_58fa8103b34b_19 (x : Record) :
    review check_58fa8103b34b_19 x = .missing ↔ gap check_58fa8103b34b_19 x :=
  missing_iff check_58fa8103b34b_19 x
example : tests check_58fa8103b34b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十九条（节选）　市、县级市（区）人民政府及其有关部门应当采取措施推动在历史城区、历史文化街区、历史地段内合理增设公共开放空间，加大市政基础设施和公共服务设施供给。
并列两项任务
-/
def check_58fa8103b34b_39 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "采取措施推动在历史城区、历史文化街区、历史地段内合理增设公共开放空间", "加大市政基础设施和公共服务设施供给", []⟩
theorem rule_58fa8103b34b_39 (x : Record) :
    review check_58fa8103b34b_39 x = .missing ↔ gap check_58fa8103b34b_39 x :=
  missing_iff check_58fa8103b34b_39 x
example : tests check_58fa8103b34b_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十四条（节选）　县级市、区人民政府应当深化网格化社会治理，推进各类网格整合优化。
并列两项任务
-/
def check_e1b40d7d1d8a_24 : Rule := ⟨"县级市、区人民政府", "深化网格化社会治理", "推进各类网格整合优化", []⟩
theorem rule_e1b40d7d1d8a_24 (x : Record) :
    review check_e1b40d7d1d8a_24 x = .missing ↔ gap check_e1b40d7d1d8a_24 x :=
  missing_iff check_e1b40d7d1d8a_24 x
example : tests check_e1b40d7d1d8a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十八条（节选）　司法行政部门应当加强与有关部门和群团组织的沟通联系，建立健全法律援助工作协同配合机制。
并列两项任务
-/
def check_e1b40d7d1d8a_28 : Rule := ⟨"司法行政部门", "加强与有关部门和群团组织的沟通联系", "建立健全法律援助工作协同配合机制", []⟩
theorem rule_e1b40d7d1d8a_28 (x : Record) :
    review check_e1b40d7d1d8a_28 x = .missing ↔ gap check_e1b40d7d1d8a_28 x :=
  missing_iff check_e1b40d7d1d8a_28 x
example : tests check_e1b40d7d1d8a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十九条（节选）　县级市、区人民政府及其有关部门应当运用大数据、云计算、人工智能等现代科技手段，优化整合法治领域各类信息、数据、网络平台，推进基层法治建设的数据化、网络化、智能化。
并列三项任务
-/
def check_e1b40d7d1d8a_39 : Rule := ⟨"县级市、区人民政府及其有关部门", "运用大数据、云计算、人工智能等现代科技手段", "优化整合法治领域各类信息、数据、网络平台", ["推进基层法治建设的数据化、网络化、智能化"]⟩
theorem rule_e1b40d7d1d8a_39 (x : Record) :
    review check_e1b40d7d1d8a_39 x = .missing ↔ gap check_e1b40d7d1d8a_39 x :=
  missing_iff check_e1b40d7d1d8a_39 x
example : tests check_e1b40d7d1d8a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第四十一条（节选）　县级市、区法治建设议事协调机构应当建立健全法治督察工作机制，督促、落实法治建设年度报告制度，健全法治督察与人大监督、民主监督、行政监督、纪检监察监督、司法监督、群众监督、舆论监督等各类监督协调机制。
并列三项任务
-/
def check_e1b40d7d1d8a_41 : Rule := ⟨"县级市、区法治建设议事协调机构", "建立健全法治督察工作机制", "督促、落实法治建设年度报告制度", ["健全法治督察与人大监督、民主监督、行政监督、纪检监察监督、司法监督、群众监督、舆论监督等各类监督协调机制"]⟩
theorem rule_e1b40d7d1d8a_41 (x : Record) :
    review check_e1b40d7d1d8a_41 x = .missing ↔ gap check_e1b40d7d1d8a_41 x :=
  missing_iff check_e1b40d7d1d8a_41 x
example : tests check_e1b40d7d1d8a_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第六条（节选）　市、区人民政府应当加大对大运河文化保护传承利用的资金投入，统筹利用各类财政资金、政府基金，支持文化遗产保护传承、文化和旅游融合发展、河道水系治理、生态环境保护修复等领域的重点项目建设。
并列三项任务
-/
def check_f080900bd144_6 : Rule := ⟨"市、区人民政府", "加大对大运河文化保护传承利用的资金投入", "统筹利用各类财政资金、政府基金", ["支持文化遗产保护传承、文化和旅游融合发展、河道水系治理、生态环境保护修复等领域的重点项目建设"]⟩
theorem rule_f080900bd144_6 (x : Record) :
    review check_f080900bd144_6 x = .missing ↔ gap check_f080900bd144_6 x :=
  missing_iff check_f080900bd144_6 x
example : tests check_f080900bd144_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第十九条（节选）　市、区文化广电和旅游（文物）部门应当组织对大运河沿线非物质文化遗产进行发掘、整理和研究，组织开展端午习俗、轧神仙庙会等传统民俗节庆活动，加强对大运河非物质文化遗产的保护。
并列三项任务
-/
def check_f080900bd144_19 : Rule := ⟨"市、区文化广电和旅游（文物）部门", "组织对大运河沿线非物质文化遗产进行发掘、整理和研究", "组织开展端午习俗、轧神仙庙会等传统民俗节庆活动", ["加强对大运河非物质文化遗产的保护"]⟩
theorem rule_f080900bd144_19 (x : Record) :
    review check_f080900bd144_19 x = .missing ↔ gap check_f080900bd144_19 x :=
  missing_iff check_f080900bd144_19 x
example : tests check_f080900bd144_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十六条（节选）　市、区人民政府及其生态环境、水务等部门应当加强大运河水系治理，完善大运河沿线环境基础设施建设，改善和提升大运河水质。
并列三项任务
-/
def check_f080900bd144_26 : Rule := ⟨"市、区人民政府及其生态环境、水务等部门", "加强大运河水系治理", "完善大运河沿线环境基础设施建设", ["改善和提升大运河水质"]⟩
theorem rule_f080900bd144_26 (x : Record) :
    review check_f080900bd144_26 x = .missing ↔ gap check_f080900bd144_26 x :=
  missing_iff check_f080900bd144_26 x
example : tests check_f080900bd144_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十九条（节选）　市、区人民政府应当制定促进大运河文化产业发展的政策措施，培育壮大与大运河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等重点领域文化产业。
并列两项任务
-/
def check_f080900bd144_29 : Rule := ⟨"市、区人民政府", "制定促进大运河文化产业发展的政策措施", "培育壮大与大运河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等重点领域文化产业", []⟩
theorem rule_f080900bd144_29 (x : Record) :
    review check_f080900bd144_29 x = .missing ↔ gap check_f080900bd144_29 x :=
  missing_iff check_f080900bd144_29 x
example : tests check_f080900bd144_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十一条（节选）　市、区人民政府及其有关部门应当统筹推进盘门景区、平江历史文化街区、虎丘山风景名胜区、宝带桥-澹台湖公园等大运河代表性景点景区建设，提升大运河沿线整体风貌，优化滨河生态空间，促进大运河文化和旅游融合发展。
并列四项任务
-/
def check_f080900bd144_31 : Rule := ⟨"市、区人民政府及其有关部门", "统筹推进盘门景区、平江历史文化街区、虎丘山风景名胜区、宝带桥-澹台湖公园等大运河代表性景点景区建设", "提升大运河沿线整体风貌", ["优化滨河生态空间", "促进大运河文化和旅游融合发展"]⟩
theorem rule_f080900bd144_31 (x : Record) :
    review check_f080900bd144_31 x = .missing ↔ gap check_f080900bd144_31 x :=
  missing_iff check_f080900bd144_31 x
example : tests check_f080900bd144_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十二条（节选）　市文化广电和旅游（文物）部门应当探索运用物联网技术和空间信息技术，加强对大运河沿线重点文物保护单位的预防性保护和数字化保护。
并列两项任务
-/
def check_f080900bd144_32 : Rule := ⟨"市文化广电和旅游（文物）部门", "探索运用物联网技术和空间信息技术", "加强对大运河沿线重点文物保护单位的预防性保护和数字化保护", []⟩
theorem rule_f080900bd144_32 (x : Record) :
    review check_f080900bd144_32 x = .missing ↔ gap check_f080900bd144_32 x :=
  missing_iff check_f080900bd144_32 x
example : tests check_f080900bd144_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十九条（节选）　市、吴中区人民政府应当保障太湖生态岛突发事件应急管理工作所需经费和应急物资，加强应急基础设施建设。
并列两项任务
-/
def check_a43f45a88a07_29 : Rule := ⟨"市、吴中区人民政府", "保障太湖生态岛突发事件应急管理工作所需经费和应急物资", "加强应急基础设施建设", []⟩
theorem rule_a43f45a88a07_29 (x : Record) :
    review check_a43f45a88a07_29 x = .missing ↔ gap check_a43f45a88a07_29 x :=
  missing_iff check_a43f45a88a07_29 x
example : tests check_a43f45a88a07_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十六条（节选）　市、县级市（区）人民政府妇女儿童工作委员会应当建立预防和制止家庭暴力工作机制，推动反家庭暴力信息、数据的互联互通。
并列两项任务
-/
def check_d1d6580b7926_26 : Rule := ⟨"市、县级市（区）人民政府妇女儿童工作委员会", "建立预防和制止家庭暴力工作机制", "推动反家庭暴力信息、数据的互联互通", []⟩
theorem rule_d1d6580b7926_26 (x : Record) :
    review check_d1d6580b7926_26 x = .missing ↔ gap check_d1d6580b7926_26 x :=
  missing_iff check_d1d6580b7926_26 x
example : tests check_d1d6580b7926_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四条（节选）　生产经营单位的从业人员应当依法履行安全生产职责，遵守本单位安全生产规章制度。
并列两项任务
-/
def check_a9176b608e05_4 : Rule := ⟨"生产经营单位的从业人员", "依法履行安全生产职责", "遵守本单位安全生产规章制度", []⟩
theorem rule_a9176b608e05_4 (x : Record) :
    review check_a9176b608e05_4 x = .missing ↔ gap check_a9176b608e05_4 x :=
  missing_iff check_a9176b608e05_4 x
example : tests check_a9176b608e05_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十八条（节选）　市、县级市（区）人民政府应当加强安全生产网格化建设，完善基层安全生产治理体系。
并列两项任务
-/
def check_a9176b608e05_28 : Rule := ⟨"市、县级市（区）人民政府", "加强安全生产网格化建设", "完善基层安全生产治理体系", []⟩
theorem rule_a9176b608e05_28 (x : Record) :
    review check_a9176b608e05_28 x = .missing ↔ gap check_a9176b608e05_28 x :=
  missing_iff check_a9176b608e05_28 x
example : tests check_a9176b608e05_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十条（节选）　市、县级市（区）人民政府应当加强安全生产专业化建设，提升监管专业化水平。
并列两项任务
-/
def check_a9176b608e05_30 : Rule := ⟨"市、县级市（区）人民政府", "加强安全生产专业化建设", "提升监管专业化水平", []⟩
theorem rule_a9176b608e05_30 (x : Record) :
    review check_a9176b608e05_30 x = .missing ↔ gap check_a9176b608e05_30 x :=
  missing_iff check_a9176b608e05_30 x
example : tests check_a9176b608e05_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当推进危险化学品企业向化工园区集中，推动危险化学品企业开展自动化改造，提升本质安全水平。
并列三项任务
-/
def check_a9176b608e05_36 : Rule := ⟨"市、县级市（区）人民政府", "推进危险化学品企业向化工园区集中", "推动危险化学品企业开展自动化改造", ["提升本质安全水平"]⟩
theorem rule_a9176b608e05_36 (x : Record) :
    review check_a9176b608e05_36 x = .missing ↔ gap check_a9176b608e05_36 x :=
  missing_iff check_a9176b608e05_36 x
example : tests check_a9176b608e05_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当建立危险货物运输全链条安全监管体系，实施分类分级监管。
并列两项任务
-/
def check_a9176b608e05_38 : Rule := ⟨"市、县级市（区）人民政府", "建立危险货物运输全链条安全监管体系", "实施分类分级监管", []⟩
theorem rule_a9176b608e05_38 (x : Record) :
    review check_a9176b608e05_38 x = .missing ↔ gap check_a9176b608e05_38 x :=
  missing_iff check_a9176b608e05_38 x
example : tests check_a9176b608e05_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十四条（节选）　平安建设组织协调机构应当定期组织成员单位开展风险防范研判，推进风险采集、专题研判、分流处置、责任追究等工作。
并列两项任务
-/
def check_9dab65973c46_14 : Rule := ⟨"平安建设组织协调机构", "定期组织成员单位开展风险防范研判", "推进风险采集、专题研判、分流处置、责任追究等工作", []⟩
theorem rule_9dab65973c46_14 (x : Record) :
    review check_9dab65973c46_14 x = .missing ↔ gap check_9dab65973c46_14 x :=
  missing_iff check_9dab65973c46_14 x
example : tests check_9dab65973c46_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十五条（节选）　公安、司法行政、财政、人力资源和社会保障、市场监督管理、数据（政务服务）等部门和单位应当推进网格化社会治理相关工作，协助开展网格员队伍教育培训。
并列两项任务
-/
def check_9dab65973c46_15 : Rule := ⟨"公安、司法行政、财政、人力资源和社会保障、市场监督管理、数据（政务服务）等部门和单位", "推进网格化社会治理相关工作", "协助开展网格员队伍教育培训", []⟩
theorem rule_9dab65973c46_15 (x : Record) :
    review check_9dab65973c46_15 x = .missing ↔ gap check_9dab65973c46_15 x :=
  missing_iff check_9dab65973c46_15 x
example : tests check_9dab65973c46_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当加强应急管理体系和能力建设，健全自然灾害监测预警机制、突发事件应急处置机制，建立应急指挥综合平台和系统，整合应急管理力量，完善应急预案，并定期开展应急处置培训、演练。
并列六项任务
-/
def check_9dab65973c46_22 : Rule := ⟨"市、县级市（区）人民政府", "加强应急管理体系和能力建设", "健全自然灾害监测预警机制、突发事件应急处置机制", ["建立应急指挥综合平台和系统", "整合应急管理力量", "完善应急预案", "并定期开展应急处置培训、演练"]⟩
theorem rule_9dab65973c46_22 (x : Record) :
    review check_9dab65973c46_22 x = .missing ↔ gap check_9dab65973c46_22 x :=
  missing_iff check_9dab65973c46_22 x
example : tests check_9dab65973c46_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十五条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当健全完善侵害未成年人案件强制报告、一站式办案救助机制，加强未成年人案件办理的专业化队伍建设。
并列两项任务
-/
def check_9dab65973c46_35 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "健全完善侵害未成年人案件强制报告、一站式办案救助机制", "加强未成年人案件办理的专业化队伍建设", []⟩
theorem rule_9dab65973c46_35 (x : Record) :
    review check_9dab65973c46_35 x = .missing ↔ gap check_9dab65973c46_35 x :=
  missing_iff check_9dab65973c46_35 x
example : tests check_9dab65973c46_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第二十条（节选）　市和县级市、区人民政府及其有关部门应当运用教育督导结果，统筹推进育人方式、办学模式、管理体制、保障机制改革。
并列两项任务
-/
def check_841d0bc83b42_20 : Rule := ⟨"市和县级市、区人民政府及其有关部门", "运用教育督导结果", "统筹推进育人方式、办学模式、管理体制、保障机制改革", []⟩
theorem rule_841d0bc83b42_20 (x : Record) :
    review check_841d0bc83b42_20 x = .missing ↔ gap check_841d0bc83b42_20 x :=
  missing_iff check_841d0bc83b42_20 x
example : tests check_841d0bc83b42_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十五条（节选）　市人民政府应当制定公共数据授权运营管理办法，明确授权主体、条件、程序和数据范围、安全要求等。
并列两项任务
-/
def check_d4fabcc0b2f3_15 : Rule := ⟨"市人民政府", "制定公共数据授权运营管理办法", "明确授权主体、条件、程序和数据范围、安全要求等", []⟩
theorem rule_d4fabcc0b2f3_15 (x : Record) :
    review check_d4fabcc0b2f3_15 x = .missing ↔ gap check_d4fabcc0b2f3_15 x :=
  missing_iff check_d4fabcc0b2f3_15 x
example : tests check_d4fabcc0b2f3_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十一条（节选）　市、县级市（区）人民政府及其有关部门应当运用大数据提升经济领域监测和宏观调节能力，构建经济运行大数据监测体系，提高监测评估、风险预警、趋势研判、智能决策、运行仿真等数字化水平。
并列三项任务
-/
def check_d4fabcc0b2f3_21 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "运用大数据提升经济领域监测和宏观调节能力", "构建经济运行大数据监测体系", ["提高监测评估、风险预警、趋势研判、智能决策、运行仿真等数字化水平"]⟩
theorem rule_d4fabcc0b2f3_21 (x : Record) :
    review check_d4fabcc0b2f3_21 x = .missing ↔ gap check_d4fabcc0b2f3_21 x :=
  missing_iff check_d4fabcc0b2f3_21 x
example : tests check_d4fabcc0b2f3_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十八条（节选）　市、县级市（区）人民政府及其有关部门应当加强数据要素市场监管，规范数据交易场所、数据交易服务机构、市场主体的行为。
并列两项任务
-/
def check_d4fabcc0b2f3_38 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "加强数据要素市场监管", "规范数据交易场所、数据交易服务机构、市场主体的行为", []⟩
theorem rule_d4fabcc0b2f3_38 (x : Record) :
    review check_d4fabcc0b2f3_38 x = .missing ↔ gap check_d4fabcc0b2f3_38 x :=
  missing_iff check_d4fabcc0b2f3_38 x
example : tests check_d4fabcc0b2f3_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十三条（节选）　市、县级市（区）人民政府及其有关部门应当落实政府采购政策，加大对数据创新产品和服务的采购力度，支持对数据创新产品和服务的应用推广。
并列三项任务
-/
def check_d4fabcc0b2f3_43 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "落实政府采购政策", "加大对数据创新产品和服务的采购力度", ["支持对数据创新产品和服务的应用推广"]⟩
theorem rule_d4fabcc0b2f3_43 (x : Record) :
    review check_d4fabcc0b2f3_43 x = .missing ↔ gap check_d4fabcc0b2f3_43 x :=
  missing_iff check_d4fabcc0b2f3_43 x
example : tests check_d4fabcc0b2f3_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十四条（节选）　市、县级市（区）人民政府应当支持数据企业发展壮大，扶持技术水平高、市场竞争力强、具有自主知识产权的数据龙头企业、高新技术企业和科技型中小企业以及专精特新中小企业发展，支持数据产业创新集群建设。
并列三项任务
-/
def check_d4fabcc0b2f3_44 : Rule := ⟨"市、县级市（区）人民政府", "支持数据企业发展壮大", "扶持技术水平高、市场竞争力强、具有自主知识产权的数据龙头企业、高新技术企业和科技型中小企业以及专精特新中小企业发展", ["支持数据产业创新集群建设"]⟩
theorem rule_d4fabcc0b2f3_44 (x : Record) :
    review check_d4fabcc0b2f3_44 x = .missing ↔ gap check_d4fabcc0b2f3_44 x :=
  missing_iff check_d4fabcc0b2f3_44 x
example : tests check_d4fabcc0b2f3_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十七条（节选）　有关部门应当制定数据安全应急预案，组织开展应急演练。
并列两项任务
-/
def check_d4fabcc0b2f3_57 : Rule := ⟨"有关部门", "制定数据安全应急预案", "组织开展应急演练", []⟩
theorem rule_d4fabcc0b2f3_57 (x : Record) :
    review check_d4fabcc0b2f3_57 x = .missing ↔ gap check_d4fabcc0b2f3_57 x :=
  missing_iff check_d4fabcc0b2f3_57 x
example : tests check_d4fabcc0b2f3_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十四条（节选）　市、县级市（区）人民政府应当制定旅游专业人才引进和培养政策措施，吸引高层次旅游人才，扶持旅游人才培养的高等学校、中等职业学校建设，推进高等学校、中等职业学校、职业培训机构与旅游经营者合作设立旅游人才培训、创业基地，加强旅游从业人员教育培训，提高旅游从业人员综合素质。
并列六项任务
-/
def check_9154d71e5356_14 : Rule := ⟨"市、县级市（区）人民政府", "制定旅游专业人才引进和培养政策措施", "吸引高层次旅游人才", ["扶持旅游人才培养的高等学校、中等职业学校建设", "推进高等学校、中等职业学校、职业培训机构与旅游经营者合作设立旅游人才培训、创业基地", "加强旅游从业人员教育培训", "提高旅游从业人员综合素质"]⟩
theorem rule_9154d71e5356_14 (x : Record) :
    review check_9154d71e5356_14 x = .missing ↔ gap check_9154d71e5356_14 x :=
  missing_iff check_9154d71e5356_14 x
example : tests check_9154d71e5356_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十八条（节选）　市、县级市（区）人民政府应当组织发展和改革、旅游、交通运输、规划等有关部门，健全旅游公共服务体系，完善旅游集散、交通换乘、自驾旅游、旅游咨询、票务预订、互联网接入、休闲购物、安全救援等旅游公共服务设施，提升旅游公共服务的质量和水平。
并列四项任务
-/
def check_9154d71e5356_18 : Rule := ⟨"市、县级市（区）人民政府", "组织发展和改革、旅游、交通运输、规划等有关部门", "健全旅游公共服务体系", ["完善旅游集散、交通换乘、自驾旅游、旅游咨询、票务预订、互联网接入、休闲购物、安全救援等旅游公共服务设施", "提升旅游公共服务的质量和水平"]⟩
theorem rule_9154d71e5356_18 (x : Record) :
    review check_9154d71e5356_18 x = .missing ↔ gap check_9154d71e5356_18 x :=
  missing_iff check_9154d71e5356_18 x
example : tests check_9154d71e5356_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十九条（节选）　市、县级市（区）人民政府应当制定旅游市场综合监管责任清单，建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理等综合监管机制，统筹旅游市场秩序整治工作。
并列三项任务
-/
def check_9154d71e5356_39 : Rule := ⟨"市、县级市（区）人民政府", "制定旅游市场综合监管责任清单", "建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理等综合监管机制", ["统筹旅游市场秩序整治工作"]⟩
theorem rule_9154d71e5356_39 (x : Record) :
    review check_9154d71e5356_39 x = .missing ↔ gap check_9154d71e5356_39 x :=
  missing_iff check_9154d71e5356_39 x
example : tests check_9154d71e5356_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十二条（节选）　市、县级市（区）人民政府应当推进智能车联网企业梯度培育，支持技术水平高、市场竞争力强、具有自主知识产权的龙头企业、高新技术企业和科技型中小企业以及专精特新中小企业发展，引进培育智能车联网产业链核心企业、智能网联汽车整车龙头企业，支持智能车联网重点企业通过兼并重组、资产收购等方式优化资源配置。
并列四项任务
-/
def check_e722230d3549_12 : Rule := ⟨"市、县级市（区）人民政府", "推进智能车联网企业梯度培育", "支持技术水平高、市场竞争力强、具有自主知识产权的龙头企业、高新技术企业和科技型中小企业以及专精特新中小企业发展", ["引进培育智能车联网产业链核心企业、智能网联汽车整车龙头企业", "支持智能车联网重点企业通过兼并重组、资产收购等方式优化资源配置"]⟩
theorem rule_e722230d3549_12 (x : Record) :
    review check_e722230d3549_12 x = .missing ↔ gap check_e722230d3549_12 x :=
  missing_iff check_e722230d3549_12 x
example : tests check_e722230d3549_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十八条（节选）　市、县级市（区）人民政府应当加强财政资金支持，引导多层次的产业基金加大对智能车联网关键技术研发、新型基础设施建设等领域的重大项目投资力度。
并列两项任务
-/
def check_e722230d3549_18 : Rule := ⟨"市、县级市（区）人民政府", "加强财政资金支持", "引导多层次的产业基金加大对智能车联网关键技术研发、新型基础设施建设等领域的重大项目投资力度", []⟩
theorem rule_e722230d3549_18 (x : Record) :
    review check_e722230d3549_18 x = .missing ↔ gap check_e722230d3549_18 x :=
  missing_iff check_e722230d3549_18 x
example : tests check_e722230d3549_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十条（节选）　市、县级市（区）人民政府应当组织开展河道、湖泊管理范围和保护范围的划界工作，划定结果向社会公布。
并列两项任务
-/
def check_11feb2690c8f_20 : Rule := ⟨"市、县级市（区）人民政府", "组织开展河道、湖泊管理范围和保护范围的划界工作", "划定结果向社会公布", []⟩
theorem rule_11feb2690c8f_20 (x : Record) :
    review check_11feb2690c8f_20 x = .missing ↔ gap check_11feb2690c8f_20 x :=
  missing_iff check_11feb2690c8f_20 x
example : tests check_11feb2690c8f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十条（节选）　水行政主管部门应当开展入河雨水排放口调查，建立基础信息档案，并加强日常管理。
并列三项任务
-/
def check_11feb2690c8f_30 : Rule := ⟨"水行政主管部门", "开展入河雨水排放口调查", "建立基础信息档案", ["并加强日常管理"]⟩
theorem rule_11feb2690c8f_30 (x : Record) :
    review check_11feb2690c8f_30 x = .missing ↔ gap check_11feb2690c8f_30 x :=
  missing_iff check_11feb2690c8f_30 x
example : tests check_11feb2690c8f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第九条（节选）　市、吴中区人民政府应当采取措施，加强洞庭山碧螺春古茶树保护。
并列两项任务
-/
def check_00c0b51e63f3_9 : Rule := ⟨"市、吴中区人民政府", "采取措施", "加强洞庭山碧螺春古茶树保护", []⟩
theorem rule_00c0b51e63f3_9 (x : Record) :
    review check_00c0b51e63f3_9 x = .missing ↔ gap check_00c0b51e63f3_9 x :=
  missing_iff check_00c0b51e63f3_9 x
example : tests check_00c0b51e63f3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十条（节选）　市场监督管理、农业农村部门应当加强对洞庭山碧螺春茶品牌的保护，依法查处制售假冒伪劣洞庭山碧螺春茶等行为，推动开展线上线下一体化执法、跨区域执法协作与维权援助，维护洞庭山碧螺春茶市场秩序。
并列四项任务
-/
def check_00c0b51e63f3_10 : Rule := ⟨"市场监督管理、农业农村部门", "加强对洞庭山碧螺春茶品牌的保护", "依法查处制售假冒伪劣洞庭山碧螺春茶等行为", ["推动开展线上线下一体化执法、跨区域执法协作与维权援助", "维护洞庭山碧螺春茶市场秩序"]⟩
theorem rule_00c0b51e63f3_10 (x : Record) :
    review check_00c0b51e63f3_10 x = .missing ↔ gap check_00c0b51e63f3_10 x :=
  missing_iff check_00c0b51e63f3_10 x
example : tests check_00c0b51e63f3_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第六条（节选）　机关、团体、企业、事业等单位应当加强消防宣传教育培训，检查、消除火灾隐患，组织扑救初起火灾和人员疏散逃生。
并列三项任务
-/
def check_cc9c866624d6_6 : Rule := ⟨"机关、团体、企业、事业等单位", "加强消防宣传教育培训", "检查、消除火灾隐患", ["组织扑救初起火灾和人员疏散逃生"]⟩
theorem rule_cc9c866624d6_6 (x : Record) :
    review check_cc9c866624d6_6 x = .missing ↔ gap check_cc9c866624d6_6 x :=
  missing_iff check_cc9c866624d6_6 x
example : tests check_cc9c866624d6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十二条（节选）　市、县级市（区）人民政府及其有关部门应当统筹协调湿地内的基础设施和公共服务设施建设，鼓励、引导单位和个人依法、科学利用湿地资源。
并列两项任务
-/
def check_e1a12cb1528a_32 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "统筹协调湿地内的基础设施和公共服务设施建设", "鼓励、引导单位和个人依法、科学利用湿地资源", []⟩
theorem rule_e1a12cb1528a_32 (x : Record) :
    review check_e1a12cb1528a_32 x = .missing ↔ gap check_e1a12cb1528a_32 x :=
  missing_iff check_e1a12cb1528a_32 x
example : tests check_e1a12cb1528a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第六条（节选）　市、县级市（区）人民政府应当逐步完善资金、技术、智力、实物等多元化生态补偿机制，建立区域、流域等生态补偿制度。
并列两项任务
-/
def check_e4caa582a66f_6 : Rule := ⟨"市、县级市（区）人民政府", "逐步完善资金、技术、智力、实物等多元化生态补偿机制", "建立区域、流域等生态补偿制度", []⟩
theorem rule_e4caa582a66f_6 (x : Record) :
    review check_e4caa582a66f_6 x = .missing ↔ gap check_e4caa582a66f_6 x :=
  missing_iff check_e4caa582a66f_6 x
example : tests check_e4caa582a66f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十条（节选）　电梯安装的施工单位应当遵守施工现场的安全生产要求，采取现场安全防护措施。
并列两项任务
-/
def check_e4260a4354b5_10 : Rule := ⟨"电梯安装的施工单位", "遵守施工现场的安全生产要求", "采取现场安全防护措施", []⟩
theorem rule_e4260a4354b5_10 (x : Record) :
    review check_e4260a4354b5_10 x = .missing ↔ gap check_e4260a4354b5_10 x :=
  missing_iff check_e4260a4354b5_10 x
example : tests check_e4260a4354b5_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第十三条（节选）　人民检察院应当推进知识产权检察综合履职，加强对知识产权刑事、民事、行政诉讼的法律监督，探索涉知识产权民事、行政公益诉讼工作。
并列三项任务
-/
def check_8b84fdd07b63_13 : Rule := ⟨"人民检察院", "推进知识产权检察综合履职", "加强对知识产权刑事、民事、行政诉讼的法律监督", ["探索涉知识产权民事、行政公益诉讼工作"]⟩
theorem rule_8b84fdd07b63_13 (x : Record) :
    review check_8b84fdd07b63_13 x = .missing ↔ gap check_8b84fdd07b63_13 x :=
  missing_iff check_8b84fdd07b63_13 x
example : tests check_8b84fdd07b63_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当推动建立市场主导、政府引导、社会参与、产学研相结合的创新体系，促进知识产权创造和运用。
并列两项任务
-/
def check_8b84fdd07b63_21 : Rule := ⟨"市、县级市（区）人民政府", "推动建立市场主导、政府引导、社会参与、产学研相结合的创新体系", "促进知识产权创造和运用", []⟩
theorem rule_8b84fdd07b63_21 (x : Record) :
    review check_8b84fdd07b63_21 x = .missing ↔ gap check_8b84fdd07b63_21 x :=
  missing_iff check_8b84fdd07b63_21 x
example : tests check_8b84fdd07b63_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全知识产权公共服务体系，推进知识产权公共服务标准化、均等化、便利化、数字化；
并列两项任务
-/
def check_8b84fdd07b63_31 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立健全知识产权公共服务体系", "推进知识产权公共服务标准化、均等化、便利化、数字化", []⟩
theorem rule_8b84fdd07b63_31 (x : Record) :
    review check_8b84fdd07b63_31 x = .missing ↔ gap check_8b84fdd07b63_31 x :=
  missing_iff check_8b84fdd07b63_31 x
example : tests check_8b84fdd07b63_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第十一条（节选）　烟花爆竹批发企业应当执行合同管理和流向登记制度，健全合同管理和流向登记档案。
并列两项任务
-/
def check_0e1e336e9ed1_11 : Rule := ⟨"烟花爆竹批发企业", "执行合同管理和流向登记制度", "健全合同管理和流向登记档案", []⟩
theorem rule_0e1e336e9ed1_11 (x : Record) :
    review check_0e1e336e9ed1_11 x = .missing ↔ gap check_0e1e336e9ed1_11 x :=
  missing_iff check_0e1e336e9ed1_11 x
example : tests check_0e1e336e9ed1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当加大科技成果转化应用场景建设和开放力度，支持在公共安全、公共交通、卫生健康、文化教育、生态环境、综合能源利用等领域应用新技术、新产品、新服务、新模式，促进科技成果在经济建设、社会发展、民生改善中的转化应用。
并列三项任务
-/
def check_89dce6e46fe9_21 : Rule := ⟨"市、县级市（区）人民政府", "加大科技成果转化应用场景建设和开放力度", "支持在公共安全、公共交通、卫生健康、文化教育、生态环境、综合能源利用等领域应用新技术、新产品、新服务、新模式", ["促进科技成果在经济建设、社会发展、民生改善中的转化应用"]⟩
theorem rule_89dce6e46fe9_21 (x : Record) :
    review check_89dce6e46fe9_21 x = .missing ↔ gap check_89dce6e46fe9_21 x :=
  missing_iff check_89dce6e46fe9_21 x
example : tests check_89dce6e46fe9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当促进和保障苏南国家自主创新示范区建设，强化跨区域协同创新，促进形成优势互补、高效合作的区域创新发展格局。
并列三项任务
-/
def check_89dce6e46fe9_22 : Rule := ⟨"市、县级市（区）人民政府", "促进和保障苏南国家自主创新示范区建设", "强化跨区域协同创新", ["促进形成优势互补、高效合作的区域创新发展格局"]⟩
theorem rule_89dce6e46fe9_22 (x : Record) :
    review check_89dce6e46fe9_22 x = .missing ↔ gap check_89dce6e46fe9_22 x :=
  missing_iff check_89dce6e46fe9_22 x
example : tests check_89dce6e46fe9_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十七条（节选）　市、县级市（区）人民政府应当引导和支持多元投资主体建设众创空间、孵化器、加速器、科技产业园，提升专业化发展水平，构建全生命周期的科技企业孵化育成体系。
并列三项任务
-/
def check_89dce6e46fe9_27 : Rule := ⟨"市、县级市（区）人民政府", "引导和支持多元投资主体建设众创空间、孵化器、加速器、科技产业园", "提升专业化发展水平", ["构建全生命周期的科技企业孵化育成体系"]⟩
theorem rule_89dce6e46fe9_27 (x : Record) :
    review check_89dce6e46fe9_27 x = .missing ↔ gap check_89dce6e46fe9_27 x :=
  missing_iff check_89dce6e46fe9_27 x
example : tests check_89dce6e46fe9_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十三条（节选）　市、县级市（区）人民政府及其有关部门应当加强依法取得知识产权的科技创新成果保护，健全知识产权行政执法体系，加强知识产权侵权行为快速查处机制，提高行政执法效率。
并列四项任务
-/
def check_89dce6e46fe9_53 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "加强依法取得知识产权的科技创新成果保护", "健全知识产权行政执法体系", ["加强知识产权侵权行为快速查处机制", "提高行政执法效率"]⟩
theorem rule_89dce6e46fe9_53 (x : Record) :
    review check_89dce6e46fe9_53 x = .missing ↔ gap check_89dce6e46fe9_53 x :=
  missing_iff check_89dce6e46fe9_53 x
example : tests check_89dce6e46fe9_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十九条（节选）　市、县级市（区）人民政府应当统筹保障科技创新发展用地需求，完善土地混合复合高效利用制度，引导工业、仓储、研发、办公、商业等用途混合布局和空间设施共享。
并列三项任务
-/
def check_89dce6e46fe9_59 : Rule := ⟨"市、县级市（区）人民政府", "统筹保障科技创新发展用地需求", "完善土地混合复合高效利用制度", ["引导工业、仓储、研发、办公、商业等用途混合布局和空间设施共享"]⟩
theorem rule_89dce6e46fe9_59 (x : Record) :
    review check_89dce6e46fe9_59 x = .missing ↔ gap check_89dce6e46fe9_59 x :=
  missing_iff check_89dce6e46fe9_59 x
example : tests check_89dce6e46fe9_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第五条（节选）　精神障碍患者的监护人应当履行监护职责，维护精神障碍患者的合法权益。
并列两项任务
-/
def check_d5bf01dbb330_5 : Rule := ⟨"精神障碍患者的监护人", "履行监护职责", "维护精神障碍患者的合法权益", []⟩
theorem rule_d5bf01dbb330_5 (x : Record) :
    review check_d5bf01dbb330_5 x = .missing ↔ gap check_d5bf01dbb330_5 x :=
  missing_iff check_d5bf01dbb330_5 x
example : tests check_d5bf01dbb330_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十条（节选）　市、县级市（区）人民政府以及有关部门应当采取措施，鼓励和支持社会组织、个人开展精神卫生志愿服务、捐助精神卫生事业、兴建精神卫生公益设施。
并列两项任务
-/
def check_d5bf01dbb330_10 : Rule := ⟨"市、县级市（区）人民政府以及有关部门", "采取措施", "鼓励和支持社会组织、个人开展精神卫生志愿服务、捐助精神卫生事业、兴建精神卫生公益设施", []⟩
theorem rule_d5bf01dbb330_10 (x : Record) :
    review check_d5bf01dbb330_10 x = .missing ↔ gap check_d5bf01dbb330_10 x :=
  missing_iff check_d5bf01dbb330_10 x
example : tests check_d5bf01dbb330_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十五条（节选）　二级及以上综合性医疗机构应当开设心理门诊，开展心理咨询和心理治疗服务。
并列两项任务
-/
def check_d5bf01dbb330_15 : Rule := ⟨"二级及以上综合性医疗机构", "开设心理门诊", "开展心理咨询和心理治疗服务", []⟩
theorem rule_d5bf01dbb330_15 (x : Record) :
    review check_d5bf01dbb330_15 x = .missing ↔ gap check_d5bf01dbb330_15 x :=
  missing_iff check_d5bf01dbb330_15 x
example : tests check_d5bf01dbb330_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十二条（节选）　社区教育机构、老年教育机构应当提升基础能力建设水平，加强终身学习的理论研究、学习资源的整合与开发、全民学习的指导与服务。
并列两项任务
-/
def check_20e22f94e454_32 : Rule := ⟨"社区教育机构、老年教育机构", "提升基础能力建设水平", "加强终身学习的理论研究、学习资源的整合与开发、全民学习的指导与服务", []⟩
theorem rule_20e22f94e454_32 (x : Record) :
    review check_20e22f94e454_32 x = .missing ↔ gap check_20e22f94e454_32 x :=
  missing_iff check_20e22f94e454_32 x
example : tests check_20e22f94e454_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十四条（节选）　住房和城乡建设、交通运输、公安等部门和轨道交通经营单位应当加强轨道交通安全教育和宣传，提高社会公众安全意识。
并列两项任务
-/
def check_b805f67a0e0e_34 : Rule := ⟨"住房和城乡建设、交通运输、公安等部门和轨道交通经营单位", "加强轨道交通安全教育和宣传", "提高社会公众安全意识", []⟩
theorem rule_b805f67a0e0e_34 (x : Record) :
    review check_b805f67a0e0e_34 x = .missing ↔ gap check_b805f67a0e0e_34 x :=
  missing_iff check_b805f67a0e0e_34 x
example : tests check_b805f67a0e0e_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第七条（节选）　与非物质文化遗产有关的社会组织、人民团体应当参与非物质文化遗产的保护，指导、督促成员做好非物质文化遗产保护工作。
并列两项任务
-/
def check_188240b1d970_7 : Rule := ⟨"与非物质文化遗产有关的社会组织、人民团体", "参与非物质文化遗产的保护", "指导、督促成员做好非物质文化遗产保护工作", []⟩
theorem rule_188240b1d970_7 (x : Record) :
    review check_188240b1d970_7 x = .missing ↔ gap check_188240b1d970_7 x :=
  missing_iff check_188240b1d970_7 x
example : tests check_188240b1d970_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
