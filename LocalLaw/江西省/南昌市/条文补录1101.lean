import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第五条（节选）　市、县（区）人民政府应当加强对农贸市场规划建设、改造提升和供应保障等工作的组织领导，建立健全由商务、市场监督管理等部门组成的农贸市场管理工作协调机制，协调解决农贸市场建设和管理中的重大问题。
并列三项任务
-/
def check_738bdd90df0a_5 : Rule := ⟨"市、县（区）人民政府", "加强对农贸市场规划建设、改造提升和供应保障等工作的组织领导", "建立健全由商务、市场监督管理等部门组成的农贸市场管理工作协调机制", ["协调解决农贸市场建设和管理中的重大问题"]⟩
theorem rule_738bdd90df0a_5 (x : Record) :
    review check_738bdd90df0a_5 x = .missing ↔ gap check_738bdd90df0a_5 x :=
  missing_iff check_738bdd90df0a_5 x
example : tests check_738bdd90df0a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第九条（节选）　农贸市场行业组织应当发挥自律作用，促进行业规范有序发展。
并列两项任务
-/
def check_738bdd90df0a_9 : Rule := ⟨"农贸市场行业组织", "发挥自律作用", "促进行业规范有序发展", []⟩
theorem rule_738bdd90df0a_9 (x : Record) :
    review check_738bdd90df0a_9 x = .missing ↔ gap check_738bdd90df0a_9 x :=
  missing_iff check_738bdd90df0a_9 x
example : tests check_738bdd90df0a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十五条（节选）　市、县（区）人民政府应当鼓励和支持农贸市场开办者按照国家、省文明创建等规范要求进行建设和改造，提升农贸市场服务管理水平。
并列两项任务
-/
def check_738bdd90df0a_15 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持农贸市场开办者按照国家、省文明创建等规范要求进行建设和改造", "提升农贸市场服务管理水平", []⟩
theorem rule_738bdd90df0a_15 (x : Record) :
    review check_738bdd90df0a_15 x = .missing ↔ gap check_738bdd90df0a_15 x :=
  missing_iff check_738bdd90df0a_15 x
example : tests check_738bdd90df0a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第五十条（节选）　市、县（区）人民政府市场监督管理、城市管理、公安机关交通管理等部门应当加强农贸市场及其周边经营秩序、环境卫生、道路交通秩序等方面的日常巡查，依法查处违法行为。
并列两项任务
-/
def check_738bdd90df0a_50 : Rule := ⟨"市、县（区）人民政府市场监督管理、城市管理、公安机关交通管理等部门", "加强农贸市场及其周边经营秩序、环境卫生、道路交通秩序等方面的日常巡查", "依法查处违法行为", []⟩
theorem rule_738bdd90df0a_50 (x : Record) :
    review check_738bdd90df0a_50 x = .missing ↔ gap check_738bdd90df0a_50 x :=
  missing_iff check_738bdd90df0a_50 x
example : tests check_738bdd90df0a_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第九条（节选）　市场监督管理部门应当加强对生产、销售新型墙体材料产品质量的监督管理，依法查处违反产品质量管理有关法律、法规的行为。
并列两项任务
-/
def check_7bbd16edca40_9 : Rule := ⟨"市场监督管理部门", "加强对生产、销售新型墙体材料产品质量的监督管理", "依法查处违反产品质量管理有关法律、法规的行为", []⟩
theorem rule_7bbd16edca40_9 (x : Record) :
    review check_7bbd16edca40_9 x = .missing ↔ gap check_7bbd16edca40_9 x :=
  missing_iff check_7bbd16edca40_9 x
example : tests check_7bbd16edca40_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十三条（节选）　建设主管部门应当加强对建设工程使用新型墙体材料情况的监督管理，依法查处违法设计、施工、监理的行为。
并列两项任务
-/
def check_7bbd16edca40_13 : Rule := ⟨"建设主管部门", "加强对建设工程使用新型墙体材料情况的监督管理", "依法查处违法设计、施工、监理的行为", []⟩
theorem rule_7bbd16edca40_13 (x : Record) :
    review check_7bbd16edca40_13 x = .missing ↔ gap check_7bbd16edca40_13 x :=
  missing_iff check_7bbd16edca40_13 x
example : tests check_7bbd16edca40_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十七条（节选）　进贤县人民政府和沿湖乡、镇人民政府应当扶持军山湖保护范围内的村民发展绿色农业和循环经济，改善生产生活条件。
并列两项任务
-/
def check_ec0337586ab5_27 : Rule := ⟨"进贤县人民政府和沿湖乡、镇人民政府", "扶持军山湖保护范围内的村民发展绿色农业和循环经济", "改善生产生活条件", []⟩
theorem rule_ec0337586ab5_27 (x : Record) :
    review check_ec0337586ab5_27 x = .missing ↔ gap check_ec0337586ab5_27 x :=
  missing_iff check_ec0337586ab5_27 x
example : tests check_ec0337586ab5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十七条（节选）　市、县人民政府应当鼓励和扶持对污水、再生水以及雨水等的开发、利用，促进再生水利用管网和配套设施的建设。
并列两项任务
-/
def check_76fc65901529_47 : Rule := ⟨"市、县人民政府", "鼓励和扶持对污水、再生水以及雨水等的开发、利用", "促进再生水利用管网和配套设施的建设", []⟩
theorem rule_76fc65901529_47 (x : Record) :
    review check_76fc65901529_47 x = .missing ↔ gap check_76fc65901529_47 x :=
  missing_iff check_76fc65901529_47 x
example : tests check_76fc65901529_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强地下管线的安全监督管理，组织编制地下管线综合应急预案。
并列两项任务
-/
def check_34d68d0bc6cb_29 : Rule := ⟨"市、县（区）人民政府", "加强地下管线的安全监督管理", "组织编制地下管线综合应急预案", []⟩
theorem rule_34d68d0bc6cb_29 (x : Record) :
    review check_34d68d0bc6cb_29 x = .missing ↔ gap check_34d68d0bc6cb_29 x :=
  missing_iff check_34d68d0bc6cb_29 x
example : tests check_34d68d0bc6cb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十条（节选）　市、县（区）人民政府应当建立健全水土保持设施管理制度，加强水土保持设施的管理和维护；
并列两项任务
-/
def check_57e9a59c4355_10 : Rule := ⟨"市、县（区）人民政府", "建立健全水土保持设施管理制度", "加强水土保持设施的管理和维护", []⟩
theorem rule_57e9a59c4355_10 (x : Record) :
    review check_57e9a59c4355_10 x = .missing ↔ gap check_57e9a59c4355_10 x :=
  missing_iff check_57e9a59c4355_10 x
example : tests check_57e9a59c4355_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十八条（节选）　水主管部门和环境保护主管部门应当建立水域信息检测系统及水体污染预警机制，加强监督管理。
并列两项任务
-/
def check_9618c25b6bd6_38 : Rule := ⟨"水主管部门和环境保护主管部门", "建立水域信息检测系统及水体污染预警机制", "加强监督管理", []⟩
theorem rule_9618c25b6bd6_38 (x : Record) :
    review check_9618c25b6bd6_38 x = .missing ↔ gap check_9618c25b6bd6_38 x :=
  missing_iff check_9618c25b6bd6_38 x
example : tests check_9618c25b6bd6_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十四条（节选）　市、区人民政府及其有关部门应当建立和完善城市公共服务体系，整合公共资源，创新和改进城市公共服务方式，完善城市公共服务功能，提高城市公共服务水平。
并列五项任务
-/
def check_9618c25b6bd6_44 : Rule := ⟨"市、区人民政府及其有关部门", "建立和完善城市公共服务体系", "整合公共资源", ["创新和改进城市公共服务方式", "完善城市公共服务功能", "提高城市公共服务水平"]⟩
theorem rule_9618c25b6bd6_44 (x : Record) :
    review check_9618c25b6bd6_44 x = .missing ↔ gap check_9618c25b6bd6_44 x :=
  missing_iff check_9618c25b6bd6_44 x
example : tests check_9618c25b6bd6_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第三条（节选）　市、县（区）人民政府应当加强对工业园区环境保护工作的领导，加大对工业园区环境保护的政策支持和资金投入，建立工业园区环境保护考核和责任追究制度。
并列三项任务
-/
def check_6c695ef1562d_3 : Rule := ⟨"市、县（区）人民政府", "加强对工业园区环境保护工作的领导", "加大对工业园区环境保护的政策支持和资金投入", ["建立工业园区环境保护考核和责任追究制度"]⟩
theorem rule_6c695ef1562d_3 (x : Record) :
    review check_6c695ef1562d_3 x = .missing ↔ gap check_6c695ef1562d_3 x :=
  missing_iff check_6c695ef1562d_3 x
example : tests check_6c695ef1562d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第七条（节选）　市、区（县）人民政府房产主管部门、街道办事处、镇（乡）人民政府应当组织开展房屋使用安全知识宣传，提高公众的安全使用房屋意识。
并列两项任务
-/
def check_b95c3b1f5bf4_7 : Rule := ⟨"市、区（县）人民政府房产主管部门、街道办事处、镇（乡）人民政府", "组织开展房屋使用安全知识宣传", "提高公众的安全使用房屋意识", []⟩
theorem rule_b95c3b1f5bf4_7 (x : Record) :
    review check_b95c3b1f5bf4_7 x = .missing ↔ gap check_b95c3b1f5bf4_7 x :=
  missing_iff check_b95c3b1f5bf4_7 x
example : tests check_b95c3b1f5bf4_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第十四条（节选）　市人民政府发展改革、科技、工业和信息化等部门应当推进人工智能、大数据、云计算、区块链、卫星网络等新技术基础设施建设，支持建设底层技术平台等基础平台，建立通用技术能力支撑体系。
并列三项任务
-/
def check_807617607413_14 : Rule := ⟨"市人民政府发展改革、科技、工业和信息化等部门", "推进人工智能、大数据、云计算、区块链、卫星网络等新技术基础设施建设", "支持建设底层技术平台等基础平台", ["建立通用技术能力支撑体系"]⟩
theorem rule_807617607413_14 (x : Record) :
    review check_807617607413_14 x = .missing ↔ gap check_807617607413_14 x :=
  missing_iff check_807617607413_14 x
example : tests check_807617607413_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第十九条（节选）　市人民政府工业和信息化、科技等主管部门应当统筹推动半导体和集成电路产业创新发展，支持半导体照明产业发展，推动拥有自主知识产权的硅衬底LED技术创新和产品推广应用，推动外延片芯片制造、器件封装测试等产业链延伸拓展，推进新一代半导体、电子显示器件、智能传感器等电子元器件产业发展，推动形成链条稳固、上下游配套、创新活跃的基础电子产业业态。
并列六项任务
-/
def check_807617607413_19 : Rule := ⟨"市人民政府工业和信息化、科技等主管部门", "统筹推动半导体和集成电路产业创新发展", "支持半导体照明产业发展", ["推动拥有自主知识产权的硅衬底LED技术创新和产品推广应用", "推动外延片芯片制造、器件封装测试等产业链延伸拓展", "推进新一代半导体、电子显示器件、智能传感器等电子元器件产业发展", "推动形成链条稳固、上下游配套、创新活跃的基础电子产业业态"]⟩
theorem rule_807617607413_19 (x : Record) :
    review check_807617607413_19 x = .missing ↔ gap check_807617607413_19 x :=
  missing_iff check_807617607413_19 x
example : tests check_807617607413_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第二十一条（节选）　市人民政府工业和信息化、科技等部门应当支持物联网产业发展，推进传感器、网络切片等物联网设施设备的研发和部署，推动农业生产、工业制造、生活服务、城市治理、生态保护等领域跨行业物联和示范应用，提升物联网建设应用、互联互通和数据共享水平。
并列四项任务
-/
def check_807617607413_21 : Rule := ⟨"市人民政府工业和信息化、科技等部门", "支持物联网产业发展", "推进传感器、网络切片等物联网设施设备的研发和部署", ["推动农业生产、工业制造、生活服务、城市治理、生态保护等领域跨行业物联和示范应用", "提升物联网建设应用、互联互通和数据共享水平"]⟩
theorem rule_807617607413_21 (x : Record) :
    review check_807617607413_21 x = .missing ↔ gap check_807617607413_21 x :=
  missing_iff check_807617607413_21 x
example : tests check_807617607413_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第二十六条（节选）　市人民政府住房和城乡建设、工业和信息化等部门应当促进智能建造与建筑工业化协同发展，推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用。
并列两项任务
-/
def check_807617607413_26 : Rule := ⟨"市人民政府住房和城乡建设、工业和信息化等部门", "促进智能建造与建筑工业化协同发展", "推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用", []⟩
theorem rule_807617607413_26 (x : Record) :
    review check_807617607413_26 x = .missing ↔ gap check_807617607413_26 x :=
  missing_iff check_807617607413_26 x
example : tests check_807617607413_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十一条（节选）　市人民政府卫生健康、医疗保障等部门应当推动医疗卫生机构数字化改造，推动医疗检查检验结果互联互通互认，培育发展互联网医院、互联网药店等新业态，支持数字技术在医学检验检测诊断、医疗器械制造、公共卫生事件防控等领域的应用，支持中医药科创城数字化建设。
并列五项任务
-/
def check_807617607413_31 : Rule := ⟨"市人民政府卫生健康、医疗保障等部门", "推动医疗卫生机构数字化改造", "推动医疗检查检验结果互联互通互认", ["培育发展互联网医院、互联网药店等新业态", "支持数字技术在医学检验检测诊断、医疗器械制造、公共卫生事件防控等领域的应用", "支持中医药科创城数字化建设"]⟩
theorem rule_807617607413_31 (x : Record) :
    review check_807617607413_31 x = .missing ↔ gap check_807617607413_31 x :=
  missing_iff check_807617607413_31 x
example : tests check_807617607413_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十四条（节选）　市、县（区）人民政府应当运用数字技术推进政府治理流程优化、模式创新和公共服务能力提升，推进市域治理体系和治理能力现代化。
并列两项任务
-/
def check_807617607413_34 : Rule := ⟨"市、县（区）人民政府", "运用数字技术推进政府治理流程优化、模式创新和公共服务能力提升", "推进市域治理体系和治理能力现代化", []⟩
theorem rule_807617607413_34 (x : Record) :
    review check_807617607413_34 x = .missing ↔ gap check_807617607413_34 x :=
  missing_iff check_807617607413_34 x
example : tests check_807617607413_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十六条（节选）　市人民政府相关部门应当推动政府一体化协同办公体系建设，推进机关事务管理、办公等数字化改造，提高政府运行效能。
并列三项任务
-/
def check_807617607413_36 : Rule := ⟨"市人民政府相关部门", "推动政府一体化协同办公体系建设", "推进机关事务管理、办公等数字化改造", ["提高政府运行效能"]⟩
theorem rule_807617607413_36 (x : Record) :
    review check_807617607413_36 x = .missing ↔ gap check_807617607413_36 x :=
  missing_iff check_807617607413_36 x
example : tests check_807617607413_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十七条（节选）　市、县（区）人民政府公安、自然资源和规划、生态环境、卫生健康、市场监督管理、应急管理等部门以及税务机关应当运用数字技术提升监管精准化水平，强化风险研判与预测预警，运用物联感知、掌上移动等新型监管方式，提升对新技术、新产业、新业态、新模式的监管能力。
并列四项任务
-/
def check_807617607413_37 : Rule := ⟨"市、县（区）人民政府公安、自然资源和规划、生态环境、卫生健康、市场监督管理、应急管理等部门以及税务机关", "运用数字技术提升监管精准化水平", "强化风险研判与预测预警", ["运用物联感知、掌上移动等新型监管方式", "提升对新技术、新产业、新业态、新模式的监管能力"]⟩
theorem rule_807617607413_37 (x : Record) :
    review check_807617607413_37 x = .missing ↔ gap check_807617607413_37 x :=
  missing_iff check_807617607413_37 x
example : tests check_807617607413_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十九条（节选）　市、县（区）人民政府应当加强数字技术在园区的融合应用，提升园区公共服务、物业管理、产业集聚、人才服务、创新协同等方面的智慧化服务水平，推动园区内企业数字化转型。
并列三项任务
-/
def check_807617607413_39 : Rule := ⟨"市、县（区）人民政府", "加强数字技术在园区的融合应用", "提升园区公共服务、物业管理、产业集聚、人才服务、创新协同等方面的智慧化服务水平", ["推动园区内企业数字化转型"]⟩
theorem rule_807617607413_39 (x : Record) :
    review check_807617607413_39 x = .missing ↔ gap check_807617607413_39 x :=
  missing_iff check_807617607413_39 x
example : tests check_807617607413_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十一条（节选）　市、县（区）人民政府民政、卫生健康等部门应当推动建设养老服务大数据平台，优化养老机构、医疗机构、社区服务机构等健康养老资源配置，提供全方位、智慧化、个性化的养老服务。
并列三项任务
-/
def check_807617607413_41 : Rule := ⟨"市、县（区）人民政府民政、卫生健康等部门", "推动建设养老服务大数据平台", "优化养老机构、医疗机构、社区服务机构等健康养老资源配置", ["提供全方位、智慧化、个性化的养老服务"]⟩
theorem rule_807617607413_41 (x : Record) :
    review check_807617607413_41 x = .missing ↔ gap check_807617607413_41 x :=
  missing_iff check_807617607413_41 x
example : tests check_807617607413_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第四十二条（节选）　市、县（区）人民政府应当加快数字乡村建设，推进乡村数字基础设施建设，推动乡村交通、能源、水利等传统基础设施数字化改造，加快移动通信网络普及应用，鼓励运用数字技术发展乡村产业、提供公共服务、管理集体资产，提升乡村治理水平。
并列六项任务
-/
def check_807617607413_42 : Rule := ⟨"市、县（区）人民政府", "加快数字乡村建设", "推进乡村数字基础设施建设", ["推动乡村交通、能源、水利等传统基础设施数字化改造", "加快移动通信网络普及应用", "鼓励运用数字技术发展乡村产业、提供公共服务、管理集体资产", "提升乡村治理水平"]⟩
theorem rule_807617607413_42 (x : Record) :
    review check_807617607413_42 x = .missing ↔ gap check_807617607413_42 x :=
  missing_iff check_807617607413_42 x
example : tests check_807617607413_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十四条（节选）　市、县（区）人民政府科技、工业和信息化、教育等部门应当推动数字技术创新，组织制定集成电路、微机电系统、新型显示技术、感知交互技术等关键技术目录，设立科技重大专项，支持产学研合作，推动技术突破和成果转化。
并列五项任务
-/
def check_807617607413_54 : Rule := ⟨"市、县（区）人民政府科技、工业和信息化、教育等部门", "推动数字技术创新", "组织制定集成电路、微机电系统、新型显示技术、感知交互技术等关键技术目录", ["设立科技重大专项", "支持产学研合作", "推动技术突破和成果转化"]⟩
theorem rule_807617607413_54 (x : Record) :
    review check_807617607413_54 x = .missing ↔ gap check_807617607413_54 x :=
  missing_iff check_807617607413_54 x
example : tests check_807617607413_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十五条（节选）　市、县（区）人民政府科技、工业和信息化、教育等部门应当建立数字技术资源共享机制，推动数字基础设施、大型科学仪器设施设备、科技文献、科技信息等各类资源开放共享。
并列两项任务
-/
def check_807617607413_55 : Rule := ⟨"市、县（区）人民政府科技、工业和信息化、教育等部门", "建立数字技术资源共享机制", "推动数字基础设施、大型科学仪器设施设备、科技文献、科技信息等各类资源开放共享", []⟩
theorem rule_807617607413_55 (x : Record) :
    review check_807617607413_55 x = .missing ↔ gap check_807617607413_55 x :=
  missing_iff check_807617607413_55 x
example : tests check_807617607413_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十八条（节选）　市、县（区）人民政府商务等部门应当推进数字经济重大项目招商引资，建立重点招商目录清单，运用产业链招商、资本招商等多种方式对重点产业补链延链强链关键项目实施精准招商。
并列三项任务
-/
def check_807617607413_58 : Rule := ⟨"市、县（区）人民政府商务等部门", "推进数字经济重大项目招商引资", "建立重点招商目录清单", ["运用产业链招商、资本招商等多种方式对重点产业补链延链强链关键项目实施精准招商"]⟩
theorem rule_807617607413_58 (x : Record) :
    review check_807617607413_58 x = .missing ↔ gap check_807617607413_58 x :=
  missing_iff check_807617607413_58 x
example : tests check_807617607413_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十二条（节选）　市、县（区）人民政府人力资源和社会保障等部门应当加强劳动用工服务指导，鼓励依托数字经济创造更多灵活就业机会，探索多点执业新模式，完善平台经济、共享经济等新业态从业人员劳动强度、薪酬待遇、保险保障等相关政策，保障数字经济产业从业人员的合法权益。
并列五项任务
-/
def check_807617607413_62 : Rule := ⟨"市、县（区）人民政府人力资源和社会保障等部门", "加强劳动用工服务指导", "鼓励依托数字经济创造更多灵活就业机会", ["探索多点执业新模式", "完善平台经济、共享经济等新业态从业人员劳动强度、薪酬待遇、保险保障等相关政策", "保障数字经济产业从业人员的合法权益"]⟩
theorem rule_807617607413_62 (x : Record) :
    review check_807617607413_62 x = .missing ↔ gap check_807617607413_62 x :=
  missing_iff check_807617607413_62 x
example : tests check_807617607413_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十三条（节选）　市、县（区）人民政府政务服务数据、工业和信息化、科技、人力资源和社会保障等部门以及税务机关应当推广应用数字技术，开展大数据分析与应用，推动惠企政策智能匹配、快速兑现。
并列三项任务
-/
def check_807617607413_63 : Rule := ⟨"市、县（区）人民政府政务服务数据、工业和信息化、科技、人力资源和社会保障等部门以及税务机关", "推广应用数字技术", "开展大数据分析与应用", ["推动惠企政策智能匹配、快速兑现"]⟩
theorem rule_807617607413_63 (x : Record) :
    review check_807617607413_63 x = .missing ↔ gap check_807617607413_63 x :=
  missing_iff check_807617607413_63 x
example : tests check_807617607413_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十条（节选）　市、县（区）人民政府应当组织建设大中型灌区续建配套和节水改造工程，完善小型灌区灌排设施，推广渠道防渗、管道输水、喷灌滴灌和节水耕作等技术，鼓励建设园区化、集约化、生态化的农业节水灌溉项目和设施，提高农业灌溉用水效率和保障率。
并列五项任务
-/
def check_05eb593f5e0d_20 : Rule := ⟨"市、县（区）人民政府", "组织建设大中型灌区续建配套和节水改造工程", "完善小型灌区灌排设施", ["推广渠道防渗、管道输水、喷灌滴灌和节水耕作等技术", "鼓励建设园区化、集约化、生态化的农业节水灌溉项目和设施", "提高农业灌溉用水效率和保障率"]⟩
theorem rule_05eb593f5e0d_20 (x : Record) :
    review check_05eb593f5e0d_20 x = .missing ↔ gap check_05eb593f5e0d_20 x :=
  missing_iff check_05eb593f5e0d_20 x
example : tests check_05eb593f5e0d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十一条（节选）　市、县（区）人民政府应当加强重要生态保护区、水源涵养区、江河源头区和湿地的保护，组织建设水系连通、河湖截污和水土流失治理等水系综合整治工程，推进水生态修复,建立水生态补偿机制。
并列三项任务
-/
def check_05eb593f5e0d_31 : Rule := ⟨"市、县（区）人民政府", "加强重要生态保护区、水源涵养区、江河源头区和湿地的保护", "组织建设水系连通、河湖截污和水土流失治理等水系综合整治工程", ["推进水生态修复,建立水生态补偿机制"]⟩
theorem rule_05eb593f5e0d_31 (x : Record) :
    review check_05eb593f5e0d_31 x = .missing ↔ gap check_05eb593f5e0d_31 x :=
  missing_iff check_05eb593f5e0d_31 x
example : tests check_05eb593f5e0d_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十三条（节选）　市、县（区）人民政府应当建立健全水资源管理投入机制，引导和鼓励社会资金投入，保障水资源节约、保护和管理工作经费，重点支持水资源管理系统建设、节水技术推广与应用、地下水超采区治理、水生态系统保护与修复、生态补偿等项目。
并列四项任务
-/
def check_05eb593f5e0d_33 : Rule := ⟨"市、县（区）人民政府", "建立健全水资源管理投入机制", "引导和鼓励社会资金投入", ["保障水资源节约、保护和管理工作经费", "重点支持水资源管理系统建设、节水技术推广与应用、地下水超采区治理、水生态系统保护与修复、生态补偿等项目"]⟩
theorem rule_05eb593f5e0d_33 (x : Record) :
    review check_05eb593f5e0d_33 x = .missing ↔ gap check_05eb593f5e0d_33 x :=
  missing_iff check_05eb593f5e0d_33 x
example : tests check_05eb593f5e0d_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十四条（节选）　市、县（区）人民政府应当建立饮用水污染预警制度，做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
并列两项任务
-/
def check_05eb593f5e0d_34 : Rule := ⟨"市、县（区）人民政府", "建立饮用水污染预警制度", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作", []⟩
theorem rule_05eb593f5e0d_34 (x : Record) :
    review check_05eb593f5e0d_34 x = .missing ↔ gap check_05eb593f5e0d_34 x :=
  missing_iff check_05eb593f5e0d_34 x
example : tests check_05eb593f5e0d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三条（节选）　市、县（区）人民政府应当加强对燃气工作的领导，建立工作协调机制，及时处理燃气管理工作中的重大事项。
并列三项任务
-/
def check_dfc427545f59_3 : Rule := ⟨"市、县（区）人民政府", "加强对燃气工作的领导", "建立工作协调机制", ["及时处理燃气管理工作中的重大事项"]⟩
theorem rule_dfc427545f59_3 (x : Record) :
    review check_dfc427545f59_3 x = .missing ↔ gap check_dfc427545f59_3 x :=
  missing_iff check_dfc427545f59_3 x
example : tests check_dfc427545f59_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十三条（节选）　市、县（区）人民政府应当组织开展城乡环境卫生综合治理，加强对宾馆、车站、农贸市场、餐饮店、公共厕所、垃圾中转站、废品收购站、垃圾处理场、市政管井、下水道等易孳生病媒生物重点场所的环境卫生治理。
并列两项任务
-/
def check_467c592e8ec3_13 : Rule := ⟨"市、县（区）人民政府", "组织开展城乡环境卫生综合治理", "加强对宾馆、车站、农贸市场、餐饮店、公共厕所、垃圾中转站、废品收购站、垃圾处理场、市政管井、下水道等易孳生病媒生物重点场所的环境卫生治理", []⟩
theorem rule_467c592e8ec3_13 (x : Record) :
    review check_467c592e8ec3_13 x = .missing ↔ gap check_467c592e8ec3_13 x :=
  missing_iff check_467c592e8ec3_13 x
example : tests check_467c592e8ec3_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十一条（节选）　市、县（区）人民政府体育主管部门应当健全全民健身公共服务体系，组织开展全民健身运动，完善健身场馆、健身步道、体育公园等体育场地设施，加强科学健身指导服务，提升全民健康水平。
并列五项任务
-/
def check_467c592e8ec3_21 : Rule := ⟨"市、县（区）人民政府体育主管部门", "健全全民健身公共服务体系", "组织开展全民健身运动", ["完善健身场馆、健身步道、体育公园等体育场地设施", "加强科学健身指导服务", "提升全民健康水平"]⟩
theorem rule_467c592e8ec3_21 (x : Record) :
    review check_467c592e8ec3_21 x = .missing ↔ gap check_467c592e8ec3_21 x :=
  missing_iff check_467c592e8ec3_21 x
example : tests check_467c592e8ec3_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强对控制吸烟工作的领导，保障控制吸烟工作的经费投入。
并列两项任务
-/
def check_467c592e8ec3_26 : Rule := ⟨"市、县（区）人民政府", "加强对控制吸烟工作的领导", "保障控制吸烟工作的经费投入", []⟩
theorem rule_467c592e8ec3_26 (x : Record) :
    review check_467c592e8ec3_26 x = .missing ↔ gap check_467c592e8ec3_26 x :=
  missing_iff check_467c592e8ec3_26 x
example : tests check_467c592e8ec3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十条（节选）　市、县（区）人民政府应当加强爱国卫生管理工作信息化建设，提高爱国卫生工作科学决策和精细化管理能力。
并列两项任务
-/
def check_467c592e8ec3_30 : Rule := ⟨"市、县（区）人民政府", "加强爱国卫生管理工作信息化建设", "提高爱国卫生工作科学决策和精细化管理能力", []⟩
theorem rule_467c592e8ec3_30 (x : Record) :
    review check_467c592e8ec3_30 x = .missing ↔ gap check_467c592e8ec3_30 x :=
  missing_iff check_467c592e8ec3_30 x
example : tests check_467c592e8ec3_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当组织开展电动自行车安全教育，普及电动自行车管理相关法律、法规知识。
并列两项任务
-/
def check_fc47150c1b83_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", "组织开展电动自行车安全教育", "普及电动自行车管理相关法律、法规知识", []⟩
theorem rule_fc47150c1b83_6 (x : Record) :
    review check_fc47150c1b83_6 x = .missing ↔ gap check_fc47150c1b83_6 x :=
  missing_iff check_fc47150c1b83_6 x
example : tests check_fc47150c1b83_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第三十四条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当加强电梯依附设施和土建质量、电梯选型配置、住宅专项维修资金使用的监督管理，指导和督促物业服务企业依法履行电梯安全管理职责。
并列两项任务
-/
def check_0b990ed5de5e_34 : Rule := ⟨"市、县（区）人民政府住房和城乡建设主管部门", "加强电梯依附设施和土建质量、电梯选型配置、住宅专项维修资金使用的监督管理", "指导和督促物业服务企业依法履行电梯安全管理职责", []⟩
theorem rule_0b990ed5de5e_34 (x : Record) :
    review check_0b990ed5de5e_34 x = .missing ↔ gap check_0b990ed5de5e_34 x :=
  missing_iff check_0b990ed5de5e_34 x
example : tests check_0b990ed5de5e_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第五条（节选）　市、县（区）人民政府应当制定职业教育发展规划并纳入国民经济和社会发展规划，加强对职业教育工作的领导和督导评估，加强对城镇新增劳动力、农村劳动力、外出务工人员、下岗失业人员及残疾人的职业教育工作。
并列三项任务
-/
def check_d4e08f31507b_5 : Rule := ⟨"市、县（区）人民政府", "制定职业教育发展规划并纳入国民经济和社会发展规划", "加强对职业教育工作的领导和督导评估", ["加强对城镇新增劳动力、农村劳动力、外出务工人员、下岗失业人员及残疾人的职业教育工作"]⟩
theorem rule_d4e08f31507b_5 (x : Record) :
    review check_d4e08f31507b_5 x = .missing ↔ gap check_d4e08f31507b_5 x :=
  missing_iff check_d4e08f31507b_5 x
example : tests check_d4e08f31507b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第八条（节选）　市人民政府有关部门、轨道交通经营单位应当开展轨道交通安全教育和宣传，提高社会公众安全意识。
并列两项任务
-/
def check_28c96519ed73_8 : Rule := ⟨"市人民政府有关部门、轨道交通经营单位", "开展轨道交通安全教育和宣传", "提高社会公众安全意识", []⟩
theorem rule_28c96519ed73_8 (x : Record) :
    review check_28c96519ed73_8 x = .missing ↔ gap check_28c96519ed73_8 x :=
  missing_iff check_28c96519ed73_8 x
example : tests check_28c96519ed73_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第四条（节选）　市、县（区）人民政府应当统筹、协调本行政区域内饮用水水源保护工作，建立健全饮用水水源保护协调和重大事项会商机制。
并列两项任务
-/
def check_acf80030145a_4 : Rule := ⟨"市、县（区）人民政府", "统筹、协调本行政区域内饮用水水源保护工作", "建立健全饮用水水源保护协调和重大事项会商机制", []⟩
theorem rule_acf80030145a_4 (x : Record) :
    review check_acf80030145a_4 x = .missing ↔ gap check_acf80030145a_4 x :=
  missing_iff check_acf80030145a_4 x
example : tests check_acf80030145a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十一条（节选）　市、县（区）人民政府生态环境、水行政、公安等有关部门应当建设智慧化在线联网监督管理平台，运用数字技术提升监督管理精准化水平，强化风险研判与预测预警，运用物联感知、掌上移动等新型方式，加强饮用水水源水质监测和饮用水水源保护区监督管理。
并列五项任务
-/
def check_acf80030145a_31 : Rule := ⟨"市、县（区）人民政府生态环境、水行政、公安等有关部门", "建设智慧化在线联网监督管理平台", "运用数字技术提升监督管理精准化水平", ["强化风险研判与预测预警", "运用物联感知、掌上移动等新型方式", "加强饮用水水源水质监测和饮用水水源保护区监督管理"]⟩
theorem rule_acf80030145a_31 (x : Record) :
    review check_acf80030145a_31 x = .missing ↔ gap check_acf80030145a_31 x :=
  missing_iff check_acf80030145a_31 x
example : tests check_acf80030145a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十五条（节选）　市、县（区）人民政府应当组织编制饮用水安全突发事件应急预案，配备应急救援设施设备和应急物资，建立专业应急救援队伍，定期开展应急演练。
并列四项任务
-/
def check_acf80030145a_35 : Rule := ⟨"市、县（区）人民政府", "组织编制饮用水安全突发事件应急预案", "配备应急救援设施设备和应急物资", ["建立专业应急救援队伍", "定期开展应急演练"]⟩
theorem rule_acf80030145a_35 (x : Record) :
    review check_acf80030145a_35 x = .missing ↔ gap check_acf80030145a_35 x :=
  missing_iff check_acf80030145a_35 x
example : tests check_acf80030145a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
