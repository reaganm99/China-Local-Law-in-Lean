import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十三条（节选）　自治州、边境县（市）、边境乡（镇）人民政府应当加强与相邻国家地方政府对接联系，推动边境乡村清洁共建共管的协作。
同一义务下的连续要求记录
-/
def check_15fd050bfd24_23 : Rule :=
  ⟨"自治州、边境县（市）、边境乡（镇）人民政府", ["加强与相邻国家地方政府对接联系", "推动边境乡村清洁共建共管的协作"]⟩
theorem rule_15fd050bfd24_23 (e : Evidence) :
    complete check_15fd050bfd24_23 e = true ↔ e.sameCase = true ∧ e.context check_15fd050bfd24_23.subject = .yes ∧
      (∃ a ∈ check_15fd050bfd24_23.actions, documented check_15fd050bfd24_23 e a = true) ∧
      ∀ a ∈ check_15fd050bfd24_23.actions, e.applicable a = .no ∨ documented check_15fd050bfd24_23 e a = true :=
  complete_iff check_15fd050bfd24_23 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十七条（节选）　自治州各级人民政府、村（居）民委员会、村（居）民小组等村（居）民自治组织应当建立相应的激励机制，对乡村清洁工作成效显著的单位和成绩突出的村（居）民予以表彰和奖励。
同一义务下的连续要求记录
-/
def check_15fd050bfd24_27 : Rule :=
  ⟨"自治州各级人民政府、村（居）民委员会、村（居）民小组等村（居）民自治组织", ["建立相应的激励机制", "对乡村清洁工作成效显著的单位和成绩突出的村（居）民予以表彰和奖励"]⟩
theorem rule_15fd050bfd24_27 (e : Evidence) :
    complete check_15fd050bfd24_27 e = true ↔ e.sameCase = true ∧ e.context check_15fd050bfd24_27.subject = .yes ∧
      (∃ a ∈ check_15fd050bfd24_27.actions, documented check_15fd050bfd24_27 e a = true) ∧
      ∀ a ∈ check_15fd050bfd24_27.actions, e.applicable a = .no ∨ documented check_15fd050bfd24_27 e a = true :=
  complete_iff check_15fd050bfd24_27 e
set_option maxRecDepth 4096 in
example : tests check_15fd050bfd24_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第六条（节选）　自治州各级人民政府应当组织开展多种形式的乡村绿化宣传教育，增强公民生态文明建设和环境保护意识，引导公民参与乡村绿化活动，并将其融入社会主义核心价值观教育实践活动。
同一义务下的连续要求记录
-/
def check_86d9aa2f4eb2_6 : Rule :=
  ⟨"自治州各级人民政府", ["组织开展多种形式的乡村绿化宣传教育", "增强公民生态文明建设和环境保护意识", "引导公民参与乡村绿化活动", "并将其融入社会主义核心价值观教育实践活动"]⟩
theorem rule_86d9aa2f4eb2_6 (e : Evidence) :
    complete check_86d9aa2f4eb2_6 e = true ↔ e.sameCase = true ∧ e.context check_86d9aa2f4eb2_6.subject = .yes ∧
      (∃ a ∈ check_86d9aa2f4eb2_6.actions, documented check_86d9aa2f4eb2_6 e a = true) ∧
      ∀ a ∈ check_86d9aa2f4eb2_6.actions, e.applicable a = .no ∨ documented check_86d9aa2f4eb2_6 e a = true :=
  complete_iff check_86d9aa2f4eb2_6 e
set_option maxRecDepth 4096 in
example : tests check_86d9aa2f4eb2_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十二条（节选）　自治州、县（市）人民政府应当根据乡村绿化规划，统筹安排绿化用地，保证乡村绿化规划的实施。
同一义务下的连续要求记录
-/
def check_86d9aa2f4eb2_12 : Rule :=
  ⟨"自治州、县（市）人民政府", ["根据乡村绿化规划", "统筹安排绿化用地", "保证乡村绿化规划的实施"]⟩
theorem rule_86d9aa2f4eb2_12 (e : Evidence) :
    complete check_86d9aa2f4eb2_12 e = true ↔ e.sameCase = true ∧ e.context check_86d9aa2f4eb2_12.subject = .yes ∧
      (∃ a ∈ check_86d9aa2f4eb2_12.actions, documented check_86d9aa2f4eb2_12 e a = true) ∧
      ∀ a ∈ check_86d9aa2f4eb2_12.actions, e.applicable a = .no ∨ documented check_86d9aa2f4eb2_12 e a = true :=
  complete_iff check_86d9aa2f4eb2_12 e
set_option maxRecDepth 4096 in
example : tests check_86d9aa2f4eb2_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处、农场社区管委会应当做好辖区内的养犬管理相关工作，开展依法文明养犬及狂犬病防治知识的宣传教育。
同一义务下的连续要求记录
-/
def check_a0f84fdbd3e2_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、农场社区管委会", ["做好辖区内的养犬管理相关工作", "开展依法文明养犬及狂犬病防治知识的宣传教育"]⟩
theorem rule_a0f84fdbd3e2_6 (e : Evidence) :
    complete check_a0f84fdbd3e2_6 e = true ↔ e.sameCase = true ∧ e.context check_a0f84fdbd3e2_6.subject = .yes ∧
      (∃ a ∈ check_a0f84fdbd3e2_6.actions, documented check_a0f84fdbd3e2_6 e a = true) ∧
      ∀ a ∈ check_a0f84fdbd3e2_6.actions, e.applicable a = .no ∨ documented check_a0f84fdbd3e2_6 e a = true :=
  complete_iff check_a0f84fdbd3e2_6 e
set_option maxRecDepth 4096 in
example : tests check_a0f84fdbd3e2_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第五条（节选）　自治州、县（市）、乡镇（街道）应当明确网格化服务管理工作的机构（以下简称网格化工作机构），承担本辖区网格化服务管理的具体工作。
同一义务下的连续要求记录
-/
def check_689f1197be44_5 : Rule :=
  ⟨"自治州、县（市）、乡镇（街道）", ["明确网格化服务管理工作的机构（以下简称网格化工作机构）", "承担本辖区网格化服务管理的具体工作"]⟩
theorem rule_689f1197be44_5 (e : Evidence) :
    complete check_689f1197be44_5 e = true ↔ e.sameCase = true ∧ e.context check_689f1197be44_5.subject = .yes ∧
      (∃ a ∈ check_689f1197be44_5.actions, documented check_689f1197be44_5 e a = true) ∧
      ∀ a ∈ check_689f1197be44_5.actions, e.applicable a = .no ∨ documented check_689f1197be44_5 e a = true :=
  complete_iff check_689f1197be44_5 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第八条（节选）　网格划分应当遵循属地管理、规模适度、边界清晰、全域覆盖、便于服务、有利治理的原则，科学划分、动态调整。
同一义务下的连续要求记录
-/
def check_689f1197be44_8 : Rule :=
  ⟨"网格划分", ["遵循属地管理、规模适度、边界清晰、全域覆盖、便于服务、有利治理的原则", "科学划分、动态调整"]⟩
theorem rule_689f1197be44_8 (e : Evidence) :
    complete check_689f1197be44_8 e = true ↔ e.sameCase = true ∧ e.context check_689f1197be44_8.subject = .yes ∧
      (∃ a ∈ check_689f1197be44_8.actions, documented check_689f1197be44_8 e a = true) ∧
      ∀ a ∈ check_689f1197be44_8.actions, e.applicable a = .no ∨ documented check_689f1197be44_8 e a = true :=
  complete_iff check_689f1197be44_8 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十一条（节选）　自治州网格化工作机构应当根据省网格编码编制规范，组织编制本行政区域内的网格编码。
同一义务下的连续要求记录
-/
def check_689f1197be44_11 : Rule :=
  ⟨"自治州网格化工作机构", ["根据省网格编码编制规范", "组织编制本行政区域内的网格编码"]⟩
theorem rule_689f1197be44_11 (e : Evidence) :
    complete check_689f1197be44_11 e = true ↔ e.sameCase = true ∧ e.context check_689f1197be44_11.subject = .yes ∧
      (∃ a ∈ check_689f1197be44_11.actions, documented check_689f1197be44_11 e a = true) ∧
      ∀ a ∈ check_689f1197be44_11.actions, e.applicable a = .no ∨ documented check_689f1197be44_11 e a = true :=
  complete_iff check_689f1197be44_11 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十条（节选）　网格化工作机构应当制定网格事项分级分类办理制度，建立信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈、督办评价等工作机制。
同一义务下的连续要求记录
-/
def check_689f1197be44_20 : Rule :=
  ⟨"网格化工作机构", ["制定网格事项分级分类办理制度", "建立信息收集、问题发现、事件上报、任务交办、协同处置、结果反馈、督办评价等工作机制"]⟩
theorem rule_689f1197be44_20 (e : Evidence) :
    complete check_689f1197be44_20 e = true ↔ e.sameCase = true ∧ e.context check_689f1197be44_20.subject = .yes ∧
      (∃ a ∈ check_689f1197be44_20.actions, documented check_689f1197be44_20 e a = true) ∧
      ∀ a ∈ check_689f1197be44_20.actions, e.applicable a = .no ∨ documented check_689f1197be44_20 e a = true :=
  complete_iff check_689f1197be44_20 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十三条（节选）　自治州、县（市）网格化工作机构应当加强网格化服务管理的信息化建设，按照国家和省统一的数据、功能标准建设网格化社会治理智能应用平台。
同一义务下的连续要求记录
-/
def check_689f1197be44_23 : Rule :=
  ⟨"自治州、县（市）网格化工作机构", ["加强网格化服务管理的信息化建设", "按照国家和省统一的数据、功能标准建设网格化社会治理智能应用平台"]⟩
theorem rule_689f1197be44_23 (e : Evidence) :
    complete check_689f1197be44_23 e = true ↔ e.sameCase = true ∧ e.context check_689f1197be44_23.subject = .yes ∧
      (∃ a ∈ check_689f1197be44_23.actions, documented check_689f1197be44_23 e a = true) ∧
      ∀ a ∈ check_689f1197be44_23.actions, e.applicable a = .no ∨ documented check_689f1197be44_23 e a = true :=
  complete_iff check_689f1197be44_23 e
set_option maxRecDepth 4096 in
example : tests check_689f1197be44_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第十四条（节选）　自治州各级人民政府应当科学规划，合理布局，建设完善公共秩序、环境卫生、交通出行、文化体育、无障碍环境等公共服务设施，为单位和个人践行文明行为提供保障。
同一义务下的连续要求记录
-/
def check_26adc26992a1_14 : Rule :=
  ⟨"自治州各级人民政府", ["科学规划", "合理布局", "建设完善公共秩序、环境卫生、交通出行、文化体育、无障碍环境等公共服务设施", "为单位和个人践行文明行为提供保障"]⟩
theorem rule_26adc26992a1_14 (e : Evidence) :
    complete check_26adc26992a1_14 e = true ↔ e.sameCase = true ∧ e.context check_26adc26992a1_14.subject = .yes ∧
      (∃ a ∈ check_26adc26992a1_14.actions, documented check_26adc26992a1_14 e a = true) ∧
      ∀ a ∈ check_26adc26992a1_14.actions, e.applicable a = .no ∨ documented check_26adc26992a1_14 e a = true :=
  complete_iff check_26adc26992a1_14 e
set_option maxRecDepth 4096 in
example : tests check_26adc26992a1_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三条（节选）　法治乡村建设应当坚持中国共产党的领导，以社会主义核心价值观为引领，坚持以人民为中心，坚持法治与自治、德治相结合，遵循政府负责、村民主体、社会参与、因地制宜、稳步推进的原则。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_3 : Rule :=
  ⟨"法治乡村建设", ["坚持中国共产党的领导", "以社会主义核心价值观为引领", "坚持以人民为中心", "坚持法治与自治、德治相结合", "遵循政府负责、村民主体、社会参与、因地制宜、稳步推进的原则"]⟩
theorem rule_cbceb2a9c5d9_3 (e : Evidence) :
    complete check_cbceb2a9c5d9_3 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_3.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_3.actions, documented check_cbceb2a9c5d9_3 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_3.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_3 e a = true :=
  complete_iff check_cbceb2a9c5d9_3 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第九条（节选）　法治乡村建设应当发挥村民自治的基础性作用，通过适用村规民约等自治规范，促进村民自治的法治化建设。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_9 : Rule :=
  ⟨"法治乡村建设", ["发挥村民自治的基础性作用", "通过适用村规民约等自治规范", "促进村民自治的法治化建设"]⟩
theorem rule_cbceb2a9c5d9_9 (e : Evidence) :
    complete check_cbceb2a9c5d9_9 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_9.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_9.actions, documented check_cbceb2a9c5d9_9 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_9.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_9 e a = true :=
  complete_iff check_cbceb2a9c5d9_9 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十一条（节选）　自治州各级人民政府应当组织开展优秀法治文化作品宣传、展演等活动，建设法治文化公园、广场、长廊、街区等法治宣传教育阵地。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_21 : Rule :=
  ⟨"自治州各级人民政府", ["组织开展优秀法治文化作品宣传、展演等活动", "建设法治文化公园、广场、长廊、街区等法治宣传教育阵地"]⟩
theorem rule_cbceb2a9c5d9_21 (e : Evidence) :
    complete check_cbceb2a9c5d9_21 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_21.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_21.actions, documented check_cbceb2a9c5d9_21 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_21.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_21 e a = true :=
  complete_iff check_cbceb2a9c5d9_21 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当规范涉农法律援助工作，加强对与乡村生产生活紧密相关事项的法律援助。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_24 : Rule :=
  ⟨"自治州、县（市）人民政府", ["规范涉农法律援助工作", "加强对与乡村生产生活紧密相关事项的法律援助"]⟩
theorem rule_cbceb2a9c5d9_24 (e : Evidence) :
    complete check_cbceb2a9c5d9_24 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_24.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_24.actions, documented check_cbceb2a9c5d9_24 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_24.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_24 e a = true :=
  complete_iff check_cbceb2a9c5d9_24 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十五条（节选）　各级综治中心应当加强标准化、实体化建设，健全调度、分办、协同、督办和评价等工作机制。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_25 : Rule :=
  ⟨"各级综治中心", ["加强标准化、实体化建设", "健全调度、分办、协同、督办和评价等工作机制"]⟩
theorem rule_cbceb2a9c5d9_25 (e : Evidence) :
    complete check_cbceb2a9c5d9_25 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_25.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_25.actions, documented check_cbceb2a9c5d9_25 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_25.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_25 e a = true :=
  complete_iff check_cbceb2a9c5d9_25 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二十六条（节选）　自治州各级人民政府应当健全社会矛盾纠纷预防化解制度，完善县（市）乡（镇）村三级矛盾纠纷调处机制，加强社会矛盾纠纷调处化解工作，维护基层社会稳定。
同一义务下的连续要求记录
-/
def check_cbceb2a9c5d9_26 : Rule :=
  ⟨"自治州各级人民政府", ["健全社会矛盾纠纷预防化解制度", "完善县（市）乡（镇）村三级矛盾纠纷调处机制", "加强社会矛盾纠纷调处化解工作", "维护基层社会稳定"]⟩
theorem rule_cbceb2a9c5d9_26 (e : Evidence) :
    complete check_cbceb2a9c5d9_26 e = true ↔ e.sameCase = true ∧ e.context check_cbceb2a9c5d9_26.subject = .yes ∧
      (∃ a ∈ check_cbceb2a9c5d9_26.actions, documented check_cbceb2a9c5d9_26 e a = true) ∧
      ∀ a ∈ check_cbceb2a9c5d9_26.actions, e.applicable a = .no ∨ documented check_cbceb2a9c5d9_26 e a = true :=
  complete_iff check_cbceb2a9c5d9_26 e
set_option maxRecDepth 4096 in
example : tests check_cbceb2a9c5d9_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十条（节选）　自治州、芒市、乡（镇）人民政府应当组织开展多种形式的城中田园保护宣传教育，增强公民生态环境保护意识，引导公民参与城中田园保护活动，并将其融入社会主义核心价值观教育实践活动。
同一义务下的连续要求记录
-/
def check_75ff19f9805e_10 : Rule :=
  ⟨"自治州、芒市、乡（镇）人民政府", ["组织开展多种形式的城中田园保护宣传教育", "增强公民生态环境保护意识", "引导公民参与城中田园保护活动", "并将其融入社会主义核心价值观教育实践活动"]⟩
theorem rule_75ff19f9805e_10 (e : Evidence) :
    complete check_75ff19f9805e_10 e = true ↔ e.sameCase = true ∧ e.context check_75ff19f9805e_10.subject = .yes ∧
      (∃ a ∈ check_75ff19f9805e_10.actions, documented check_75ff19f9805e_10 e a = true) ∧
      ∀ a ∈ check_75ff19f9805e_10.actions, e.applicable a = .no ∨ documented check_75ff19f9805e_10 e a = true :=
  complete_iff check_75ff19f9805e_10 e
set_option maxRecDepth 4096 in
example : tests check_75ff19f9805e_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第十三条（节选）　保护区内应当严格落实耕地保护制度，坚决遏制耕地非农化、基本农田非粮化，优先实施高标准农田建设，完善配套基础设施，提升生态农业功能水平。
同一义务下的连续要求记录
-/
def check_75ff19f9805e_13 : Rule :=
  ⟨"保护区内", ["严格落实耕地保护制度", "坚决遏制耕地非农化、基本农田非粮化", "优先实施高标准农田建设", "完善配套基础设施", "提升生态农业功能水平"]⟩
theorem rule_75ff19f9805e_13 (e : Evidence) :
    complete check_75ff19f9805e_13 e = true ↔ e.sameCase = true ∧ e.context check_75ff19f9805e_13.subject = .yes ∧
      (∃ a ∈ check_75ff19f9805e_13.actions, documented check_75ff19f9805e_13 e a = true) ∧
      ∀ a ∈ check_75ff19f9805e_13.actions, e.applicable a = .no ∨ documented check_75ff19f9805e_13 e a = true :=
  complete_iff check_75ff19f9805e_13 e
set_option maxRecDepth 4096 in
example : tests check_75ff19f9805e_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第十四条（节选）　自治州、县（市）人民政府应当对受众广泛、活态传承好的非物质文化遗产代表性项目，通过记录、整理、出版有关技艺资料，组织开展研讨、宣传、展示、展演、交流等活动，实行普及性保护。
同一义务下的连续要求记录
-/
def check_1e943acc02a0_14 : Rule :=
  ⟨"自治州、县（市）人民政府", ["对受众广泛、活态传承好的非物质文化遗产代表性项目", "通过记录、整理、出版有关技艺资料", "组织开展研讨、宣传、展示、展演、交流等活动", "实行普及性保护"]⟩
theorem rule_1e943acc02a0_14 (e : Evidence) :
    complete check_1e943acc02a0_14 e = true ↔ e.sameCase = true ∧ e.context check_1e943acc02a0_14.subject = .yes ∧
      (∃ a ∈ check_1e943acc02a0_14.actions, documented check_1e943acc02a0_14 e a = true) ∧
      ∀ a ∈ check_1e943acc02a0_14.actions, e.applicable a = .no ∨ documented check_1e943acc02a0_14 e a = true :=
  complete_iff check_1e943acc02a0_14 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当支持和鼓励非物质文化遗产的传承与发展，将非物质文化遗产收藏、展示、研究和传承等设施场所建设纳入本级公共文化发展专项规划。
同一义务下的连续要求记录
-/
def check_1e943acc02a0_21 : Rule :=
  ⟨"自治州、县（市）人民政府", ["支持和鼓励非物质文化遗产的传承与发展", "将非物质文化遗产收藏、展示、研究和传承等设施场所建设纳入本级公共文化发展专项规划"]⟩
theorem rule_1e943acc02a0_21 (e : Evidence) :
    complete check_1e943acc02a0_21 e = true ↔ e.sameCase = true ∧ e.context check_1e943acc02a0_21.subject = .yes ∧
      (∃ a ∈ check_1e943acc02a0_21.actions, documented check_1e943acc02a0_21 e a = true) ∧
      ∀ a ∈ check_1e943acc02a0_21.actions, e.applicable a = .no ∨ documented check_1e943acc02a0_21 e a = true :=
  complete_iff check_1e943acc02a0_21 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十三条（节选）　自治州、县（市）文化和旅游行政主管部门应当将非物质文化遗产列入本行政区域旅游形象宣传内容，促进文化和旅游深度融合，支持、指导传承基地和有条件的非物质文化遗产代表性传承人、保护单位参与开发文化旅游、乡村旅游项目，鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目。
同一义务下的连续要求记录
-/
def check_1e943acc02a0_23 : Rule :=
  ⟨"自治州、县（市）文化和旅游行政主管部门", ["将非物质文化遗产列入本行政区域旅游形象宣传内容", "促进文化和旅游深度融合", "支持、指导传承基地和有条件的非物质文化遗产代表性传承人、保护单位参与开发文化旅游、乡村旅游项目", "鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目"]⟩
theorem rule_1e943acc02a0_23 (e : Evidence) :
    complete check_1e943acc02a0_23 e = true ↔ e.sameCase = true ∧ e.context check_1e943acc02a0_23.subject = .yes ∧
      (∃ a ∈ check_1e943acc02a0_23.actions, documented check_1e943acc02a0_23 e a = true) ∧
      ∀ a ∈ check_1e943acc02a0_23.actions, e.applicable a = .no ∨ documented check_1e943acc02a0_23 e a = true :=
  complete_iff check_1e943acc02a0_23 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十四条（节选）　公共文化机构以及广播、电视、报刊、网络等媒体应当做好非物质文化遗产保护的知识普及和宣传工作，提高全社会的保护意识。
同一义务下的连续要求记录
-/
def check_1e943acc02a0_24 : Rule :=
  ⟨"公共文化机构以及广播、电视、报刊、网络等媒体", ["做好非物质文化遗产保护的知识普及和宣传工作", "提高全社会的保护意识"]⟩
theorem rule_1e943acc02a0_24 (e : Evidence) :
    complete check_1e943acc02a0_24 e = true ↔ e.sameCase = true ∧ e.context check_1e943acc02a0_24.subject = .yes ∧
      (∃ a ∈ check_1e943acc02a0_24.actions, documented check_1e943acc02a0_24 e a = true) ∧
      ∀ a ∈ check_1e943acc02a0_24.actions, e.applicable a = .no ∨ documented check_1e943acc02a0_24 e a = true :=
  complete_iff check_1e943acc02a0_24 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十二条（节选）　自治州、县（市）人民政府应当加强非物质文化遗产传承、展示、展演和交流场所建设，根据需要建设非物质文化遗产专题公共文化设施。
同一义务下的连续要求记录
-/
def check_1e943acc02a0_32 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强非物质文化遗产传承、展示、展演和交流场所建设", "根据需要建设非物质文化遗产专题公共文化设施"]⟩
theorem rule_1e943acc02a0_32 (e : Evidence) :
    complete check_1e943acc02a0_32 e = true ↔ e.sameCase = true ∧ e.context check_1e943acc02a0_32.subject = .yes ∧
      (∃ a ∈ check_1e943acc02a0_32.actions, documented check_1e943acc02a0_32 e a = true) ∧
      ∀ a ∈ check_1e943acc02a0_32.actions, e.applicable a = .no ∨ documented check_1e943acc02a0_32 e a = true :=
  complete_iff check_1e943acc02a0_32 e
set_option maxRecDepth 4096 in
example : tests check_1e943acc02a0_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
