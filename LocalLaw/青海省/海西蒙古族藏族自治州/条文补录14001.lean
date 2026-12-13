import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第四条（节选）　自治州县级以上人民政府应当将农牧区人居环境治理纳入国民经济和社会发展规划，建立农牧区人居环境治理统筹机制和考核奖惩办法，将农牧区人居环境治理工作纳入对县（市）人民政府和大柴旦行委的年度考核内容。
同一义务下的连续要求记录
-/
def check_03f029b654ac_4 : Rule :=
  ⟨"自治州县级以上人民政府", ["将农牧区人居环境治理纳入国民经济和社会发展规划", "建立农牧区人居环境治理统筹机制和考核奖惩办法", "将农牧区人居环境治理工作纳入对县（市）人民政府和大柴旦行委的年度考核内容"]⟩
theorem rule_03f029b654ac_4 (e : Evidence) :
    complete check_03f029b654ac_4 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_4.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_4.actions, documented check_03f029b654ac_4 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_4.actions, e.applicable a = .no ∨ documented check_03f029b654ac_4 e a = true :=
  complete_iff check_03f029b654ac_4 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第五条（节选）　自治州县级以上人民政府应当加强统筹规划，避免基础设施重复和不符合实际的建设。
同一义务下的连续要求记录
-/
def check_03f029b654ac_5 : Rule :=
  ⟨"自治州县级以上人民政府", ["加强统筹规划", "避免基础设施重复和不符合实际的建设"]⟩
theorem rule_03f029b654ac_5 (e : Evidence) :
    complete check_03f029b654ac_5 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_5.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_5.actions, documented check_03f029b654ac_5 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_5.actions, e.applicable a = .no ∨ documented check_03f029b654ac_5 e a = true :=
  complete_iff check_03f029b654ac_5 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第六条（节选）　自治州县级以上人民政府应当将农牧区人居环境治理资金列入年度财政预算，统筹安排建设经费与管护经费。
同一义务下的连续要求记录
-/
def check_03f029b654ac_6 : Rule :=
  ⟨"自治州县级以上人民政府", ["将农牧区人居环境治理资金列入年度财政预算", "统筹安排建设经费与管护经费"]⟩
theorem rule_03f029b654ac_6 (e : Evidence) :
    complete check_03f029b654ac_6 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_6.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_6.actions, documented check_03f029b654ac_6 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_6.actions, e.applicable a = .no ∨ documented check_03f029b654ac_6 e a = true :=
  complete_iff check_03f029b654ac_6 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第八条（节选）　自治州各级人民政府和有关组织应当加强农牧区人居环境治理的宣传教育，普及农牧区人居环境治理知识，引导农牧民养成保护改善人居环境的良好习惯。
同一义务下的连续要求记录
-/
def check_03f029b654ac_8 : Rule :=
  ⟨"自治州各级人民政府和有关组织", ["加强农牧区人居环境治理的宣传教育", "普及农牧区人居环境治理知识", "引导农牧民养成保护改善人居环境的良好习惯"]⟩
theorem rule_03f029b654ac_8 (e : Evidence) :
    complete check_03f029b654ac_8 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_8.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_8.actions, documented check_03f029b654ac_8 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_8.actions, e.applicable a = .no ∨ documented check_03f029b654ac_8 e a = true :=
  complete_iff check_03f029b654ac_8 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十一条（节选）　自治州县级以上人民政府有关部门应当编制完善乡村建设规划，将农牧区人居环境治理相关内容纳入规划。
同一义务下的连续要求记录
-/
def check_03f029b654ac_11 : Rule :=
  ⟨"自治州县级以上人民政府有关部门", ["编制完善乡村建设规划", "将农牧区人居环境治理相关内容纳入规划"]⟩
theorem rule_03f029b654ac_11 (e : Evidence) :
    complete check_03f029b654ac_11 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_11.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_11.actions, documented check_03f029b654ac_11 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_11.actions, e.applicable a = .no ∨ documented check_03f029b654ac_11 e a = true :=
  complete_iff check_03f029b654ac_11 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十三条（节选）　自治州县级以上人民政府有关部门应当按照职责分工，对农牧区人居环境治理基础设施建设、运行、管护进行业务指导和监督检查。
同一义务下的连续要求记录
-/
def check_03f029b654ac_13 : Rule :=
  ⟨"自治州县级以上人民政府有关部门", ["按照职责分工", "对农牧区人居环境治理基础设施建设、运行、管护进行业务指导和监督检查"]⟩
theorem rule_03f029b654ac_13 (e : Evidence) :
    complete check_03f029b654ac_13 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_13.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_13.actions, documented check_03f029b654ac_13 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_13.actions, e.applicable a = .no ∨ documented check_03f029b654ac_13 e a = true :=
  complete_iff check_03f029b654ac_13 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十八条（节选）　自治州县级以上人民政府应当推进农牧区生活垃圾治理设施建设，合理配置垃圾箱、保洁车、垃圾中转站和垃圾处理场等设施。
同一义务下的连续要求记录
-/
def check_03f029b654ac_18 : Rule :=
  ⟨"自治州县级以上人民政府", ["推进农牧区生活垃圾治理设施建设", "合理配置垃圾箱、保洁车、垃圾中转站和垃圾处理场等设施"]⟩
theorem rule_03f029b654ac_18 (e : Evidence) :
    complete check_03f029b654ac_18 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_18.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_18.actions, documented check_03f029b654ac_18 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_18.actions, e.applicable a = .no ∨ documented check_03f029b654ac_18 e a = true :=
  complete_iff check_03f029b654ac_18 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十条（节选）　农牧区生活垃圾应当定期清运，在运输过程中采取密闭等措施，防止丢弃、扬撒、遗漏。
同一义务下的连续要求记录
-/
def check_03f029b654ac_20 : Rule :=
  ⟨"农牧区生活垃圾", ["定期清运", "在运输过程中采取密闭等措施", "防止丢弃、扬撒、遗漏"]⟩
theorem rule_03f029b654ac_20 (e : Evidence) :
    complete check_03f029b654ac_20 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_20.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_20.actions, documented check_03f029b654ac_20 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_20.actions, e.applicable a = .no ∨ documented check_03f029b654ac_20 e a = true :=
  complete_iff check_03f029b654ac_20 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十三条（节选）　自治州县级以上人民政府应当根据农牧区的人口密度、自然环境和经济条件，科学确定农牧区生活污水处理模式，鼓励支持应用新技术、新工艺处理生活污水，推进农牧区生活污水治理。
同一义务下的连续要求记录
-/
def check_03f029b654ac_23 : Rule :=
  ⟨"自治州县级以上人民政府", ["根据农牧区的人口密度、自然环境和经济条件", "科学确定农牧区生活污水处理模式", "鼓励支持应用新技术、新工艺处理生活污水", "推进农牧区生活污水治理"]⟩
theorem rule_03f029b654ac_23 (e : Evidence) :
    complete check_03f029b654ac_23 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_23.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_23.actions, documented check_03f029b654ac_23 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_23.actions, e.applicable a = .no ∨ documented check_03f029b654ac_23 e a = true :=
  complete_iff check_03f029b654ac_23 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十五条（节选）　自治州县级人民政府应当因地制宜建设农牧区集中式供水工程，促进城市供水系统向农牧区延伸，在有条件的农牧区逐步推进城乡供水一体化。
同一义务下的连续要求记录
-/
def check_03f029b654ac_25 : Rule :=
  ⟨"自治州县级人民政府", ["因地制宜建设农牧区集中式供水工程", "促进城市供水系统向农牧区延伸", "在有条件的农牧区逐步推进城乡供水一体化"]⟩
theorem rule_03f029b654ac_25 (e : Evidence) :
    complete check_03f029b654ac_25 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_25.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_25.actions, documented check_03f029b654ac_25 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_25.actions, e.applicable a = .no ∨ documented check_03f029b654ac_25 e a = true :=
  complete_iff check_03f029b654ac_25 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十条（节选）　自治州县级人民政府应当坚持宜水则水、宜旱则旱的原则，推动适宜高寒、干旱地区农牧区户用无害化卫生旱厕和水冲厕所建设。
同一义务下的连续要求记录
-/
def check_03f029b654ac_30 : Rule :=
  ⟨"自治州县级人民政府", ["坚持宜水则水、宜旱则旱的原则", "推动适宜高寒、干旱地区农牧区户用无害化卫生旱厕和水冲厕所建设"]⟩
theorem rule_03f029b654ac_30 (e : Evidence) :
    complete check_03f029b654ac_30 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_30.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_30.actions, documented check_03f029b654ac_30 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_30.actions, e.applicable a = .no ∨ documented check_03f029b654ac_30 e a = true :=
  complete_iff check_03f029b654ac_30 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十三条（节选）　村容村貌提升应当突出地域特色和民族特点，保护传统村落、古建筑和文物。
同一义务下的连续要求记录
-/
def check_03f029b654ac_33 : Rule :=
  ⟨"村容村貌提升", ["突出地域特色和民族特点", "保护传统村落、古建筑和文物"]⟩
theorem rule_03f029b654ac_33 (e : Evidence) :
    complete check_03f029b654ac_33 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_33.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_33.actions, documented check_03f029b654ac_33 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_33.actions, e.applicable a = .no ∨ documented check_03f029b654ac_33 e a = true :=
  complete_iff check_03f029b654ac_33 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十六条（节选）　自治州县级人民政府有关部门应当统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域，保障道路畅通、环境整洁。
同一义务下的连续要求记录
-/
def check_03f029b654ac_36 : Rule :=
  ⟨"自治州县级人民政府有关部门", ["统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域", "保障道路畅通、环境整洁"]⟩
theorem rule_03f029b654ac_36 (e : Evidence) :
    complete check_03f029b654ac_36 e = true ↔ e.sameCase = true ∧ e.context check_03f029b654ac_36.subject = .yes ∧
      (∃ a ∈ check_03f029b654ac_36.actions, documented check_03f029b654ac_36 e a = true) ∧
      ∀ a ∈ check_03f029b654ac_36.actions, e.applicable a = .no ∨ documented check_03f029b654ac_36 e a = true :=
  complete_iff check_03f029b654ac_36 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十五条（节选）　冷湖天文观测环境区域所在地县级人民政府、科创园管委会应当加强冷湖天文观测环境保护宣传教育，增强全社会的天文观测环境保护意识。
同一义务下的连续要求记录
-/
def check_96408371ba92_15 : Rule :=
  ⟨"冷湖天文观测环境区域所在地县级人民政府、科创园管委会", ["加强冷湖天文观测环境保护宣传教育", "增强全社会的天文观测环境保护意识"]⟩
theorem rule_96408371ba92_15 (e : Evidence) :
    complete check_96408371ba92_15 e = true ↔ e.sameCase = true ∧ e.context check_96408371ba92_15.subject = .yes ∧
      (∃ a ∈ check_96408371ba92_15.actions, documented check_96408371ba92_15 e a = true) ∧
      ∀ a ∈ check_96408371ba92_15.actions, e.applicable a = .no ∨ documented check_96408371ba92_15 e a = true :=
  complete_iff check_96408371ba92_15 e
set_option maxRecDepth 4096 in
example : tests check_96408371ba92_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二条（节选）　市、县人民政府、行委应当确定辖区内实施城镇管理的区域范围，并向社会公布。
同一义务下的连续要求记录
-/
def check_0a398d4df8c8_2 : Rule :=
  ⟨"市、县人民政府、行委", ["确定辖区内实施城镇管理的区域范围", "并向社会公布"]⟩
theorem rule_0a398d4df8c8_2 (e : Evidence) :
    complete check_0a398d4df8c8_2 e = true ↔ e.sameCase = true ∧ e.context check_0a398d4df8c8_2.subject = .yes ∧
      (∃ a ∈ check_0a398d4df8c8_2.actions, documented check_0a398d4df8c8_2 e a = true) ∧
      ∀ a ∈ check_0a398d4df8c8_2.actions, e.applicable a = .no ∨ documented check_0a398d4df8c8_2 e a = true :=
  complete_iff check_0a398d4df8c8_2 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六条（节选）　自治州、市、县人民政府、行委应当创新城镇管理机制，引导社会资本参与城镇建设，鼓励社会力量参与城镇管理，推动市政设施建设、运营与维护、城镇绿化、环境卫生等公共服务社会化和市场化。
同一义务下的连续要求记录
-/
def check_0a398d4df8c8_6 : Rule :=
  ⟨"自治州、市、县人民政府、行委", ["创新城镇管理机制", "引导社会资本参与城镇建设", "鼓励社会力量参与城镇管理", "推动市政设施建设、运营与维护、城镇绿化、环境卫生等公共服务社会化和市场化"]⟩
theorem rule_0a398d4df8c8_6 (e : Evidence) :
    complete check_0a398d4df8c8_6 e = true ↔ e.sameCase = true ∧ e.context check_0a398d4df8c8_6.subject = .yes ∧
      (∃ a ∈ check_0a398d4df8c8_6.actions, documented check_0a398d4df8c8_6 e a = true) ∧
      ∀ a ∈ check_0a398d4df8c8_6.actions, e.applicable a = .no ∨ documented check_0a398d4df8c8_6 e a = true :=
  complete_iff check_0a398d4df8c8_6 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十二条（节选）　城镇园林绿化的设计建设应当符合城镇规划和相关标准规范，注重景观、生态、游憩、防灾等功能，及时清理杂草杂物，保持整洁美观。
同一义务下的连续要求记录
-/
def check_0a398d4df8c8_22 : Rule :=
  ⟨"城镇园林绿化的设计建设", ["符合城镇规划和相关标准规范", "注重景观、生态、游憩、防灾等功能", "及时清理杂草杂物", "保持整洁美观"]⟩
theorem rule_0a398d4df8c8_22 (e : Evidence) :
    complete check_0a398d4df8c8_22 e = true ↔ e.sameCase = true ∧ e.context check_0a398d4df8c8_22.subject = .yes ∧
      (∃ a ∈ check_0a398d4df8c8_22.actions, documented check_0a398d4df8c8_22 e a = true) ∧
      ∀ a ∈ check_0a398d4df8c8_22.actions, e.applicable a = .no ∨ documented check_0a398d4df8c8_22 e a = true :=
  complete_iff check_0a398d4df8c8_22 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第三条（节选）　木里矿区生态环境保护应当尊重自然、顺应自然、保护自然，坚持生态优先，统筹生态环境系统治理，遵循预防为主、综合治理、公众参与、损害担责的原则。
同一义务下的连续要求记录
-/
def check_7316a843c8e0_3 : Rule :=
  ⟨"木里矿区生态环境保护", ["尊重自然、顺应自然、保护自然", "坚持生态优先", "统筹生态环境系统治理", "遵循预防为主、综合治理、公众参与、损害担责的原则"]⟩
theorem rule_7316a843c8e0_3 (e : Evidence) :
    complete check_7316a843c8e0_3 e = true ↔ e.sameCase = true ∧ e.context check_7316a843c8e0_3.subject = .yes ∧
      (∃ a ∈ check_7316a843c8e0_3.actions, documented check_7316a843c8e0_3 e a = true) ∧
      ∀ a ∈ check_7316a843c8e0_3.actions, e.applicable a = .no ∨ documented check_7316a843c8e0_3 e a = true :=
  complete_iff check_7316a843c8e0_3 e
set_option maxRecDepth 4096 in
example : tests check_7316a843c8e0_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第八条（节选）　县级以上人民政府及其有关部门和各类新闻媒体等应当采取多种形式开展宣传教育，普及餐厨垃圾管理法律、法规和垃圾分类知识，增强全社会餐厨垃圾源头减量和分类意识，推动餐厨垃圾减量化产生、资源化利用和无害化处理。
同一义务下的连续要求记录
-/
def check_bbb4d94bbf9f_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门和各类新闻媒体等", ["采取多种形式开展宣传教育", "普及餐厨垃圾管理法律、法规和垃圾分类知识", "增强全社会餐厨垃圾源头减量和分类意识", "推动餐厨垃圾减量化产生、资源化利用和无害化处理"]⟩
theorem rule_bbb4d94bbf9f_8 (e : Evidence) :
    complete check_bbb4d94bbf9f_8 e = true ↔ e.sameCase = true ∧ e.context check_bbb4d94bbf9f_8.subject = .yes ∧
      (∃ a ∈ check_bbb4d94bbf9f_8.actions, documented check_bbb4d94bbf9f_8 e a = true) ∧
      ∀ a ∈ check_bbb4d94bbf9f_8.actions, e.applicable a = .no ∨ documented check_bbb4d94bbf9f_8 e a = true :=
  complete_iff check_bbb4d94bbf9f_8 e
set_option maxRecDepth 4096 in
example : tests check_bbb4d94bbf9f_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
