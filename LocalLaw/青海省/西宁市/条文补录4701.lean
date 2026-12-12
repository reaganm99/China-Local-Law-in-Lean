import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十二条（节选）　市、县（区）人民政府应当根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定年度计划和控制措施，将主要大气污染物排放总量控制指标和削减指标分解落实到企业事业单位和其他生产经营者。
层级履行核对
-/
def check_28e72d5853b2_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定年度计划和控制措施，将主要大气污染物排放总量控制指标和削减指标分解落实到企业事业单位和其他生产经营者"⟩
theorem rule_28e72d5853b2_12 (e : Evidence) :
    review check_28e72d5853b2_12 e = .differentLevel ↔
    (e check_28e72d5853b2_12).area = .yes ∧ ∃ k, (e check_28e72d5853b2_12).category = some k ∧
      k ∉ check_28e72d5853b2_12.named := other_level_iff check_28e72d5853b2_12 e
example : tests check_28e72d5853b2_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十八条（节选）　市、县（区）人民政府发展改革部门应当会同工业和信息化、科技等部门及园区管理机构支持绿电制氢氨醇项目开发，推广氢能在能源、交通、冶金、化工等领域的应用，培育氢能产业链。
层级履行核对
-/
def check_97d706d20909_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "发展改革部门"), false, .duty, "会同工业和信息化、科技等部门及园区管理机构支持绿电制氢氨醇项目开发，推广氢能在能源、交通、冶金、化工等领域的应用，培育氢能产业链"⟩
theorem rule_97d706d20909_28 (e : Evidence) :
    review check_97d706d20909_28 e = .differentLevel ↔
    (e check_97d706d20909_28).area = .yes ∧ ∃ k, (e check_97d706d20909_28).category = some k ∧
      k ∉ check_97d706d20909_28.named := other_level_iff check_97d706d20909_28 e
example : tests check_97d706d20909_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十九条（节选）　市、县（区）人民政府应当合理布局废物回收网点和交易市场，提升再生资源回收行业规范化水平和规模化程度。
层级履行核对
-/
def check_1445905ad4fa_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "合理布局废物回收网点和交易市场，提升再生资源回收行业规范化水平和规模化程度"⟩
theorem rule_1445905ad4fa_19 (e : Evidence) :
    review check_1445905ad4fa_19 e = .differentLevel ↔
    (e check_1445905ad4fa_19).area = .yes ∧ ∃ k, (e check_1445905ad4fa_19).category = some k ∧
      k ∉ check_1445905ad4fa_19.named := other_level_iff check_1445905ad4fa_19 e
example : tests check_1445905ad4fa_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十条（节选）　市、县（区）人民政府应当按照绿色发展理念，科学编制乡村振兴战略实施规划，加强农村基础设施建设，改善农村人居环境，促进公共服务均等化，完善乡村治理体系，强化乡风文明建设，推动城乡融合绿色发展。
层级履行核对
-/
def check_1445905ad4fa_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照绿色发展理念，科学编制乡村振兴战略实施规划，加强农村基础设施建设，改善农村人居环境，促进公共服务均等化，完善乡村治理体系，强化乡风文明建设，推动城乡融合绿色发展"⟩
theorem rule_1445905ad4fa_20 (e : Evidence) :
    review check_1445905ad4fa_20 e = .differentLevel ↔
    (e check_1445905ad4fa_20).area = .yes ∧ ∃ k, (e check_1445905ad4fa_20).category = some k ∧
      k ∉ check_1445905ad4fa_20.named := other_level_iff check_1445905ad4fa_20 e
example : tests check_1445905ad4fa_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第七条（节选）　市、区（县）人民政府应当对在技术市场发展中做出突出贡献的单位和个人给予表彰和鼓励。
层级履行核对
-/
def check_c66e1fa99fdb_7 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "对在技术市场发展中做出突出贡献的单位和个人给予表彰和鼓励"⟩
theorem rule_c66e1fa99fdb_7 (e : Evidence) :
    review check_c66e1fa99fdb_7 e = .differentLevel ↔
    (e check_c66e1fa99fdb_7).area = .yes ∧ ∃ k, (e check_c66e1fa99fdb_7).category = some k ∧
      k ∉ check_c66e1fa99fdb_7.named := other_level_iff check_c66e1fa99fdb_7 e
example : tests check_c66e1fa99fdb_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第十五条（节选）　市、区（县）人民政府应当积极扶持发展农村技术市场，为农村经济社会发展提供综合配套技术服务。
层级履行核对
-/
def check_c66e1fa99fdb_15 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "积极扶持发展农村技术市场，为农村经济社会发展提供综合配套技术服务"⟩
theorem rule_c66e1fa99fdb_15 (e : Evidence) :
    review check_c66e1fa99fdb_15 e = .differentLevel ↔
    (e check_c66e1fa99fdb_15).area = .yes ∧ ∃ k, (e check_c66e1fa99fdb_15).category = some k ∧
      k ∉ check_c66e1fa99fdb_15.named := other_level_iff check_c66e1fa99fdb_15 e
example : tests check_c66e1fa99fdb_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第四条（节选）　市、区（县）人民政府负责公共场所的控制吸烟工作，保障控制吸烟工作的经费投入，将控制吸烟工作纳入城市社会管理事务并实行目标责任考核。
层级职责核对
-/
def check_6468c4915423_4 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .assignment, "公共场所的控制吸烟工作，保障控制吸烟工作的经费投入，将控制吸烟工作纳入城市社会管理事务并实行目标责任考核"⟩
theorem rule_6468c4915423_4 (e : Evidence) :
    review check_6468c4915423_4 e = .differentLevel ↔
    (e check_6468c4915423_4).area = .yes ∧ ∃ k, (e check_6468c4915423_4).category = some k ∧
      k ∉ check_6468c4915423_4.named := other_level_iff check_6468c4915423_4 e
example : tests check_6468c4915423_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十七条（节选）　市、县（区）人民政府及相关部门应当建立健全不文明行为的失信联合惩戒机制。
层级履行核对
-/
def check_c36ce0762149_37 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "相关部门"), true, .duty, "建立健全不文明行为的失信联合惩戒机制"⟩
theorem rule_c36ce0762149_37 (e : Evidence) :
    review check_c36ce0762149_37 e = .differentLevel ↔
    (e check_c36ce0762149_37).area = .yes ∧ ∃ k, (e check_c36ce0762149_37).category = some k ∧
      k ∉ check_c36ce0762149_37.named := other_level_iff check_c36ce0762149_37 e
example : tests check_c36ce0762149_37 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门应当支持和引导人民团体、行业协会商会、慈善组织和企业事业单位等社会力量参与诉求办理。
层级履行核对
-/
def check_2940e00c9d87_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "支持和引导人民团体、行业协会商会、慈善组织和企业事业单位等社会力量参与诉求办理"⟩
theorem rule_2940e00c9d87_27 (e : Evidence) :
    review check_2940e00c9d87_27 e = .differentLevel ↔
    (e check_2940e00c9d87_27).area = .yes ∧ ∃ k, (e check_2940e00c9d87_27).category = some k ∧
      k ∉ check_2940e00c9d87_27.named := other_level_iff check_2940e00c9d87_27 e
example : tests check_2940e00c9d87_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第二十条（节选）　市、县（区）人民政府应当推行节水灌溉方式和节水技术，对农业蓄水、输水工程采取必要的防渗措施，提高农业用水效率。
层级履行核对
-/
def check_87d5b40165a1_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推行节水灌溉方式和节水技术，对农业蓄水、输水工程采取必要的防渗措施，提高农业用水效率"⟩
theorem rule_87d5b40165a1_20 (e : Evidence) :
    review check_87d5b40165a1_20 e = .differentLevel ↔
    (e check_87d5b40165a1_20).area = .yes ∧ ∃ k, (e check_87d5b40165a1_20).category = some k ∧
      k ∉ check_87d5b40165a1_20.named := other_level_iff check_87d5b40165a1_20 e
example : tests check_87d5b40165a1_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第五条（节选）　市、县（区）人民政府水行政主管部门负责节约用水工作的统一管理和监督工作，制定节约用水政策，指导和推动节水型社会建设。
层级职责核对
-/
def check_10aa276102e6_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .assignment, "节约用水工作的统一管理和监督工作，制定节约用水政策，指导和推动节水型社会建设"⟩
theorem rule_10aa276102e6_5 (e : Evidence) :
    review check_10aa276102e6_5 e = .differentLevel ↔
    (e check_10aa276102e6_5).area = .yes ∧ ∃ k, (e check_10aa276102e6_5).category = some k ∧
      k ∉ check_10aa276102e6_5.named := other_level_iff check_10aa276102e6_5 e
example : tests check_10aa276102e6_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
