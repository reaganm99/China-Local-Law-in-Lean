import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十五条（节选）　自治区人民政府应当组织有关部门对投资促进工作开展情况和投资投诉举报突出的问题、领域开展专项督查，及时作出督查结论。
同一义务下的连续要求记录
-/
def check_589507efeda6_45 : Rule :=
  ⟨"自治区人民政府", ["组织有关部门对投资促进工作开展情况和投资投诉举报突出的问题、领域开展专项督查", "及时作出督查结论"]⟩
theorem rule_589507efeda6_45 (e : Evidence) :
    complete check_589507efeda6_45 e = true ↔ e.sameCase = true ∧ e.context check_589507efeda6_45.subject = .yes ∧
      (∃ a ∈ check_589507efeda6_45.actions, documented check_589507efeda6_45 e a = true) ∧
      ∀ a ∈ check_589507efeda6_45.actions, e.applicable a = .no ∨ documented check_589507efeda6_45 e a = true :=
  complete_iff check_589507efeda6_45 e
set_option maxRecDepth 4096 in
example : tests check_589507efeda6_45 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第三条（节选）　抗旱工作应当坚持以人为本、预防为主、防抗结合和因地制宜、统筹兼顾、局部利益服从全局利益的原则，优先保障城乡居民生活用水，合理安排生产、生态用水。
同一义务下的连续要求记录
-/
def check_3c0ff846b905_3 : Rule :=
  ⟨"抗旱工作", ["坚持以人为本、预防为主、防抗结合和因地制宜、统筹兼顾、局部利益服从全局利益的原则", "优先保障城乡居民生活用水", "合理安排生产、生态用水"]⟩
theorem rule_3c0ff846b905_3 (e : Evidence) :
    complete check_3c0ff846b905_3 e = true ↔ e.sameCase = true ∧ e.context check_3c0ff846b905_3.subject = .yes ∧
      (∃ a ∈ check_3c0ff846b905_3.actions, documented check_3c0ff846b905_3 e a = true) ∧
      ∀ a ∈ check_3c0ff846b905_3.actions, e.applicable a = .no ∨ documented check_3c0ff846b905_3 e a = true :=
  complete_iff check_3c0ff846b905_3 e
set_option maxRecDepth 4096 in
example : tests check_3c0ff846b905_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十六条（节选）　餐饮、住宿等服务提供者应当按照服务质量标准提供服务，保障食品及其他用品安全、卫生。
同一义务下的连续要求记录
-/
def check_641e3d33b94c_26 : Rule :=
  ⟨"餐饮、住宿等服务提供者", ["按照服务质量标准提供服务", "保障食品及其他用品安全、卫生"]⟩
theorem rule_641e3d33b94c_26 (e : Evidence) :
    complete check_641e3d33b94c_26 e = true ↔ e.sameCase = true ∧ e.context check_641e3d33b94c_26.subject = .yes ∧
      (∃ a ∈ check_641e3d33b94c_26.actions, documented check_641e3d33b94c_26 e a = true) ∧
      ∀ a ∈ check_641e3d33b94c_26.actions, e.applicable a = .no ∨ documented check_641e3d33b94c_26 e a = true :=
  complete_iff check_641e3d33b94c_26 e
set_option maxRecDepth 4096 in
example : tests check_641e3d33b94c_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第六条（节选）　各级人民政府及其有关部门、新闻媒体应当开展文明旅游宣传教育，引导旅游者、旅游经营者及其从业人员和旅游地居民增强保护生态环境的意识，倡导和鼓励健康、文明、环保的旅游方式。
同一义务下的连续要求记录
-/
def check_568236a136d9_6 : Rule :=
  ⟨"各级人民政府及其有关部门、新闻媒体", ["开展文明旅游宣传教育", "引导旅游者、旅游经营者及其从业人员和旅游地居民增强保护生态环境的意识", "倡导和鼓励健康、文明、环保的旅游方式"]⟩
theorem rule_568236a136d9_6 (e : Evidence) :
    complete check_568236a136d9_6 e = true ↔ e.sameCase = true ∧ e.context check_568236a136d9_6.subject = .yes ∧
      (∃ a ∈ check_568236a136d9_6.actions, documented check_568236a136d9_6 e a = true) ∧
      ∀ a ∈ check_568236a136d9_6.actions, e.applicable a = .no ∨ documented check_568236a136d9_6 e a = true :=
  complete_iff check_568236a136d9_6 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十一条（节选）　自治区人民政府以及旅游资源丰富的设区的市和县级人民政府应当按照国民经济和社会发展规划的要求，组织编制本行政区域的旅游发展规划。
同一义务下的连续要求记录
-/
def check_568236a136d9_21 : Rule :=
  ⟨"自治区人民政府以及旅游资源丰富的设区的市和县级人民政府", ["按照国民经济和社会发展规划的要求", "组织编制本行政区域的旅游发展规划"]⟩
theorem rule_568236a136d9_21 (e : Evidence) :
    complete check_568236a136d9_21 e = true ↔ e.sameCase = true ∧ e.context check_568236a136d9_21.subject = .yes ∧
      (∃ a ∈ check_568236a136d9_21.actions, documented check_568236a136d9_21 e a = true) ∧
      ∀ a ∈ check_568236a136d9_21.actions, e.applicable a = .no ∨ documented check_568236a136d9_21 e a = true :=
  complete_iff check_568236a136d9_21 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十四条（节选）　旅行社应当依法保障导游人员的劳动报酬和社会保险权益，鼓励建立依据导游的职业技能、专业素质、旅游者评价、从业贡献为主要测评内容的导游绩效奖励制度。
同一义务下的连续要求记录
-/
def check_568236a136d9_44 : Rule :=
  ⟨"旅行社", ["依法保障导游人员的劳动报酬和社会保险权益", "鼓励建立依据导游的职业技能、专业素质、旅游者评价、从业贡献为主要测评内容的导游绩效奖励制度"]⟩
theorem rule_568236a136d9_44 (e : Evidence) :
    complete check_568236a136d9_44 e = true ↔ e.sameCase = true ∧ e.context check_568236a136d9_44.subject = .yes ∧
      (∃ a ∈ check_568236a136d9_44.actions, documented check_568236a136d9_44 e a = true) ∧
      ∀ a ∈ check_568236a136d9_44.actions, e.applicable a = .no ∨ documented check_568236a136d9_44 e a = true :=
  complete_iff check_568236a136d9_44 e
set_option maxRecDepth 4096 in
example : tests check_568236a136d9_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第五条（节选）　档案馆应当挖掘、总结和提炼档案资源中的历史智慧、历史经验、历史启示，发挥档案资政参考作用。
同一义务下的连续要求记录
-/
def check_067042761f6a_5 : Rule :=
  ⟨"档案馆", ["挖掘、总结和提炼档案资源中的历史智慧、历史经验、历史启示", "发挥档案资政参考作用"]⟩
theorem rule_067042761f6a_5 (e : Evidence) :
    complete check_067042761f6a_5 e = true ↔ e.sameCase = true ∧ e.context check_067042761f6a_5.subject = .yes ∧
      (∃ a ∈ check_067042761f6a_5.actions, documented check_067042761f6a_5 e a = true) ∧
      ∀ a ∈ check_067042761f6a_5.actions, e.applicable a = .no ∨ documented check_067042761f6a_5 e a = true :=
  complete_iff check_067042761f6a_5 e
set_option maxRecDepth 4096 in
example : tests check_067042761f6a_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十一条（节选）　公墓墓区应当整洁肃穆，实行公墓园林化建设。
同一义务下的连续要求记录
-/
def check_357a4e09601b_21 : Rule :=
  ⟨"公墓墓区", ["整洁肃穆", "实行公墓园林化建设"]⟩
theorem rule_357a4e09601b_21 (e : Evidence) :
    complete check_357a4e09601b_21 e = true ↔ e.sameCase = true ∧ e.context check_357a4e09601b_21.subject = .yes ∧
      (∃ a ∈ check_357a4e09601b_21.actions, documented check_357a4e09601b_21 e a = true) ∧
      ∀ a ∈ check_357a4e09601b_21.actions, e.applicable a = .no ∨ documented check_357a4e09601b_21 e a = true :=
  complete_iff check_357a4e09601b_21 e
set_option maxRecDepth 4096 in
example : tests check_357a4e09601b_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十条（节选）　施工图设计文件应当包括民用建筑节能设计说明和节能计算书，并明确材料、构件、设备的技术指标要求和节能措施、构造等内容。
同一义务下的连续要求记录
-/
def check_bc71b5b9cbe7_10 : Rule :=
  ⟨"施工图设计文件", ["包括民用建筑节能设计说明和节能计算书", "并明确材料、构件、设备的技术指标要求和节能措施、构造等内容"]⟩
theorem rule_bc71b5b9cbe7_10 (e : Evidence) :
    complete check_bc71b5b9cbe7_10 e = true ↔ e.sameCase = true ∧ e.context check_bc71b5b9cbe7_10.subject = .yes ∧
      (∃ a ∈ check_bc71b5b9cbe7_10.actions, documented check_bc71b5b9cbe7_10 e a = true) ∧
      ∀ a ∈ check_bc71b5b9cbe7_10.actions, e.applicable a = .no ∨ documented check_bc71b5b9cbe7_10 e a = true :=
  complete_iff check_bc71b5b9cbe7_10 e
set_option maxRecDepth 4096 in
example : tests check_bc71b5b9cbe7_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第二十条（节选）　县级以上人民政府应当制定激励政策，推动社会资金参与既有建筑的节能改造和提供民用建筑节能服务。
同一义务下的连续要求记录
-/
def check_bc71b5b9cbe7_20 : Rule :=
  ⟨"县级以上人民政府", ["制定激励政策", "推动社会资金参与既有建筑的节能改造和提供民用建筑节能服务"]⟩
theorem rule_bc71b5b9cbe7_20 (e : Evidence) :
    complete check_bc71b5b9cbe7_20 e = true ↔ e.sameCase = true ∧ e.context check_bc71b5b9cbe7_20.subject = .yes ∧
      (∃ a ∈ check_bc71b5b9cbe7_20.actions, documented check_bc71b5b9cbe7_20 e a = true) ∧
      ∀ a ∈ check_bc71b5b9cbe7_20.actions, e.applicable a = .no ∨ documented check_bc71b5b9cbe7_20 e a = true :=
  complete_iff check_bc71b5b9cbe7_20 e
set_option maxRecDepth 4096 in
example : tests check_bc71b5b9cbe7_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第七条（节选）　新建、续建、改建、扩建、加固水利工程应当符合流域综合规划、防洪规划、生态保护规划以及其他相关规划的要求，遵守基本建设程序和工程建设的有关规定。
同一义务下的连续要求记录
-/
def check_2a70b631d5a6_7 : Rule :=
  ⟨"新建、续建、改建、扩建、加固水利工程", ["符合流域综合规划、防洪规划、生态保护规划以及其他相关规划的要求", "遵守基本建设程序和工程建设的有关规定"]⟩
theorem rule_2a70b631d5a6_7 (e : Evidence) :
    complete check_2a70b631d5a6_7 e = true ↔ e.sameCase = true ∧ e.context check_2a70b631d5a6_7.subject = .yes ∧
      (∃ a ∈ check_2a70b631d5a6_7.actions, documented check_2a70b631d5a6_7 e a = true) ∧
      ∀ a ∈ check_2a70b631d5a6_7.actions, e.applicable a = .no ∨ documented check_2a70b631d5a6_7 e a = true :=
  complete_iff check_2a70b631d5a6_7 e
set_option maxRecDepth 4096 in
example : tests check_2a70b631d5a6_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十六条（节选）　水能资源开发利用项目建设应当符合法律、法规的规定和行业技术标准，保证工程质量与安全。
同一义务下的连续要求记录
-/
def check_dcc5af0d7460_16 : Rule :=
  ⟨"水能资源开发利用项目建设", ["符合法律、法规的规定和行业技术标准", "保证工程质量与安全"]⟩
theorem rule_dcc5af0d7460_16 (e : Evidence) :
    complete check_dcc5af0d7460_16 e = true ↔ e.sameCase = true ∧ e.context check_dcc5af0d7460_16.subject = .yes ∧
      (∃ a ∈ check_dcc5af0d7460_16.actions, documented check_dcc5af0d7460_16 e a = true) ∧
      ∀ a ∈ check_dcc5af0d7460_16.actions, e.applicable a = .no ∨ documented check_dcc5af0d7460_16 e a = true :=
  complete_iff check_dcc5af0d7460_16 e
set_option maxRecDepth 4096 in
example : tests check_dcc5af0d7460_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十四条（节选）　水能资源开发利用项目业主应当严格按照已批复的项目环境影响评价文件的要求，采取环境保护等措施，保护植被，防止水土流失和水体污染，保护生态环境。
同一义务下的连续要求记录
-/
def check_dcc5af0d7460_24 : Rule :=
  ⟨"水能资源开发利用项目业主", ["严格按照已批复的项目环境影响评价文件的要求", "采取环境保护等措施", "保护植被", "防止水土流失和水体污染", "保护生态环境"]⟩
theorem rule_dcc5af0d7460_24 (e : Evidence) :
    complete check_dcc5af0d7460_24 e = true ↔ e.sameCase = true ∧ e.context check_dcc5af0d7460_24.subject = .yes ∧
      (∃ a ∈ check_dcc5af0d7460_24.actions, documented check_dcc5af0d7460_24 e a = true) ∧
      ∀ a ∈ check_dcc5af0d7460_24.actions, e.applicable a = .no ∨ documented check_dcc5af0d7460_24 e a = true :=
  complete_iff check_dcc5af0d7460_24 e
set_option maxRecDepth 4096 in
example : tests check_dcc5af0d7460_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第七条（节选）　县级以上人民政府交通运输主管部门和负责水路运输管理的部门应当加强对旅游客运船舶的管理，建立健全旅游客运船舶航线的流量调节机制，按照国家规定对精品旅游线路实施新增运力许可控制,保障旅游客运安全。
同一义务下的连续要求记录
-/
def check_df6a4cf76645_7 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和负责水路运输管理的部门", ["加强对旅游客运船舶的管理", "建立健全旅游客运船舶航线的流量调节机制", "按照国家规定对精品旅游线路实施新增运力许可控制,保障旅游客运安全"]⟩
theorem rule_df6a4cf76645_7 (e : Evidence) :
    complete check_df6a4cf76645_7 e = true ↔ e.sameCase = true ∧ e.context check_df6a4cf76645_7.subject = .yes ∧
      (∃ a ∈ check_df6a4cf76645_7.actions, documented check_df6a4cf76645_7 e a = true) ∧
      ∀ a ∈ check_df6a4cf76645_7.actions, e.applicable a = .no ∨ documented check_df6a4cf76645_7 e a = true :=
  complete_iff check_df6a4cf76645_7 e
set_option maxRecDepth 4096 in
example : tests check_df6a4cf76645_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三条（节选）　法治宣传教育应当坚持中国共产党的全面领导、坚持以人民为中心、坚持服务大局，遵循统一规划与分类实施、普及教育与重点教育、经常教育与集中教育、法治宣传与法治实践、法治教育与道德教育相结合的原则，增强法治宣传教育的针对性和实效性。
同一义务下的连续要求记录
-/
def check_577d70d66d58_3 : Rule :=
  ⟨"法治宣传教育", ["坚持中国共产党的全面领导、坚持以人民为中心、坚持服务大局", "遵循统一规划与分类实施、普及教育与重点教育、经常教育与集中教育、法治宣传与法治实践、法治教育与道德教育相结合的原则", "增强法治宣传教育的针对性和实效性"]⟩
theorem rule_577d70d66d58_3 (e : Evidence) :
    complete check_577d70d66d58_3 e = true ↔ e.sameCase = true ∧ e.context check_577d70d66d58_3.subject = .yes ∧
      (∃ a ∈ check_577d70d66d58_3.actions, documented check_577d70d66d58_3 e a = true) ∧
      ∀ a ∈ check_577d70d66d58_3.actions, e.applicable a = .no ∨ documented check_577d70d66d58_3 e a = true :=
  complete_iff check_577d70d66d58_3 e
set_option maxRecDepth 4096 in
example : tests check_577d70d66d58_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第二十二条（节选）　企业应当深化依法治企，落实经营管理人员学法用法制度。
同一义务下的连续要求记录
-/
def check_577d70d66d58_22 : Rule :=
  ⟨"企业", ["深化依法治企", "落实经营管理人员学法用法制度"]⟩
theorem rule_577d70d66d58_22 (e : Evidence) :
    complete check_577d70d66d58_22 e = true ↔ e.sameCase = true ∧ e.context check_577d70d66d58_22.subject = .yes ∧
      (∃ a ∈ check_577d70d66d58_22.actions, documented check_577d70d66d58_22 e a = true) ∧
      ∀ a ∈ check_577d70d66d58_22.actions, e.applicable a = .no ∨ documented check_577d70d66d58_22 e a = true :=
  complete_iff check_577d70d66d58_22 e
set_option maxRecDepth 4096 in
example : tests check_577d70d66d58_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十五条（节选）　公共活动场所的管理者应当配合，为法治宣传教育提供便利。
同一义务下的连续要求记录
-/
def check_577d70d66d58_35 : Rule :=
  ⟨"公共活动场所的管理者", ["配合", "为法治宣传教育提供便利"]⟩
theorem rule_577d70d66d58_35 (e : Evidence) :
    complete check_577d70d66d58_35 e = true ↔ e.sameCase = true ∧ e.context check_577d70d66d58_35.subject = .yes ∧
      (∃ a ∈ check_577d70d66d58_35.actions, documented check_577d70d66d58_35 e a = true) ∧
      ∀ a ∈ check_577d70d66d58_35.actions, e.applicable a = .no ∨ documented check_577d70d66d58_35 e a = true :=
  complete_iff check_577d70d66d58_35 e
set_option maxRecDepth 4096 in
example : tests check_577d70d66d58_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十九条（节选）　自治区及设区的市应当选聘优秀法律人才组成普法讲师团，组织开展专题法治宣讲活动。
同一义务下的连续要求记录
-/
def check_577d70d66d58_39 : Rule :=
  ⟨"自治区及设区的市", ["选聘优秀法律人才组成普法讲师团", "组织开展专题法治宣讲活动"]⟩
theorem rule_577d70d66d58_39 (e : Evidence) :
    complete check_577d70d66d58_39 e = true ↔ e.sameCase = true ∧ e.context check_577d70d66d58_39.subject = .yes ∧
      (∃ a ∈ check_577d70d66d58_39.actions, documented check_577d70d66d58_39 e a = true) ∧
      ∀ a ∈ check_577d70d66d58_39.actions, e.applicable a = .no ∨ documented check_577d70d66d58_39 e a = true :=
  complete_iff check_577d70d66d58_39 e
set_option maxRecDepth 4096 in
example : tests check_577d70d66d58_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十七条（节选）　承担海上搜寻救助职责的单位应当对海上搜寻救助设施、设备进行定期维护，保持良好的技术状态。
同一义务下的连续要求记录
-/
def check_2042e8c3318b_27 : Rule :=
  ⟨"承担海上搜寻救助职责的单位", ["对海上搜寻救助设施、设备进行定期维护", "保持良好的技术状态"]⟩
theorem rule_2042e8c3318b_27 (e : Evidence) :
    complete check_2042e8c3318b_27 e = true ↔ e.sameCase = true ∧ e.context check_2042e8c3318b_27.subject = .yes ∧
      (∃ a ∈ check_2042e8c3318b_27.actions, documented check_2042e8c3318b_27 e a = true) ∧
      ∀ a ∈ check_2042e8c3318b_27.actions, e.applicable a = .no ∨ documented check_2042e8c3318b_27 e a = true :=
  complete_iff check_2042e8c3318b_27 e
set_option maxRecDepth 4096 in
example : tests check_2042e8c3318b_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第八条（节选）　编制海洋功能区划应当符合国家有关海洋功能区划编制的技术规范，并组织相关专家论证。
同一义务下的连续要求记录
-/
def check_ed6d36e39005_8 : Rule :=
  ⟨"编制海洋功能区划", ["符合国家有关海洋功能区划编制的技术规范", "并组织相关专家论证"]⟩
theorem rule_ed6d36e39005_8 (e : Evidence) :
    complete check_ed6d36e39005_8 e = true ↔ e.sameCase = true ∧ e.context check_ed6d36e39005_8.subject = .yes ∧
      (∃ a ∈ check_ed6d36e39005_8.actions, documented check_ed6d36e39005_8 e a = true) ∧
      ∀ a ∈ check_ed6d36e39005_8.actions, e.applicable a = .no ∨ documented check_ed6d36e39005_8 e a = true :=
  complete_iff check_ed6d36e39005_8 e
set_option maxRecDepth 4096 in
example : tests check_ed6d36e39005_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十五条（节选）　网络交易平台提供者应当依法审查、登记经营者的真实身份、地址和联系方式等信息，并在经营者从事经营活动的主页面的醒目位置予以公开。
同一义务下的连续要求记录
-/
def check_806d2f66e240_15 : Rule :=
  ⟨"网络交易平台提供者", ["依法审查、登记经营者的真实身份、地址和联系方式等信息", "并在经营者从事经营活动的主页面的醒目位置予以公开"]⟩
theorem rule_806d2f66e240_15 (e : Evidence) :
    complete check_806d2f66e240_15 e = true ↔ e.sameCase = true ∧ e.context check_806d2f66e240_15.subject = .yes ∧
      (∃ a ∈ check_806d2f66e240_15.actions, documented check_806d2f66e240_15 e a = true) ∧
      ∀ a ∈ check_806d2f66e240_15.actions, e.applicable a = .no ∨ documented check_806d2f66e240_15 e a = true :=
  complete_iff check_806d2f66e240_15 e
set_option maxRecDepth 4096 in
example : tests check_806d2f66e240_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十条（节选）　渔港范围内的土地、水面利用和各项建设必须符合渔港总体规划，服从规划管理。
同一义务下的连续要求记录
-/
def check_ea0fab5e7bb2_10 : Rule :=
  ⟨"渔港范围内的土地、水面利用和各项建设", ["符合渔港总体规划", "服从规划管理"]⟩
theorem rule_ea0fab5e7bb2_10 (e : Evidence) :
    complete check_ea0fab5e7bb2_10 e = true ↔ e.sameCase = true ∧ e.context check_ea0fab5e7bb2_10.subject = .yes ∧
      (∃ a ∈ check_ea0fab5e7bb2_10.actions, documented check_ea0fab5e7bb2_10 e a = true) ∧
      ∀ a ∈ check_ea0fab5e7bb2_10.actions, e.applicable a = .no ∨ documented check_ea0fab5e7bb2_10 e a = true :=
  complete_iff check_ea0fab5e7bb2_10 e
set_option maxRecDepth 4096 in
example : tests check_ea0fab5e7bb2_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十一条（节选）　港口勘察、设计、施工、监理、重要设备和材料采购应当遵循国家规定的港口建设程序，符合国家有关标准和技术规范，并依法办理相关审批手续。
同一义务下的连续要求记录
-/
def check_e68db408a5d3_21 : Rule :=
  ⟨"港口勘察、设计、施工、监理、重要设备和材料采购", ["遵循国家规定的港口建设程序", "符合国家有关标准和技术规范", "并依法办理相关审批手续"]⟩
theorem rule_e68db408a5d3_21 (e : Evidence) :
    complete check_e68db408a5d3_21 e = true ↔ e.sameCase = true ∧ e.context check_e68db408a5d3_21.subject = .yes ∧
      (∃ a ∈ check_e68db408a5d3_21.actions, documented check_e68db408a5d3_21 e a = true) ∧
      ∀ a ∈ check_e68db408a5d3_21.actions, e.applicable a = .no ∨ documented check_e68db408a5d3_21 e a = true :=
  complete_iff check_e68db408a5d3_21 e
set_option maxRecDepth 4096 in
example : tests check_e68db408a5d3_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十一条（节选）　漓江流域各级机关、企业事业单位、社会团体、学校、广播电视等新闻媒体应当采取多种形式，开展漓江流域生态环境保护的宣传，增强全民保护意识。
同一义务下的连续要求记录
-/
def check_7f50d9566151_11 : Rule :=
  ⟨"漓江流域各级机关、企业事业单位、社会团体、学校、广播电视等新闻媒体", ["采取多种形式", "开展漓江流域生态环境保护的宣传", "增强全民保护意识"]⟩
theorem rule_7f50d9566151_11 (e : Evidence) :
    complete check_7f50d9566151_11 e = true ↔ e.sameCase = true ∧ e.context check_7f50d9566151_11.subject = .yes ∧
      (∃ a ∈ check_7f50d9566151_11.actions, documented check_7f50d9566151_11 e a = true) ∧
      ∀ a ∈ check_7f50d9566151_11.actions, e.applicable a = .no ∨ documented check_7f50d9566151_11 e a = true :=
  complete_iff check_7f50d9566151_11 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十二条（节选）　石山景点的开发应当符合规划，维护自然山体的完整性。
同一义务下的连续要求记录
-/
def check_7f50d9566151_42 : Rule :=
  ⟨"石山景点的开发", ["符合规划", "维护自然山体的完整性"]⟩
theorem rule_7f50d9566151_42 (e : Evidence) :
    complete check_7f50d9566151_42 e = true ↔ e.sameCase = true ∧ e.context check_7f50d9566151_42.subject = .yes ∧
      (∃ a ∈ check_7f50d9566151_42.actions, documented check_7f50d9566151_42 e a = true) ∧
      ∀ a ∈ check_7f50d9566151_42.actions, e.applicable a = .no ∨ documented check_7f50d9566151_42 e a = true :=
  complete_iff check_7f50d9566151_42 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十一条（节选）　自治区人民政府有关部门应当按照各自职责，依法对漓江流域生态环境保护工作进行指导、监督和检查。
同一义务下的连续要求记录
-/
def check_7f50d9566151_61 : Rule :=
  ⟨"自治区人民政府有关部门", ["按照各自职责", "依法对漓江流域生态环境保护工作进行指导、监督和检查"]⟩
theorem rule_7f50d9566151_61 (e : Evidence) :
    complete check_7f50d9566151_61 e = true ↔ e.sameCase = true ∧ e.context check_7f50d9566151_61.subject = .yes ∧
      (∃ a ∈ check_7f50d9566151_61.actions, documented check_7f50d9566151_61 e a = true) ∧
      ∀ a ∈ check_7f50d9566151_61.actions, e.applicable a = .no ∨ documented check_7f50d9566151_61 e a = true :=
  complete_iff check_7f50d9566151_61 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_61 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十四条（节选）　检查人员应当忠于职守、秉公执法、清正廉洁、文明服务，并依法接受监督。
同一义务下的连续要求记录
-/
def check_7f50d9566151_64 : Rule :=
  ⟨"检查人员", ["忠于职守、秉公执法、清正廉洁、文明服务", "并依法接受监督"]⟩
theorem rule_7f50d9566151_64 (e : Evidence) :
    complete check_7f50d9566151_64 e = true ↔ e.sameCase = true ∧ e.context check_7f50d9566151_64.subject = .yes ∧
      (∃ a ∈ check_7f50d9566151_64.actions, documented check_7f50d9566151_64 e a = true) ∧
      ∀ a ∈ check_7f50d9566151_64.actions, e.applicable a = .no ∨ documented check_7f50d9566151_64 e a = true :=
  complete_iff check_7f50d9566151_64 e
set_option maxRecDepth 4096 in
example : tests check_7f50d9566151_64 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十四条（节选）　工业园区应当配套建设污水处理、固体废弃物收集转运等防治污染设施，并保障其正常运行。
同一义务下的连续要求记录
-/
def check_bb557d6e4999_24 : Rule :=
  ⟨"工业园区", ["配套建设污水处理、固体废弃物收集转运等防治污染设施", "并保障其正常运行"]⟩
theorem rule_bb557d6e4999_24 (e : Evidence) :
    complete check_bb557d6e4999_24 e = true ↔ e.sameCase = true ∧ e.context check_bb557d6e4999_24.subject = .yes ∧
      (∃ a ∈ check_bb557d6e4999_24.actions, documented check_bb557d6e4999_24 e a = true) ∧
      ∀ a ∈ check_bb557d6e4999_24.actions, e.applicable a = .no ∨ documented check_bb557d6e4999_24 e a = true :=
  complete_iff check_bb557d6e4999_24 e
set_option maxRecDepth 4096 in
example : tests check_bb557d6e4999_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第二十五条（节选）　油码头、加油加气站、储油储气库（区）和使用油罐车、气罐车等运输易挥发物质的单位应当按照国家有关规定安装油气回收装置，并保持正常使用。
同一义务下的连续要求记录
-/
def check_bb557d6e4999_25 : Rule :=
  ⟨"油码头、加油加气站、储油储气库（区）和使用油罐车、气罐车等运输易挥发物质的单位", ["按照国家有关规定安装油气回收装置", "并保持正常使用"]⟩
theorem rule_bb557d6e4999_25 (e : Evidence) :
    complete check_bb557d6e4999_25 e = true ↔ e.sameCase = true ∧ e.context check_bb557d6e4999_25.subject = .yes ∧
      (∃ a ∈ check_bb557d6e4999_25.actions, documented check_bb557d6e4999_25 e a = true) ∧
      ∀ a ∈ check_bb557d6e4999_25.actions, e.applicable a = .no ∨ documented check_bb557d6e4999_25 e a = true :=
  complete_iff check_bb557d6e4999_25 e
set_option maxRecDepth 4096 in
example : tests check_bb557d6e4999_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当依法申请领取排污许可证，按照排污许可证规定的污染物排放总量控制指标、浓度、方式等排放污染物。
同一义务下的连续要求记录
-/
def check_bb557d6e4999_40 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者", ["依法申请领取排污许可证", "按照排污许可证规定的污染物排放总量控制指标、浓度、方式等排放污染物"]⟩
theorem rule_bb557d6e4999_40 (e : Evidence) :
    complete check_bb557d6e4999_40 e = true ↔ e.sameCase = true ∧ e.context check_bb557d6e4999_40.subject = .yes ∧
      (∃ a ∈ check_bb557d6e4999_40.actions, documented check_bb557d6e4999_40 e a = true) ∧
      ∀ a ∈ check_bb557d6e4999_40.actions, e.applicable a = .no ∨ documented check_bb557d6e4999_40 e a = true :=
  complete_iff check_bb557d6e4999_40 e
set_option maxRecDepth 4096 in
example : tests check_bb557d6e4999_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第五条（节选）　电梯设计、制造、安装、改造、修理、使用管理、维护保养单位应当履行电梯安全主体责任，建立健全电梯安全责任制度，加强电梯安全管理，确保电梯设计、制造、安装、改造、修理、使用、维护保养的安全。
同一义务下的连续要求记录
-/
def check_aa9480b84d91_5 : Rule :=
  ⟨"电梯设计、制造、安装、改造、修理、使用管理、维护保养单位", ["履行电梯安全主体责任", "建立健全电梯安全责任制度", "加强电梯安全管理", "确保电梯设计、制造、安装、改造、修理、使用、维护保养的安全"]⟩
theorem rule_aa9480b84d91_5 (e : Evidence) :
    complete check_aa9480b84d91_5 e = true ↔ e.sameCase = true ∧ e.context check_aa9480b84d91_5.subject = .yes ∧
      (∃ a ∈ check_aa9480b84d91_5.actions, documented check_aa9480b84d91_5 e a = true) ∧
      ∀ a ∈ check_aa9480b84d91_5.actions, e.applicable a = .no ∨ documented check_aa9480b84d91_5 e a = true :=
  complete_iff check_aa9480b84d91_5 e
set_option maxRecDepth 4096 in
example : tests check_aa9480b84d91_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三条（节选）　知识产权保护和促进工作应当坚持中国共产党的领导，遵循激励创造、有效运用、依法保护、优化服务、科学管理、开放合作的原则，建立高效的知识产权综合管理体制。
同一义务下的连续要求记录
-/
def check_ce6ed26cd901_3 : Rule :=
  ⟨"知识产权保护和促进工作", ["坚持中国共产党的领导", "遵循激励创造、有效运用、依法保护、优化服务、科学管理、开放合作的原则", "建立高效的知识产权综合管理体制"]⟩
theorem rule_ce6ed26cd901_3 (e : Evidence) :
    complete check_ce6ed26cd901_3 e = true ↔ e.sameCase = true ∧ e.context check_ce6ed26cd901_3.subject = .yes ∧
      (∃ a ∈ check_ce6ed26cd901_3.actions, documented check_ce6ed26cd901_3 e a = true) ∧
      ∀ a ∈ check_ce6ed26cd901_3.actions, e.applicable a = .no ∨ documented check_ce6ed26cd901_3 e a = true :=
  complete_iff check_ce6ed26cd901_3 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十九条（节选）　自治区人民政府知识产权主管部门应当加强知识产权快速协同保护机制建设，推动建设知识产权保护中心和快速维权中心，推进知识产权快速审查、确权、维权协同保护工作。
同一义务下的连续要求记录
-/
def check_ce6ed26cd901_19 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", ["加强知识产权快速协同保护机制建设", "推动建设知识产权保护中心和快速维权中心", "推进知识产权快速审查、确权、维权协同保护工作"]⟩
theorem rule_ce6ed26cd901_19 (e : Evidence) :
    complete check_ce6ed26cd901_19 e = true ↔ e.sameCase = true ∧ e.context check_ce6ed26cd901_19.subject = .yes ∧
      (∃ a ∈ check_ce6ed26cd901_19.actions, documented check_ce6ed26cd901_19 e a = true) ∧
      ∀ a ∈ check_ce6ed26cd901_19.actions, e.applicable a = .no ∨ documented check_ce6ed26cd901_19 e a = true :=
  complete_iff check_ce6ed26cd901_19 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十七条（节选）　自治区人民政府知识产权主管部门应当会同有关部门建立知识产权信用分级分类监督管理机制，规范知识产权信用信息归集、信用评价和信用修复，依法实施守信激励和失信惩戒措施。
同一义务下的连续要求记录
-/
def check_ce6ed26cd901_37 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", ["会同有关部门建立知识产权信用分级分类监督管理机制", "规范知识产权信用信息归集、信用评价和信用修复", "依法实施守信激励和失信惩戒措施"]⟩
theorem rule_ce6ed26cd901_37 (e : Evidence) :
    complete check_ce6ed26cd901_37 e = true ↔ e.sameCase = true ∧ e.context check_ce6ed26cd901_37.subject = .yes ∧
      (∃ a ∈ check_ce6ed26cd901_37.actions, documented check_ce6ed26cd901_37 e a = true) ∧
      ∀ a ∈ check_ce6ed26cd901_37.actions, e.applicable a = .no ∨ documented check_ce6ed26cd901_37 e a = true :=
  complete_iff check_ce6ed26cd901_37 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十条（节选）　自治区人民政府知识产权主管部门、商务部门应当会同有关部门，按照国家有关规定，完善知识产权对外转让审查细则，维护国家安全和重大社会公共利益。
同一义务下的连续要求记录
-/
def check_ce6ed26cd901_40 : Rule :=
  ⟨"自治区人民政府知识产权主管部门、商务部门", ["会同有关部门", "按照国家有关规定", "完善知识产权对外转让审查细则", "维护国家安全和重大社会公共利益"]⟩
theorem rule_ce6ed26cd901_40 (e : Evidence) :
    complete check_ce6ed26cd901_40 e = true ↔ e.sameCase = true ∧ e.context check_ce6ed26cd901_40.subject = .yes ∧
      (∃ a ∈ check_ce6ed26cd901_40.actions, documented check_ce6ed26cd901_40 e a = true) ∧
      ∀ a ∈ check_ce6ed26cd901_40.actions, e.applicable a = .no ∨ documented check_ce6ed26cd901_40 e a = true :=
  complete_iff check_ce6ed26cd901_40 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十六条（节选）　自治区人民政府知识产权主管部门应当会同人力资源社会保障部门推进知识产权专业职称制度改革，完善高级知识产权专业职称评价标准。
同一义务下的连续要求记录
-/
def check_ce6ed26cd901_46 : Rule :=
  ⟨"自治区人民政府知识产权主管部门", ["会同人力资源社会保障部门推进知识产权专业职称制度改革", "完善高级知识产权专业职称评价标准"]⟩
theorem rule_ce6ed26cd901_46 (e : Evidence) :
    complete check_ce6ed26cd901_46 e = true ↔ e.sameCase = true ∧ e.context check_ce6ed26cd901_46.subject = .yes ∧
      (∃ a ∈ check_ce6ed26cd901_46.actions, documented check_ce6ed26cd901_46 e a = true) ∧
      ∀ a ∈ check_ce6ed26cd901_46.actions, e.applicable a = .no ∨ documented check_ce6ed26cd901_46 e a = true :=
  complete_iff check_ce6ed26cd901_46 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十九条（节选）　自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构应当执行全国统一的公共信用报告标准，提供公共信用报告服务，推动信用报告结果异地互认。
同一义务下的连续要求记录
-/
def check_c7b050c547da_29 : Rule :=
  ⟨"自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构", ["执行全国统一的公共信用报告标准", "提供公共信用报告服务", "推动信用报告结果异地互认"]⟩
theorem rule_c7b050c547da_29 (e : Evidence) :
    complete check_c7b050c547da_29 e = true ↔ e.sameCase = true ∧ e.context check_c7b050c547da_29.subject = .yes ∧
      (∃ a ∈ check_c7b050c547da_29.actions, documented check_c7b050c547da_29 e a = true) ∧
      ∀ a ∈ check_c7b050c547da_29.actions, e.applicable a = .no ∨ documented check_c7b050c547da_29 e a = true :=
  complete_iff check_c7b050c547da_29 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十四条（节选）　自治区、设区的市人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织应当建立健全行业信用评价机制，并在开展行业信用评价时积极应用公共信用综合评价结果。
同一义务下的连续要求记录
-/
def check_c7b050c547da_34 : Rule :=
  ⟨"自治区、设区的市人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织", ["建立健全行业信用评价机制", "并在开展行业信用评价时积极应用公共信用综合评价结果"]⟩
theorem rule_c7b050c547da_34 (e : Evidence) :
    complete check_c7b050c547da_34 e = true ↔ e.sameCase = true ∧ e.context check_c7b050c547da_34.subject = .yes ∧
      (∃ a ∈ check_c7b050c547da_34.actions, documented check_c7b050c547da_34 e a = true) ∧
      ∀ a ∈ check_c7b050c547da_34.actions, e.applicable a = .no ∨ documented check_c7b050c547da_34 e a = true :=
  complete_iff check_c7b050c547da_34 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十六条（节选）　自治区人民政府应当建立健全跨地区、跨部门、跨领域的守信激励和失信惩戒机制，依法加强对守信行为的激励和失信行为的惩戒。
同一义务下的连续要求记录
-/
def check_c7b050c547da_36 : Rule :=
  ⟨"自治区人民政府", ["建立健全跨地区、跨部门、跨领域的守信激励和失信惩戒机制", "依法加强对守信行为的激励和失信行为的惩戒"]⟩
theorem rule_c7b050c547da_36 (e : Evidence) :
    complete check_c7b050c547da_36 e = true ↔ e.sameCase = true ∧ e.context check_c7b050c547da_36.subject = .yes ∧
      (∃ a ∈ check_c7b050c547da_36.actions, documented check_c7b050c547da_36 e a = true) ∧
      ∀ a ∈ check_c7b050c547da_36.actions, e.applicable a = .no ∨ documented check_c7b050c547da_36 e a = true :=
  complete_iff check_c7b050c547da_36 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十六条（节选）　采集、应用自然人信用信息应当严格按照公共信用信息目录，明示采集、应用信息的目的、方式和范围并取得本人同意。
同一义务下的连续要求记录
-/
def check_c7b050c547da_56 : Rule :=
  ⟨"采集、应用自然人信用信息", ["严格按照公共信用信息目录", "明示采集、应用信息的目的、方式和范围并取得本人同意"]⟩
theorem rule_c7b050c547da_56 (e : Evidence) :
    complete check_c7b050c547da_56 e = true ↔ e.sameCase = true ∧ e.context check_c7b050c547da_56.subject = .yes ∧
      (∃ a ∈ check_c7b050c547da_56.actions, documented check_c7b050c547da_56 e a = true) ∧
      ∀ a ∈ check_c7b050c547da_56.actions, e.applicable a = .no ∨ documented check_c7b050c547da_56 e a = true :=
  complete_iff check_c7b050c547da_56 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_56 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十七条（节选）　县级以上人民政府应当制定信用服务行业发展扶持政策，支持、引导、培育信用服务市场健康发展。
同一义务下的连续要求记录
-/
def check_c7b050c547da_67 : Rule :=
  ⟨"县级以上人民政府", ["制定信用服务行业发展扶持政策", "支持、引导、培育信用服务市场健康发展"]⟩
theorem rule_c7b050c547da_67 (e : Evidence) :
    complete check_c7b050c547da_67 e = true ↔ e.sameCase = true ∧ e.context check_c7b050c547da_67.subject = .yes ∧
      (∃ a ∈ check_c7b050c547da_67.actions, documented check_c7b050c547da_67 e a = true) ∧
      ∀ a ∈ check_c7b050c547da_67.actions, e.applicable a = .no ∨ documented check_c7b050c547da_67 e a = true :=
  complete_iff check_c7b050c547da_67 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_67 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十二条（节选）　自治区人民政府应当建立健全社会科学普及对外交流合作机制，支持自治区社会科学界联合会多领域、多渠道、多层次组织开展省际间、与东盟国家等的国际间交流与合作活动。
同一义务下的连续要求记录
-/
def check_9bac753f9712_32 : Rule :=
  ⟨"自治区人民政府", ["建立健全社会科学普及对外交流合作机制", "支持自治区社会科学界联合会多领域、多渠道、多层次组织开展省际间、与东盟国家等的国际间交流与合作活动"]⟩
theorem rule_9bac753f9712_32 (e : Evidence) :
    complete check_9bac753f9712_32 e = true ↔ e.sameCase = true ∧ e.context check_9bac753f9712_32.subject = .yes ∧
      (∃ a ∈ check_9bac753f9712_32.actions, documented check_9bac753f9712_32 e a = true) ∧
      ∀ a ∈ check_9bac753f9712_32.actions, e.applicable a = .no ∨ documented check_9bac753f9712_32 e a = true :=
  complete_iff check_9bac753f9712_32 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第五条（节选）　报刊、广播电视、网络等媒体应当倡导男女平等和关爱女孩等社会风尚，做好保持出生人口性别比平衡的公益宣传。
同一义务下的连续要求记录
-/
def check_ff5086ee6d4a_5 : Rule :=
  ⟨"报刊、广播电视、网络等媒体", ["倡导男女平等和关爱女孩等社会风尚", "做好保持出生人口性别比平衡的公益宣传"]⟩
theorem rule_ff5086ee6d4a_5 (e : Evidence) :
    complete check_ff5086ee6d4a_5 e = true ↔ e.sameCase = true ∧ e.context check_ff5086ee6d4a_5.subject = .yes ∧
      (∃ a ∈ check_ff5086ee6d4a_5.actions, documented check_ff5086ee6d4a_5 e a = true) ∧
      ∀ a ∈ check_ff5086ee6d4a_5.actions, e.applicable a = .no ∨ documented check_ff5086ee6d4a_5 e a = true :=
  complete_iff check_ff5086ee6d4a_5 e
set_option maxRecDepth 4096 in
example : tests check_ff5086ee6d4a_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第六条（节选）　科协应当反映科学技术工作者的意见和要求，维护科学技术工作者的合法权益。
同一义务下的连续要求记录
-/
def check_bcadcf823a91_6 : Rule :=
  ⟨"科协", ["反映科学技术工作者的意见和要求", "维护科学技术工作者的合法权益"]⟩
theorem rule_bcadcf823a91_6 (e : Evidence) :
    complete check_bcadcf823a91_6 e = true ↔ e.sameCase = true ∧ e.context check_bcadcf823a91_6.subject = .yes ∧
      (∃ a ∈ check_bcadcf823a91_6.actions, documented check_bcadcf823a91_6 e a = true) ∧
      ∀ a ∈ check_bcadcf823a91_6.actions, e.applicable a = .no ∨ documented check_bcadcf823a91_6 e a = true :=
  complete_iff check_bcadcf823a91_6 e
set_option maxRecDepth 4096 in
example : tests check_bcadcf823a91_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第九条（节选）　科协应当促进所属学会（协会）与企业的协作，推进企业科学技术开发，推动企业科学技术进步。
同一义务下的连续要求记录
-/
def check_bcadcf823a91_9 : Rule :=
  ⟨"科协", ["促进所属学会（协会）与企业的协作", "推进企业科学技术开发", "推动企业科学技术进步"]⟩
theorem rule_bcadcf823a91_9 (e : Evidence) :
    complete check_bcadcf823a91_9 e = true ↔ e.sameCase = true ∧ e.context check_bcadcf823a91_9.subject = .yes ∧
      (∃ a ∈ check_bcadcf823a91_9.actions, documented check_bcadcf823a91_9 e a = true) ∧
      ∀ a ∈ check_bcadcf823a91_9.actions, e.applicable a = .no ∨ documented check_bcadcf823a91_9 e a = true :=
  complete_iff check_bcadcf823a91_9 e
set_option maxRecDepth 4096 in
example : tests check_bcadcf823a91_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十条（节选）　科协应当积极接受政府的委托，对国民经济和社会发展计划、重大建设项目，进行科学论证，提出意见和建议。
同一义务下的连续要求记录
-/
def check_bcadcf823a91_10 : Rule :=
  ⟨"科协", ["积极接受政府的委托", "对国民经济和社会发展计划、重大建设项目", "进行科学论证", "提出意见和建议"]⟩
theorem rule_bcadcf823a91_10 (e : Evidence) :
    complete check_bcadcf823a91_10 e = true ↔ e.sameCase = true ∧ e.context check_bcadcf823a91_10.subject = .yes ∧
      (∃ a ∈ check_bcadcf823a91_10.actions, documented check_bcadcf823a91_10 e a = true) ∧
      ∀ a ∈ check_bcadcf823a91_10.actions, e.applicable a = .no ∨ documented check_bcadcf823a91_10 e a = true :=
  complete_iff check_bcadcf823a91_10 e
set_option maxRecDepth 4096 in
example : tests check_bcadcf823a91_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十四条（节选）　企业、事业单位和乡（镇）应当为科协开展工作提供条件，并保持工作人员队伍的相对稳定。
同一义务下的连续要求记录
-/
def check_bcadcf823a91_14 : Rule :=
  ⟨"企业、事业单位和乡（镇）", ["为科协开展工作提供条件", "并保持工作人员队伍的相对稳定"]⟩
theorem rule_bcadcf823a91_14 (e : Evidence) :
    complete check_bcadcf823a91_14 e = true ↔ e.sameCase = true ∧ e.context check_bcadcf823a91_14.subject = .yes ∧
      (∃ a ∈ check_bcadcf823a91_14.actions, documented check_bcadcf823a91_14 e a = true) ∧
      ∀ a ∈ check_bcadcf823a91_14.actions, e.applicable a = .no ∨ documented check_bcadcf823a91_14 e a = true :=
  complete_iff check_bcadcf823a91_14 e
set_option maxRecDepth 4096 in
example : tests check_bcadcf823a91_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十三条（节选）　企业应当向职工普及与新产品开发、生产经营、劳动保护等有关的科技知识，促进技术创新和新技术、新材料、新工艺的推广应用。
同一义务下的连续要求记录
-/
def check_a2780e125de7_13 : Rule :=
  ⟨"企业", ["向职工普及与新产品开发、生产经营、劳动保护等有关的科技知识", "促进技术创新和新技术、新材料、新工艺的推广应用"]⟩
theorem rule_a2780e125de7_13 (e : Evidence) :
    complete check_a2780e125de7_13 e = true ↔ e.sameCase = true ∧ e.context check_a2780e125de7_13.subject = .yes ∧
      (∃ a ∈ check_a2780e125de7_13.actions, documented check_a2780e125de7_13 e a = true) ∧
      ∀ a ∈ check_a2780e125de7_13.actions, e.applicable a = .no ∨ documented check_a2780e125de7_13 e a = true :=
  complete_iff check_a2780e125de7_13 e
set_option maxRecDepth 4096 in
example : tests check_a2780e125de7_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七条（节选）　科学技术奖励应当加大产业贡献类项目的比例，推动科学研究、技术开发与产业发展密切结合。
同一义务下的连续要求记录
-/
def check_54b7a84fb807_7 : Rule :=
  ⟨"科学技术奖励", ["加大产业贡献类项目的比例", "推动科学研究、技术开发与产业发展密切结合"]⟩
theorem rule_54b7a84fb807_7 (e : Evidence) :
    complete check_54b7a84fb807_7 e = true ↔ e.sameCase = true ∧ e.context check_54b7a84fb807_7.subject = .yes ∧
      (∃ a ∈ check_54b7a84fb807_7.actions, documented check_54b7a84fb807_7 e a = true) ∧
      ∀ a ∈ check_54b7a84fb807_7.actions, e.applicable a = .no ∨ documented check_54b7a84fb807_7 e a = true :=
  complete_iff check_54b7a84fb807_7 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十条（节选）　自治区人民政府应当建立财政基础研究项目资金稳定扶持机制，引导企业加大基础研究投入，并按照国家有关规定，对企业投入基础研究实行税收优惠。
同一义务下的连续要求记录
-/
def check_54b7a84fb807_10 : Rule :=
  ⟨"自治区人民政府", ["建立财政基础研究项目资金稳定扶持机制", "引导企业加大基础研究投入", "并按照国家有关规定", "对企业投入基础研究实行税收优惠"]⟩
theorem rule_54b7a84fb807_10 (e : Evidence) :
    complete check_54b7a84fb807_10 e = true ↔ e.sameCase = true ∧ e.context check_54b7a84fb807_10.subject = .yes ∧
      (∃ a ∈ check_54b7a84fb807_10.actions, documented check_54b7a84fb807_10 e a = true) ∧
      ∀ a ∈ check_54b7a84fb807_10.actions, e.applicable a = .no ∨ documented check_54b7a84fb807_10 e a = true :=
  complete_iff check_54b7a84fb807_10 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十一条（节选）　自治区人民政府应当围绕基础零部件、基础元器件、基础材料、基础软件、基础工艺等领域，组织实施科技项目，支持企业联合科学技术研究开发机构、高等院校等开展科技攻关。
同一义务下的连续要求记录
-/
def check_54b7a84fb807_11 : Rule :=
  ⟨"自治区人民政府", ["围绕基础零部件、基础元器件、基础材料、基础软件、基础工艺等领域", "组织实施科技项目", "支持企业联合科学技术研究开发机构、高等院校等开展科技攻关"]⟩
theorem rule_54b7a84fb807_11 (e : Evidence) :
    complete check_54b7a84fb807_11 e = true ↔ e.sameCase = true ∧ e.context check_54b7a84fb807_11.subject = .yes ∧
      (∃ a ∈ check_54b7a84fb807_11.actions, documented check_54b7a84fb807_11 e a = true) ∧
      ∀ a ∈ check_54b7a84fb807_11.actions, e.applicable a = .no ∨ documented check_54b7a84fb807_11 e a = true :=
  complete_iff check_54b7a84fb807_11 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十七条（节选）　利用财政性资金设立的科学技术研究开发机构应当制定章程，明确内部管理规则，实行理事会、董事会决策制和院长、所长、总经理负责制，健全现代科研院所制度，确保内部管理规则科学、合理、具备可执行性。
同一义务下的连续要求记录
-/
def check_54b7a84fb807_27 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构", ["制定章程", "明确内部管理规则", "实行理事会、董事会决策制和院长、所长、总经理负责制", "健全现代科研院所制度", "确保内部管理规则科学、合理、具备可执行性"]⟩
theorem rule_54b7a84fb807_27 (e : Evidence) :
    complete check_54b7a84fb807_27 e = true ↔ e.sameCase = true ∧ e.context check_54b7a84fb807_27.subject = .yes ∧
      (∃ a ∈ check_54b7a84fb807_27.actions, documented check_54b7a84fb807_27 e a = true) ∧
      ∀ a ∈ check_54b7a84fb807_27.actions, e.applicable a = .no ∨ documented check_54b7a84fb807_27 e a = true :=
  complete_iff check_54b7a84fb807_27 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十五条（节选）　自治区人民政府及有关部门应当建立健全促进科技与金融结合的扶持机制，鼓励科技企业通过资本市场实现创新发展。
同一义务下的连续要求记录
-/
def check_54b7a84fb807_75 : Rule :=
  ⟨"自治区人民政府及有关部门", ["建立健全促进科技与金融结合的扶持机制", "鼓励科技企业通过资本市场实现创新发展"]⟩
theorem rule_54b7a84fb807_75 (e : Evidence) :
    complete check_54b7a84fb807_75 e = true ↔ e.sameCase = true ∧ e.context check_54b7a84fb807_75.subject = .yes ∧
      (∃ a ∈ check_54b7a84fb807_75.actions, documented check_54b7a84fb807_75 e a = true) ∧
      ∀ a ∈ check_54b7a84fb807_75.actions, e.applicable a = .no ∨ documented check_54b7a84fb807_75 e a = true :=
  complete_iff check_54b7a84fb807_75 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_75 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十五条（节选）　自治区和红树林资源所在地设区的市、县级人民政府应当建立健全红树林资源保护考核评价制度，并定期对红树林资源保护规划的实施情况进行监督检查，督促有关部门做好红树林资源保护工作。
同一义务下的连续要求记录
-/
def check_22f85990662f_15 : Rule :=
  ⟨"自治区和红树林资源所在地设区的市、县级人民政府", ["建立健全红树林资源保护考核评价制度", "并定期对红树林资源保护规划的实施情况进行监督检查", "督促有关部门做好红树林资源保护工作"]⟩
theorem rule_22f85990662f_15 (e : Evidence) :
    complete check_22f85990662f_15 e = true ↔ e.sameCase = true ∧ e.context check_22f85990662f_15.subject = .yes ∧
      (∃ a ∈ check_22f85990662f_15.actions, documented check_22f85990662f_15 e a = true) ∧
      ∀ a ∈ check_22f85990662f_15.actions, e.applicable a = .no ∨ documented check_22f85990662f_15 e a = true :=
  complete_iff check_22f85990662f_15 e
set_option maxRecDepth 4096 in
example : tests check_22f85990662f_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第六条（节选）　各级人民政府及其有关部门、大众传媒应当重视和加强对职业教育的宣传，提高全社会对职业教育的认识。
同一义务下的连续要求记录
-/
def check_389391b7d573_6 : Rule :=
  ⟨"各级人民政府及其有关部门、大众传媒", ["重视和加强对职业教育的宣传", "提高全社会对职业教育的认识"]⟩
theorem rule_389391b7d573_6 (e : Evidence) :
    complete check_389391b7d573_6 e = true ↔ e.sameCase = true ∧ e.context check_389391b7d573_6.subject = .yes ∧
      (∃ a ∈ check_389391b7d573_6.actions, documented check_389391b7d573_6 e a = true) ∧
      ∀ a ∈ check_389391b7d573_6.actions, e.applicable a = .no ∨ documented check_389391b7d573_6 e a = true :=
  complete_iff check_389391b7d573_6 e
set_option maxRecDepth 4096 in
example : tests check_389391b7d573_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十三条（节选）　自治区有关部门应当根据职业教育发展的实际，对职业教育教师实行单独的专业技术资格评审，完善职业教育教师激励制度。
同一义务下的连续要求记录
-/
def check_389391b7d573_33 : Rule :=
  ⟨"自治区有关部门", ["根据职业教育发展的实际", "对职业教育教师实行单独的专业技术资格评审", "完善职业教育教师激励制度"]⟩
theorem rule_389391b7d573_33 (e : Evidence) :
    complete check_389391b7d573_33 e = true ↔ e.sameCase = true ∧ e.context check_389391b7d573_33.subject = .yes ∧
      (∃ a ∈ check_389391b7d573_33.actions, documented check_389391b7d573_33 e a = true) ∧
      ∀ a ∈ check_389391b7d573_33.actions, e.applicable a = .no ∨ documented check_389391b7d573_33 e a = true :=
  complete_iff check_389391b7d573_33 e
set_option maxRecDepth 4096 in
example : tests check_389391b7d573_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十五条（节选）　从事住宿、娱乐、休闲保健、美容美发等服务业的经营者、管理者应当学习艾滋病防治知识，组织从业人员进行艾滋病防治知识培训，并接受有关部门的监督检查。
同一义务下的连续要求记录
-/
def check_6bd0c9510954_15 : Rule :=
  ⟨"从事住宿、娱乐、休闲保健、美容美发等服务业的经营者、管理者", ["学习艾滋病防治知识", "组织从业人员进行艾滋病防治知识培训", "并接受有关部门的监督检查"]⟩
theorem rule_6bd0c9510954_15 (e : Evidence) :
    complete check_6bd0c9510954_15 e = true ↔ e.sameCase = true ∧ e.context check_6bd0c9510954_15.subject = .yes ∧
      (∃ a ∈ check_6bd0c9510954_15.actions, documented check_6bd0c9510954_15 e a = true) ∧
      ∀ a ∈ check_6bd0c9510954_15.actions, e.applicable a = .no ∨ documented check_6bd0c9510954_15 e a = true :=
  complete_iff check_6bd0c9510954_15 e
set_option maxRecDepth 4096 in
example : tests check_6bd0c9510954_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第五条（节选）　财政监督应当与审计监督和其他形式的监督相结合，加强监督和加强管理相结合，遵循合法、客观、公正、公开的原则。
同一义务下的连续要求记录
-/
def check_39c6fad0c7ba_5 : Rule :=
  ⟨"财政监督", ["与审计监督和其他形式的监督相结合", "加强监督和加强管理相结合", "遵循合法、客观、公正、公开的原则"]⟩
theorem rule_39c6fad0c7ba_5 (e : Evidence) :
    complete check_39c6fad0c7ba_5 e = true ↔ e.sameCase = true ∧ e.context check_39c6fad0c7ba_5.subject = .yes ∧
      (∃ a ∈ check_39c6fad0c7ba_5.actions, documented check_39c6fad0c7ba_5 e a = true) ∧
      ∀ a ∈ check_39c6fad0c7ba_5.actions, e.applicable a = .no ∨ documented check_39c6fad0c7ba_5 e a = true :=
  complete_iff check_39c6fad0c7ba_5 e
set_option maxRecDepth 4096 in
example : tests check_39c6fad0c7ba_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第七条（节选）　客运经营车辆应当在车辆外部显著位置喷涂经营者名称和服务质量监督电话，在车辆内粘贴票价表和服务质量承诺。
同一义务下的连续要求记录
-/
def check_80f6237fcd7d_7 : Rule :=
  ⟨"客运经营车辆", ["在车辆外部显著位置喷涂经营者名称和服务质量监督电话", "在车辆内粘贴票价表和服务质量承诺"]⟩
theorem rule_80f6237fcd7d_7 (e : Evidence) :
    complete check_80f6237fcd7d_7 e = true ↔ e.sameCase = true ∧ e.context check_80f6237fcd7d_7.subject = .yes ∧
      (∃ a ∈ check_80f6237fcd7d_7.actions, documented check_80f6237fcd7d_7 e a = true) ∧
      ∀ a ∈ check_80f6237fcd7d_7.actions, e.applicable a = .no ∨ documented check_80f6237fcd7d_7 e a = true :=
  complete_iff check_80f6237fcd7d_7 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十三条（节选）　运输单位和个人必须服从统一调度，保证按期完成。
同一义务下的连续要求记录
-/
def check_80f6237fcd7d_13 : Rule :=
  ⟨"运输单位和个人", ["服从统一调度", "保证按期完成"]⟩
theorem rule_80f6237fcd7d_13 (e : Evidence) :
    complete check_80f6237fcd7d_13 e = true ↔ e.sameCase = true ∧ e.context check_80f6237fcd7d_13.subject = .yes ∧
      (∃ a ∈ check_80f6237fcd7d_13.actions, documented check_80f6237fcd7d_13 e a = true) ∧
      ∀ a ∈ check_80f6237fcd7d_13.actions, e.applicable a = .no ∨ documented check_80f6237fcd7d_13 e a = true :=
  complete_iff check_80f6237fcd7d_13 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十四条（节选）　机动车驾驶员培训应当采用计算机网络管理系统、学时计时系统及其它先进科学技术手段，保证培训质量。
同一义务下的连续要求记录
-/
def check_80f6237fcd7d_24 : Rule :=
  ⟨"机动车驾驶员培训", ["采用计算机网络管理系统、学时计时系统及其它先进科学技术手段", "保证培训质量"]⟩
theorem rule_80f6237fcd7d_24 (e : Evidence) :
    complete check_80f6237fcd7d_24 e = true ↔ e.sameCase = true ∧ e.context check_80f6237fcd7d_24.subject = .yes ∧
      (∃ a ∈ check_80f6237fcd7d_24.actions, documented check_80f6237fcd7d_24 e a = true) ∧
      ∀ a ∈ check_80f6237fcd7d_24.actions, e.applicable a = .no ∨ documented check_80f6237fcd7d_24 e a = true :=
  complete_iff check_80f6237fcd7d_24 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、行业监管与属地监管相结合、企业负责、社会参与的工作机制。
同一义务下的连续要求记录
-/
def check_2defe9659d0d_3 : Rule :=
  ⟨"铁路安全管理", ["坚持安全第一、预防为主、综合治理的方针", "建立健全政府统筹、行业监管与属地监管相结合、企业负责、社会参与的工作机制"]⟩
theorem rule_2defe9659d0d_3 (e : Evidence) :
    complete check_2defe9659d0d_3 e = true ↔ e.sameCase = true ∧ e.context check_2defe9659d0d_3.subject = .yes ∧
      (∃ a ∈ check_2defe9659d0d_3.actions, documented check_2defe9659d0d_3 e a = true) ∧
      ∀ a ∈ check_2defe9659d0d_3.actions, e.applicable a = .no ∨ documented check_2defe9659d0d_3 e a = true :=
  complete_iff check_2defe9659d0d_3 e
set_option maxRecDepth 4096 in
example : tests check_2defe9659d0d_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十条（节选）　从事铁路建设工程勘察、设计、施工、监理等业务的单位应当遵守法律法规关于建设工程质量和安全管理的规定，执行国家标准、行业标准和技术规范。
同一义务下的连续要求记录
-/
def check_2defe9659d0d_40 : Rule :=
  ⟨"从事铁路建设工程勘察、设计、施工、监理等业务的单位", ["遵守法律法规关于建设工程质量和安全管理的规定", "执行国家标准、行业标准和技术规范"]⟩
theorem rule_2defe9659d0d_40 (e : Evidence) :
    complete check_2defe9659d0d_40 e = true ↔ e.sameCase = true ∧ e.context check_2defe9659d0d_40.subject = .yes ∧
      (∃ a ∈ check_2defe9659d0d_40.actions, documented check_2defe9659d0d_40 e a = true) ∧
      ∀ a ∈ check_2defe9659d0d_40.actions, e.applicable a = .no ∨ documented check_2defe9659d0d_40 e a = true :=
  complete_iff check_2defe9659d0d_40 e
set_option maxRecDepth 4096 in
example : tests check_2defe9659d0d_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十九条（节选）　自治区人民政府应当按照全国地震烈度速报系统建设的要求，建立健全自治区地震烈度速报系统，并保障系统正常运行，为指挥抗震救灾提供依据。
同一义务下的连续要求记录
-/
def check_1bc0869c33b6_19 : Rule :=
  ⟨"自治区人民政府", ["按照全国地震烈度速报系统建设的要求", "建立健全自治区地震烈度速报系统", "并保障系统正常运行", "为指挥抗震救灾提供依据"]⟩
theorem rule_1bc0869c33b6_19 (e : Evidence) :
    complete check_1bc0869c33b6_19 e = true ↔ e.sameCase = true ∧ e.context check_1bc0869c33b6_19.subject = .yes ∧
      (∃ a ∈ check_1bc0869c33b6_19.actions, documented check_1bc0869c33b6_19 e a = true) ∧
      ∀ a ∈ check_1bc0869c33b6_19.actions, e.applicable a = .no ∨ documented check_1bc0869c33b6_19 e a = true :=
  complete_iff check_1bc0869c33b6_19 e
set_option maxRecDepth 4096 in
example : tests check_1bc0869c33b6_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十九条（节选）　抗震加固工程应当执行基本建设程序，按照规定办理相关手续，保证质量和安全。
同一义务下的连续要求记录
-/
def check_1bc0869c33b6_29 : Rule :=
  ⟨"抗震加固工程", ["执行基本建设程序", "按照规定办理相关手续", "保证质量和安全"]⟩
theorem rule_1bc0869c33b6_29 (e : Evidence) :
    complete check_1bc0869c33b6_29 e = true ↔ e.sameCase = true ∧ e.context check_1bc0869c33b6_29.subject = .yes ∧
      (∃ a ∈ check_1bc0869c33b6_29.actions, documented check_1bc0869c33b6_29 e a = true) ∧
      ∀ a ∈ check_1bc0869c33b6_29.actions, e.applicable a = .no ∨ documented check_1bc0869c33b6_29 e a = true :=
  complete_iff check_1bc0869c33b6_29 e
set_option maxRecDepth 4096 in
example : tests check_1bc0869c33b6_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十条（节选）　中、小学校应当采取课堂教学与社会实践相结合的方法，通过将非物质文化遗产内容融入相关课程，向学生普及非物质文化遗产知识。
同一义务下的连续要求记录
-/
def check_f7666d3403b1_30 : Rule :=
  ⟨"中、小学校", ["采取课堂教学与社会实践相结合的方法", "通过将非物质文化遗产内容融入相关课程", "向学生普及非物质文化遗产知识"]⟩
theorem rule_f7666d3403b1_30 (e : Evidence) :
    complete check_f7666d3403b1_30 e = true ↔ e.sameCase = true ∧ e.context check_f7666d3403b1_30.subject = .yes ∧
      (∃ a ∈ check_f7666d3403b1_30.actions, documented check_f7666d3403b1_30 e a = true) ∧
      ∀ a ∈ check_f7666d3403b1_30.actions, e.applicable a = .no ∨ documented check_f7666d3403b1_30 e a = true :=
  complete_iff check_f7666d3403b1_30 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三条（节选）　预算审查监督工作应当坚持中国共产党的领导，坚持和发展全过程人民民主，遵循依法实施、公开透明、全面规范、突出重点、注重实效的原则。
同一义务下的连续要求记录
-/
def check_716111822760_3 : Rule :=
  ⟨"预算审查监督工作", ["坚持中国共产党的领导", "坚持和发展全过程人民民主", "遵循依法实施、公开透明、全面规范、突出重点、注重实效的原则"]⟩
theorem rule_716111822760_3 (e : Evidence) :
    complete check_716111822760_3 e = true ↔ e.sameCase = true ∧ e.context check_716111822760_3.subject = .yes ∧
      (∃ a ∈ check_716111822760_3.actions, documented check_716111822760_3 e a = true) ∧
      ∀ a ∈ check_716111822760_3.actions, e.applicable a = .no ∨ documented check_716111822760_3 e a = true :=
  complete_iff check_716111822760_3 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十八条（节选）　自治区人民政府应当将专门教育发展和专门学校建设纳入经济社会发展规划，根据市县实际，合理布局。
同一义务下的连续要求记录
-/
def check_7fb4ee274020_28 : Rule :=
  ⟨"自治区人民政府", ["将专门教育发展和专门学校建设纳入经济社会发展规划", "根据市县实际", "合理布局"]⟩
theorem rule_7fb4ee274020_28 (e : Evidence) :
    complete check_7fb4ee274020_28 e = true ↔ e.sameCase = true ∧ e.context check_7fb4ee274020_28.subject = .yes ∧
      (∃ a ∈ check_7fb4ee274020_28.actions, documented check_7fb4ee274020_28 e a = true) ∧
      ∀ a ∈ check_7fb4ee274020_28.actions, e.applicable a = .no ∨ documented check_7fb4ee274020_28 e a = true :=
  complete_iff check_7fb4ee274020_28 e
set_option maxRecDepth 4096 in
example : tests check_7fb4ee274020_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第六条（节选）　食品小作坊、小餐饮和食品摊贩应当对其生产经营食品的安全负责，遵循诚信原则和社会公德，接受社会监督，承担社会责任。
同一义务下的连续要求记录
-/
def check_a5651f64cedf_6 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊贩", ["对其生产经营食品的安全负责", "遵循诚信原则和社会公德", "接受社会监督", "承担社会责任"]⟩
theorem rule_a5651f64cedf_6 (e : Evidence) :
    complete check_a5651f64cedf_6 e = true ↔ e.sameCase = true ∧ e.context check_a5651f64cedf_6.subject = .yes ∧
      (∃ a ∈ check_a5651f64cedf_6.actions, documented check_a5651f64cedf_6 e a = true) ∧
      ∀ a ∈ check_a5651f64cedf_6.actions, e.applicable a = .no ∨ documented check_a5651f64cedf_6 e a = true :=
  complete_iff check_a5651f64cedf_6 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第五条（节选）　自治区和高新区所在地的市人民政府应当按照生态良好、用地集约、产业集聚、设施配套的要求，编制高新区建设和发展总体规划，并将高新区的建设和发展纳入国民经济和社会发展规划、国土空间规划。
同一义务下的连续要求记录
-/
def check_11b5f0992d8d_5 : Rule :=
  ⟨"自治区和高新区所在地的市人民政府", ["按照生态良好、用地集约、产业集聚、设施配套的要求", "编制高新区建设和发展总体规划", "并将高新区的建设和发展纳入国民经济和社会发展规划、国土空间规划"]⟩
theorem rule_11b5f0992d8d_5 (e : Evidence) :
    complete check_11b5f0992d8d_5 e = true ↔ e.sameCase = true ∧ e.context check_11b5f0992d8d_5.subject = .yes ∧
      (∃ a ∈ check_11b5f0992d8d_5.actions, documented check_11b5f0992d8d_5 e a = true) ∧
      ∀ a ∈ check_11b5f0992d8d_5.actions, e.applicable a = .no ∨ documented check_11b5f0992d8d_5 e a = true :=
  complete_iff check_11b5f0992d8d_5 e
set_option maxRecDepth 4096 in
example : tests check_11b5f0992d8d_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三条（节选）　高速公路发展应当坚持科学规划、确保质量、安全畅通、高效便民、保护环境的原则，坚持建设、养护、运营、管理并重，坚持设施建设与服务质量均衡协同提升，推动交通运输与经济社会深度融合发展。
同一义务下的连续要求记录
-/
def check_a940fc36abe8_3 : Rule :=
  ⟨"高速公路发展", ["坚持科学规划、确保质量、安全畅通、高效便民、保护环境的原则", "坚持建设、养护、运营、管理并重", "坚持设施建设与服务质量均衡协同提升", "推动交通运输与经济社会深度融合发展"]⟩
theorem rule_a940fc36abe8_3 (e : Evidence) :
    complete check_a940fc36abe8_3 e = true ↔ e.sameCase = true ∧ e.context check_a940fc36abe8_3.subject = .yes ∧
      (∃ a ∈ check_a940fc36abe8_3.actions, documented check_a940fc36abe8_3 e a = true) ∧
      ∀ a ∈ check_a940fc36abe8_3.actions, e.applicable a = .no ∨ documented check_a940fc36abe8_3 e a = true :=
  complete_iff check_a940fc36abe8_3 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第八条（节选）　高速公路建设用地应当符合国土空间规划，遵循依法依规用地、严格保护耕地、节约集约用地的原则。
同一义务下的连续要求记录
-/
def check_a940fc36abe8_8 : Rule :=
  ⟨"高速公路建设用地", ["符合国土空间规划", "遵循依法依规用地、严格保护耕地、节约集约用地的原则"]⟩
theorem rule_a940fc36abe8_8 (e : Evidence) :
    complete check_a940fc36abe8_8 e = true ↔ e.sameCase = true ∧ e.context check_a940fc36abe8_8.subject = .yes ∧
      (∃ a ∈ check_a940fc36abe8_8.actions, documented check_a940fc36abe8_8 e a = true) ∧
      ∀ a ∈ check_a940fc36abe8_8.actions, e.applicable a = .no ∨ documented check_a940fc36abe8_8 e a = true :=
  complete_iff check_a940fc36abe8_8 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第九条（节选）　高速公路建设应当遵循基本建设程序，执行国家规定的工程设计、施工和监理规范以及技术标准，保证合理的设计和施工周期，确保工程质量。
同一义务下的连续要求记录
-/
def check_a940fc36abe8_9 : Rule :=
  ⟨"高速公路建设", ["遵循基本建设程序", "执行国家规定的工程设计、施工和监理规范以及技术标准", "保证合理的设计和施工周期", "确保工程质量"]⟩
theorem rule_a940fc36abe8_9 (e : Evidence) :
    complete check_a940fc36abe8_9 e = true ↔ e.sameCase = true ∧ e.context check_a940fc36abe8_9.subject = .yes ∧
      (∃ a ∈ check_a940fc36abe8_9.actions, documented check_a940fc36abe8_9 e a = true) ∧
      ∀ a ∈ check_a940fc36abe8_9.actions, e.applicable a = .no ∨ documented check_a940fc36abe8_9 e a = true :=
  complete_iff check_a940fc36abe8_9 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十六条（节选）　自治区高速公路管理机构应当制定自治区高速公路服务规范，定期组织开展高速公路运营服务质量考评，并将考评结果向社会公布，接受社会监督。
同一义务下的连续要求记录
-/
def check_a940fc36abe8_16 : Rule :=
  ⟨"自治区高速公路管理机构", ["制定自治区高速公路服务规范", "定期组织开展高速公路运营服务质量考评", "并将考评结果向社会公布", "接受社会监督"]⟩
theorem rule_a940fc36abe8_16 (e : Evidence) :
    complete check_a940fc36abe8_16 e = true ↔ e.sameCase = true ∧ e.context check_a940fc36abe8_16.subject = .yes ∧
      (∃ a ∈ check_a940fc36abe8_16.actions, documented check_a940fc36abe8_16 e a = true) ∧
      ∀ a ∈ check_a940fc36abe8_16.actions, e.applicable a = .no ∨ documented check_a940fc36abe8_16 e a = true :=
  complete_iff check_a940fc36abe8_16 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
