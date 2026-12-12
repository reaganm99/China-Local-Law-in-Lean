import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十五条（节选）　市和县（市、区）人民政府应当发挥祖籍江门的华侨华人人数众多的优势，在平等、互利、自愿的基础上，构建国际友好城市网络，提高江门的城市知名度和美誉度。
层级履行核对
-/
def check_145441482432_15 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥祖籍江门的华侨华人人数众多的优势，在平等、互利、自愿的基础上，构建国际友好城市网络，提高江门的城市知名度和美誉度"⟩
theorem rule_145441482432_15 (e : Evidence) :
    review check_145441482432_15 e = .differentLevel ↔
    (e check_145441482432_15).area = .yes ∧ ∃ k, (e check_145441482432_15).category = some k ∧
      k ∉ check_145441482432_15.named := other_level_iff check_145441482432_15 e
example : tests check_145441482432_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第四条（节选）　市、区人民政府负责本行政区域内山体保护工作，将山体保护工作纳入国民经济和社会发展规划，建立山体保护目标责任制和考核评价制度，保障山体保护工作所需的经费。
层级职责核对
-/
def check_9579775e6cac_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .assignment, "本行政区域内山体保护工作，将山体保护工作纳入国民经济和社会发展规划，建立山体保护目标责任制和考核评价制度，保障山体保护工作所需的经费"⟩
theorem rule_9579775e6cac_4 (e : Evidence) :
    review check_9579775e6cac_4 e = .differentLevel ↔
    (e check_9579775e6cac_4).area = .yes ∧ ∃ k, (e check_9579775e6cac_4).category = some k ∧
      k ∉ check_9579775e6cac_4.named := other_level_iff check_9579775e6cac_4 e
example : tests check_9579775e6cac_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十八条（节选）　县级人民政府城市管理主管部门负责制定招牌设置规范，并向社会公布。
层级职责核对
-/
def check_4b2525276af1_28 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "城市管理主管部门"), false, .assignment, "制定招牌设置规范，并向社会公布"⟩
theorem rule_4b2525276af1_28 (e : Evidence) :
    review check_4b2525276af1_28 e = .differentLevel ↔
    (e check_4b2525276af1_28).area = .yes ∧ ∃ k, (e check_4b2525276af1_28).category = some k ∧
      k ∉ check_4b2525276af1_28.named := other_level_iff check_4b2525276af1_28 e
example : tests check_4b2525276af1_28 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内扬尘污染防治工作，将扬尘污染防治工作经费纳入本级财政预算，制定扬尘污染防治工作方案，建立健全扬尘污染防治统筹协调和长效管理机制。
层级职责核对
-/
def check_03891d383d89_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内扬尘污染防治工作，将扬尘污染防治工作经费纳入本级财政预算，制定扬尘污染防治工作方案，建立健全扬尘污染防治统筹协调和长效管理机制"⟩
theorem rule_03891d383d89_5 (e : Evidence) :
    review check_03891d383d89_5 e = .differentLevel ↔
    (e check_03891d383d89_5).area = .yes ∧ ∃ k, (e check_03891d383d89_5).category = some k ∧
      k ∉ check_03891d383d89_5.named := other_level_iff check_03891d383d89_5 e
example : tests check_03891d383d89_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当组织气象主管机构和应急管理、民政、自然资源、住房城乡建设、交通运输、水利等部门以及专家团队，根据调查评估报告，对灾害发生原因和过程、应急处置成效和不足等情况进行综合分析，明确部门职责、排除灾害隐患，完善气象灾害应急预案，修复或者加固气象灾害防御设施，提高气象灾害防御能力。
层级履行核对
-/
def check_253c90111840_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织气象主管机构和应急管理、民政、自然资源、住房城乡建设、交通运输、水利等部门以及专家团队，根据调查评估报告，对灾害发生原因和过程、应急处置成效和不足等情况进行综合分析，明确部门职责、排除灾害隐患，完善气象灾害应急预案，修复或者加固气象灾害防御设施，提高气象灾害防御能力"⟩
theorem rule_253c90111840_38 (e : Evidence) :
    review check_253c90111840_38 e = .differentLevel ↔
    (e check_253c90111840_38).area = .yes ∧ ∃ k, (e check_253c90111840_38).category = some k ∧
      k ∉ check_253c90111840_38.named := other_level_iff check_253c90111840_38 e
example : tests check_253c90111840_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第十二条（节选）　市人民政府生态环境主管部门应当监测河（段）断面水质，向社会公开河（段）长责任目标完成情况；
层级履行核对
-/
def check_ed93aaefa81e_12 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .duty, "监测河（段）断面水质，向社会公开河（段）长责任目标完成情况"⟩
theorem rule_ed93aaefa81e_12 (e : Evidence) :
    review check_ed93aaefa81e_12 e = .differentLevel ↔
    (e check_ed93aaefa81e_12).area = .yes ∧ ∃ k, (e check_ed93aaefa81e_12).category = some k ∧
      k ∉ check_ed93aaefa81e_12.named := other_level_iff check_ed93aaefa81e_12 e
example : tests check_ed93aaefa81e_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
