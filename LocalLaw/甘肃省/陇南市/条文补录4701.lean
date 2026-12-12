import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十六条（节选）　市、县（区）人民政府民政部门应当负责联系、协调留守儿童关爱保护工作联席会议成员单位开展工作。
层级履行核对
-/
def check_6181c52bb955_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "民政部门"), false, .duty, "负责联系、协调留守儿童关爱保护工作联席会议成员单位开展工作"⟩
theorem rule_6181c52bb955_16 (e : Evidence) :
    review check_6181c52bb955_16 e = .differentLevel ↔
    (e check_6181c52bb955_16).area = .yes ∧ ∃ k, (e check_6181c52bb955_16).category = some k ∧
      k ∉ check_6181c52bb955_16.named := other_level_iff check_6181c52bb955_16 e
example : tests check_6181c52bb955_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十九条（节选）　市、县（区）人民政府人力资源和社会保障部门应当开展农村劳动力就业创业技能培训，对有意愿就业创业的留守儿童监护人，有针对性地推荐用工岗位信息或者创业项目信息。
层级履行核对
-/
def check_6181c52bb955_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "人力资源和社会保障部门"), false, .duty, "开展农村劳动力就业创业技能培训，对有意愿就业创业的留守儿童监护人，有针对性地推荐用工岗位信息或者创业项目信息"⟩
theorem rule_6181c52bb955_19 (e : Evidence) :
    review check_6181c52bb955_19 e = .differentLevel ↔
    (e check_6181c52bb955_19).area = .yes ∧ ∃ k, (e check_6181c52bb955_19).category = some k ∧
      k ∉ check_6181c52bb955_19.named := other_level_iff check_6181c52bb955_19 e
example : tests check_6181c52bb955_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第二十六条（节选）　市、县（区）人民政府应当根据农村的自然环境、人口规模以及分布、污水产生量，合理确定农村生活污水收集和处置模式。
层级履行核对
-/
def check_a64400ca802b_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据农村的自然环境、人口规模以及分布、污水产生量，合理确定农村生活污水收集和处置模式"⟩
theorem rule_a64400ca802b_26 (e : Evidence) :
    review check_a64400ca802b_26 e = .differentLevel ↔
    (e check_a64400ca802b_26).area = .yes ∧ ∃ k, (e check_a64400ca802b_26).category = some k ∧
      k ∉ check_a64400ca802b_26.named := other_level_iff check_a64400ca802b_26 e
example : tests check_a64400ca802b_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第八条（节选）　市、县（区）人民政府可以依法采取购买服务、与社会资本合作、特许经营等方式，吸引和选择有条件、有实力、信誉好的市场主体参与城乡环境卫生综合治理。
层级权限核对
-/
def check_f6fb202c9c35_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "依法采取购买服务、与社会资本合作、特许经营等方式，吸引和选择有条件、有实力、信誉好的市场主体参与城乡环境卫生综合治理"⟩
theorem rule_f6fb202c9c35_8 (e : Evidence) :
    review check_f6fb202c9c35_8 e = .differentLevel ↔
    (e check_f6fb202c9c35_8).area = .yes ∧ ∃ k, (e check_f6fb202c9c35_8).category = some k ∧
      k ∉ check_f6fb202c9c35_8.named := other_level_iff check_f6fb202c9c35_8 e
example : tests check_f6fb202c9c35_8 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十条（节选）　市、县（区）人民政府应当统一规划、合理布局城乡环境卫生基础设施，按照相关标准和规范建设覆盖城乡的生活垃圾分类投放、收集中转场所以及垃圾填埋、焚烧、消纳场所，建设集中式、分散式或者小型化生活垃圾处理设施，配置垃圾收集和清运设备。
层级履行核对
-/
def check_f6fb202c9c35_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "统一规划、合理布局城乡环境卫生基础设施，按照相关标准和规范建设覆盖城乡的生活垃圾分类投放、收集中转场所以及垃圾填埋、焚烧、消纳场所，建设集中式、分散式或者小型化生活垃圾处理设施，配置垃圾收集和清运设备"⟩
theorem rule_f6fb202c9c35_10 (e : Evidence) :
    review check_f6fb202c9c35_10 e = .differentLevel ↔
    (e check_f6fb202c9c35_10).area = .yes ∧ ∃ k, (e check_f6fb202c9c35_10).category = some k ∧
      k ∉ check_f6fb202c9c35_10.named := other_level_iff check_f6fb202c9c35_10 e
example : tests check_f6fb202c9c35_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十一条（节选）　县（区）人民政府及其有关部门应当逐步推进农村厕所改造，按照因地制宜、村民接受、经济适用、维护方便、防止污染的要求科学制定农村厕所建设改造标准，合理选择改造模式。
层级履行核对
-/
def check_f6fb202c9c35_11 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], (some "有关部门"), true, .duty, "逐步推进农村厕所改造，按照因地制宜、村民接受、经济适用、维护方便、防止污染的要求科学制定农村厕所建设改造标准，合理选择改造模式"⟩
theorem rule_f6fb202c9c35_11 (e : Evidence) :
    review check_f6fb202c9c35_11 e = .differentLevel ↔
    (e check_f6fb202c9c35_11).area = .yes ∧ ∃ k, (e check_f6fb202c9c35_11).category = some k ∧
      k ∉ check_f6fb202c9c35_11.named := other_level_iff check_f6fb202c9c35_11 e
example : tests check_f6fb202c9c35_11 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内物业管理工作的领导，将物业管理工作纳入现代服务业发展规划。
层级履行核对
-/
def check_7c74d41aef51_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加强对本行政区域内物业管理工作的领导，将物业管理工作纳入现代服务业发展规划"⟩
theorem rule_7c74d41aef51_4 (e : Evidence) :
    review check_7c74d41aef51_4 e = .differentLevel ↔
    (e check_7c74d41aef51_4).area = .yes ∧ ∃ k, (e check_7c74d41aef51_4).category = some k ∧
      k ∉ check_7c74d41aef51_4.named := other_level_iff check_7c74d41aef51_4 e
example : tests check_7c74d41aef51_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第八条（节选）　市、县（区）人民政府应当建立健全饮用水水源地生态保护补偿机制，通过财政纵向补偿、地区间横向补偿、市场机制补偿等方式，对按照规定或者约定开展生态环境保护的地区、单位和个人予以补偿，鼓励探索资金补偿之外的其他多元化补偿方式。
层级履行核对
-/
def check_83f1837a87aa_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立健全饮用水水源地生态保护补偿机制，通过财政纵向补偿、地区间横向补偿、市场机制补偿等方式，对按照规定或者约定开展生态环境保护的地区、单位和个人予以补偿，鼓励探索资金补偿之外的其他多元化补偿方式"⟩
theorem rule_83f1837a87aa_8 (e : Evidence) :
    review check_83f1837a87aa_8 e = .differentLevel ↔
    (e check_83f1837a87aa_8).area = .yes ∧ ∃ k, (e check_83f1837a87aa_8).category = some k ∧
      k ∉ check_83f1837a87aa_8.named := other_level_iff check_83f1837a87aa_8 e
example : tests check_83f1837a87aa_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十三条（节选）　市、县（区）人民政府应当在划定集中式饮用水水源地时划定备用水源地，或者开展区域联网供水，确保应急状态下的饮用水供应。
层级履行核对
-/
def check_83f1837a87aa_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在划定集中式饮用水水源地时划定备用水源地，或者开展区域联网供水，确保应急状态下的饮用水供应"⟩
theorem rule_83f1837a87aa_13 (e : Evidence) :
    review check_83f1837a87aa_13 e = .differentLevel ↔
    (e check_83f1837a87aa_13).area = .yes ∧ ∃ k, (e check_83f1837a87aa_13).category = some k ∧
      k ∉ check_83f1837a87aa_13.named := other_level_iff check_83f1837a87aa_13 e
example : tests check_83f1837a87aa_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
