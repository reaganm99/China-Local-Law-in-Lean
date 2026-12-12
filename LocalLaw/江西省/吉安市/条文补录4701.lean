import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立并逐步推广使用物业管理信息服务平台，用于业主决策电子投票、物业管理相关信息公开和物业管理纠纷投诉处理等，引导业主参与公共事务、开展协商活动，推动物业管理主管部门、物业服务企业、业主委员会采用信息化、智能化技术提升物业服务质量和监督管理水平。
层级履行核对
-/
def check_a557d4ea7abe_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立并逐步推广使用物业管理信息服务平台，用于业主决策电子投票、物业管理相关信息公开和物业管理纠纷投诉处理等，引导业主参与公共事务、开展协商活动，推动物业管理主管部门、物业服务企业、业主委员会采用信息化、智能化技术提升物业服务质量和监督管理水平"⟩
theorem rule_a557d4ea7abe_6 (e : Evidence) :
    review check_a557d4ea7abe_6 e = .differentLevel ↔
    (e check_a557d4ea7abe_6).area = .yes ∧ ∃ k, (e check_a557d4ea7abe_6).category = some k ∧
      k ∉ check_a557d4ea7abe_6.named := other_level_iff check_a557d4ea7abe_6 e
example : tests check_a557d4ea7abe_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十一条（节选）　市、县（市、区）人民政府民政部门应当会同发展改革、自然资源、住房和城乡建设、生态环境、文广新旅、林业等部门，根据本行政区域国土空间总体规划，结合人口、土地、交通、环境等因素，编制殡葬设施建设专项规划，报本级人民政府批准。
层级履行核对
-/
def check_2015f1aeed8e_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "民政部门"), false, .duty, "会同发展改革、自然资源、住房和城乡建设、生态环境、文广新旅、林业等部门，根据本行政区域国土空间总体规划，结合人口、土地、交通、环境等因素，编制殡葬设施建设专项规划，报本级人民政府批准"⟩
theorem rule_2015f1aeed8e_11 (e : Evidence) :
    review check_2015f1aeed8e_11 e = .differentLevel ↔
    (e check_2015f1aeed8e_11).area = .yes ∧ ∃ k, (e check_2015f1aeed8e_11).category = some k ∧
      k ∉ check_2015f1aeed8e_11.named := other_level_iff check_2015f1aeed8e_11 e
example : tests check_2015f1aeed8e_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第八条（节选）　市、县（市、区）人民政府应当按照本行政区域水污染防治规划，制定水库水质限期达标规划和年度保护目标及施行计划，每年向本级人民代表大会或者其常务委员会报告水库水质保护目标完成情况，并向社会公开。
层级履行核对
-/
def check_63b72d68c5c6_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照本行政区域水污染防治规划，制定水库水质限期达标规划和年度保护目标及施行计划，每年向本级人民代表大会或者其常务委员会报告水库水质保护目标完成情况，并向社会公开"⟩
theorem rule_63b72d68c5c6_8 (e : Evidence) :
    review check_63b72d68c5c6_8 e = .differentLevel ↔
    (e check_63b72d68c5c6_8).area = .yes ∧ ∃ k, (e check_63b72d68c5c6_8).category = some k ∧
      k ∉ check_63b72d68c5c6_8.named := other_level_iff check_63b72d68c5c6_8 e
example : tests check_63b72d68c5c6_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十一条（节选）　市、县（市、区）人民政府应当对水库水质保护工作中做出显著成绩的单位或者个人给予表彰奖励。
层级履行核对
-/
def check_63b72d68c5c6_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对水库水质保护工作中做出显著成绩的单位或者个人给予表彰奖励"⟩
theorem rule_63b72d68c5c6_11 (e : Evidence) :
    review check_63b72d68c5c6_11 e = .differentLevel ↔
    (e check_63b72d68c5c6_11).area = .yes ∧ ∃ k, (e check_63b72d68c5c6_11).category = some k ∧
      k ∉ check_63b72d68c5c6_11.named := other_level_iff check_63b72d68c5c6_11 e
example : tests check_63b72d68c5c6_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十九条（节选）　市、县（市、区）人民政府水行政主管部门应当在水库库区显著位置设立库长公示牌，公布水库库长姓名、职务、职责、联系方式等内容。
层级履行核对
-/
def check_63b72d68c5c6_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "在水库库区显著位置设立库长公示牌，公布水库库长姓名、职务、职责、联系方式等内容"⟩
theorem rule_63b72d68c5c6_29 (e : Evidence) :
    review check_63b72d68c5c6_29 e = .differentLevel ↔
    (e check_63b72d68c5c6_29).area = .yes ∧ ∃ k, (e check_63b72d68c5c6_29).category = some k ∧
      k ∉ check_63b72d68c5c6_29.named := other_level_iff check_63b72d68c5c6_29 e
example : tests check_63b72d68c5c6_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
