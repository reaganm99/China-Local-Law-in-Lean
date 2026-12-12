import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内传统村落保护工作，将其纳入本级国民经济和社会发展规划，建立传统村落保护工作协调机制。
层级职责核对
-/
def check_1e79e6de61e2_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内传统村落保护工作，将其纳入本级国民经济和社会发展规划，建立传统村落保护工作协调机制"⟩
theorem rule_1e79e6de61e2_4 (e : Evidence) :
    review check_1e79e6de61e2_4 e = .differentLevel ↔
    (e check_1e79e6de61e2_4).area = .yes ∧ ∃ k, (e check_1e79e6de61e2_4).category = some k ∧
      k ∉ check_1e79e6de61e2_4.named := other_level_iff check_1e79e6de61e2_4 e
example : tests check_1e79e6de61e2_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将传统村落纳入旅游品牌战略，开展保护性旅游开发，在延续传统生产生活方式的基础上培育特色产业，促进传统村落与当地经济社会同步发展，激发传统村落的生机与活力。
层级履行核对
-/
def check_1e79e6de61e2_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将传统村落纳入旅游品牌战略，开展保护性旅游开发，在延续传统生产生活方式的基础上培育特色产业，促进传统村落与当地经济社会同步发展，激发传统村落的生机与活力"⟩
theorem rule_1e79e6de61e2_23 (e : Evidence) :
    review check_1e79e6de61e2_23 e = .differentLevel ↔
    (e check_1e79e6de61e2_23).area = .yes ∧ ∃ k, (e check_1e79e6de61e2_23).category = some k ∧
      k ∉ check_1e79e6de61e2_23.named := other_level_iff check_1e79e6de61e2_23 e
example : tests check_1e79e6de61e2_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当以长江安庆段、江淮运河安庆段、生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域为重点，加强对固体废物非法倾倒、填埋、堆放、弃置、处理的排查整治和联防联控，依法打击违法行为；
层级履行核对
-/
def check_2460bbe74fb5_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "以长江安庆段、江淮运河安庆段、生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域为重点，加强对固体废物非法倾倒、填埋、堆放、弃置、处理的排查整治和联防联控，依法打击违法行为"⟩
theorem rule_2460bbe74fb5_31 (e : Evidence) :
    review check_2460bbe74fb5_31 e = .differentLevel ↔
    (e check_2460bbe74fb5_31).area = .yes ∧ ∃ k, (e check_2460bbe74fb5_31).category = some k ∧
      k ∉ check_2460bbe74fb5_31.named := other_level_iff check_2460bbe74fb5_31 e
example : tests check_2460bbe74fb5_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第五条（节选）　市、县（市、区）人民政府应当大力发展绿色交通，持续推进公共交通用车、小客车、载货汽车、工程机械和船舶新能源化，加强充电桩、岸电、加氢站等配套设施建设。
层级履行核对
-/
def check_610e69c3c7a6_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力发展绿色交通，持续推进公共交通用车、小客车、载货汽车、工程机械和船舶新能源化，加强充电桩、岸电、加氢站等配套设施建设"⟩
theorem rule_610e69c3c7a6_5 (e : Evidence) :
    review check_610e69c3c7a6_5 e = .differentLevel ↔
    (e check_610e69c3c7a6_5).area = .yes ∧ ∃ k, (e check_610e69c3c7a6_5).category = some k ∧
      k ∉ check_610e69c3c7a6_5.named := other_level_iff check_610e69c3c7a6_5 e
example : tests check_610e69c3c7a6_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第九条（节选）　市、县（市、区）人民政府可以根据大气环境质量状况，确定高排放机动车禁止行驶的区域、时段，划定高排放非道路移动机械的禁用区域，并向社会公布。
层级权限核对
-/
def check_610e69c3c7a6_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "根据大气环境质量状况，确定高排放机动车禁止行驶的区域、时段，划定高排放非道路移动机械的禁用区域，并向社会公布"⟩
theorem rule_610e69c3c7a6_9 (e : Evidence) :
    review check_610e69c3c7a6_9 e = .differentLevel ↔
    (e check_610e69c3c7a6_9).area = .yes ∧ ∃ k, (e check_610e69c3c7a6_9).category = some k ∧
      k ∉ check_610e69c3c7a6_9.named := other_level_iff check_610e69c3c7a6_9 e
example : tests check_610e69c3c7a6_9 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
