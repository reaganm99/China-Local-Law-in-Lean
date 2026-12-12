import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第四条（节选）　市、县（市、区）人民政府应当对本行政区域内农村供水用水承担主体责任，加强对农村供水用水工作的领导，建立和完善农村供水用水管理机制体制，研究处理和协调解决重大问题，将农村供水纳入国民经济和社会发展规划，建立与农村供水用水事业发展相适应的投入机制，农村供水用水工作所需经费列入本级财政预算。
层级履行核对
-/
def check_0f646405c291_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对本行政区域内农村供水用水承担主体责任，加强对农村供水用水工作的领导，建立和完善农村供水用水管理机制体制，研究处理和协调解决重大问题，将农村供水纳入国民经济和社会发展规划，建立与农村供水用水事业发展相适应的投入机制，农村供水用水工作所需经费列入本级财政预算"⟩
theorem rule_0f646405c291_4 (e : Evidence) :
    review check_0f646405c291_4 e = .differentLevel ↔
    (e check_0f646405c291_4).area = .yes ∧ ∃ k, (e check_0f646405c291_4).category = some k ∧
      k ∉ check_0f646405c291_4.named := other_level_iff check_0f646405c291_4 e
example : tests check_0f646405c291_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当健全城市服务功能，科学规划，合理布局，建设满足城乡居民所需要的专业市场或者综合市场。
层级履行核对
-/
def check_acb4bdf41d93_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "健全城市服务功能，科学规划，合理布局，建设满足城乡居民所需要的专业市场或者综合市场"⟩
theorem rule_acb4bdf41d93_22 (e : Evidence) :
    review check_acb4bdf41d93_22 e = .differentLevel ↔
    (e check_acb4bdf41d93_22).area = .yes ∧ ∃ k, (e check_acb4bdf41d93_22).category = some k ∧
      k ∉ check_acb4bdf41d93_22.named := other_level_iff check_acb4bdf41d93_22 e
example : tests check_acb4bdf41d93_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励、支持采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染。
层级履行核对
-/
def check_9baf11b4df71_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭，鼓励、支持采取清洁低碳能源、集中供热替代等措施防治燃用散煤造成大气污染"⟩
theorem rule_9baf11b4df71_21 (e : Evidence) :
    review check_9baf11b4df71_21 e = .differentLevel ↔
    (e check_9baf11b4df71_21).area = .yes ∧ ∃ k, (e check_9baf11b4df71_21).category = some k ∧
      k ∉ check_9baf11b4df71_21.named := other_level_iff check_9baf11b4df71_21 e
example : tests check_9baf11b4df71_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当优化城市总体规划和道路交通专项规划，完善城市道路网络，推进智慧交通建设，加强交通精细化管理，提高城市通行效能，减少机动车怠速或者低速行驶造成的污染。
层级履行核对
-/
def check_9baf11b4df71_37 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化城市总体规划和道路交通专项规划，完善城市道路网络，推进智慧交通建设，加强交通精细化管理，提高城市通行效能，减少机动车怠速或者低速行驶造成的污染"⟩
theorem rule_9baf11b4df71_37 (e : Evidence) :
    review check_9baf11b4df71_37 e = .differentLevel ↔
    (e check_9baf11b4df71_37).area = .yes ∧ ∃ k, (e check_9baf11b4df71_37).category = some k ∧
      k ∉ check_9baf11b4df71_37.named := other_level_iff check_9baf11b4df71_37 e
example : tests check_9baf11b4df71_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十条（节选）　市、县（市、区）人民政府应当巩固提升退耕还林成果，持续实施林业重点工程，全面推进国土绿化，不断提高林草覆盖率。
层级履行核对
-/
def check_9baf11b4df71_40 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "巩固提升退耕还林成果，持续实施林业重点工程，全面推进国土绿化，不断提高林草覆盖率"⟩
theorem rule_9baf11b4df71_40 (e : Evidence) :
    review check_9baf11b4df71_40 e = .differentLevel ↔
    (e check_9baf11b4df71_40).area = .yes ∧ ∃ k, (e check_9baf11b4df71_40).category = some k ∧
      k ∉ check_9baf11b4df71_40.named := other_level_iff check_9baf11b4df71_40 e
example : tests check_9baf11b4df71_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第九条（节选）　市人民政府应当依法划定保护范围，设置保护标志和界碑。
层级履行核对
-/
def check_f598022aefb8_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "依法划定保护范围，设置保护标志和界碑"⟩
theorem rule_f598022aefb8_9 (e : Evidence) :
    review check_f598022aefb8_9 e = .differentLevel ↔
    (e check_f598022aefb8_9).area = .yes ∧ ∃ k, (e check_f598022aefb8_9).category = some k ∧
      k ∉ check_f598022aefb8_9.named := other_level_iff check_f598022aefb8_9 e
example : tests check_f598022aefb8_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十条（节选）　市、县（市、区）人民政府应当依托全省统一的网上中介服务平台，为委托人、中介服务机构开展中介服务活动提供信息公开、机构入驻、自主交易、信用评价、投诉受理等综合性服务。
层级履行核对
-/
def check_46148f3ee559_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托全省统一的网上中介服务平台，为委托人、中介服务机构开展中介服务活动提供信息公开、机构入驻、自主交易、信用评价、投诉受理等综合性服务"⟩
theorem rule_46148f3ee559_10 (e : Evidence) :
    review check_46148f3ee559_10 e = .differentLevel ↔
    (e check_46148f3ee559_10).area = .yes ∧ ∃ k, (e check_46148f3ee559_10).category = some k ∧
      k ∉ check_46148f3ee559_10.named := other_level_iff check_46148f3ee559_10 e
example : tests check_46148f3ee559_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
