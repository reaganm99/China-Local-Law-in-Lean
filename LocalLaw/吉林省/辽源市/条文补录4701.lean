import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第三条（节选）　乡（镇）人民政府负责农村人居环境治理工作的具体组织实施，指导和督促村民委员会开展农村人居环境治理工作。
层级职责核对
-/
def check_b3804afb5945_3 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .assignment, "农村人居环境治理工作的具体组织实施，指导和督促村民委员会开展农村人居环境治理工作"⟩
theorem rule_b3804afb5945_3 (e : Evidence) :
    review check_b3804afb5945_3 e = .differentLevel ↔
    (e check_b3804afb5945_3).area = .yes ∧ ∃ k, (e check_b3804afb5945_3).category = some k ∧
      k ∉ check_b3804afb5945_3.named := other_level_iff check_b3804afb5945_3 e
example : tests check_b3804afb5945_3 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第五条（节选）　市、县（区）人民政府应当围绕地域特色和产业发展目标，组织编制冰雪产业发展规划，合理利用冰雪资源，防止生态破坏。
层级履行核对
-/
def check_da4e42fac18c_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "围绕地域特色和产业发展目标，组织编制冰雪产业发展规划，合理利用冰雪资源，防止生态破坏"⟩
theorem rule_da4e42fac18c_5 (e : Evidence) :
    review check_da4e42fac18c_5 e = .differentLevel ↔
    (e check_da4e42fac18c_5).area = .yes ∧ ∃ k, (e check_da4e42fac18c_5).category = some k ∧
      k ∉ check_da4e42fac18c_5.named := other_level_iff check_da4e42fac18c_5 e
example : tests check_da4e42fac18c_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第八条（节选）　市、县（区）人民政府及有关部门应当结合气候、地貌和生态等自然资源，综合评估地形坡度、雪质条件、水源保障、交通便捷性等因素，科学选址，合理布局，建设相应规模的滑雪场。
层级履行核对
-/
def check_da4e42fac18c_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "结合气候、地貌和生态等自然资源，综合评估地形坡度、雪质条件、水源保障、交通便捷性等因素，科学选址，合理布局，建设相应规模的滑雪场"⟩
theorem rule_da4e42fac18c_8 (e : Evidence) :
    review check_da4e42fac18c_8 e = .differentLevel ↔
    (e check_da4e42fac18c_8).area = .yes ∧ ∃ k, (e check_da4e42fac18c_8).category = some k ∧
      k ∉ check_da4e42fac18c_8.named := other_level_iff check_da4e42fac18c_8 e
example : tests check_da4e42fac18c_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十一条（节选）　市、县（区）人民政府应当调动社会力量参与冰雪场地设施建设运营，提高场地设施利用率。
层级履行核对
-/
def check_da4e42fac18c_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "调动社会力量参与冰雪场地设施建设运营，提高场地设施利用率"⟩
theorem rule_da4e42fac18c_11 (e : Evidence) :
    review check_da4e42fac18c_11 e = .differentLevel ↔
    (e check_da4e42fac18c_11).area = .yes ∧ ∃ k, (e check_da4e42fac18c_11).category = some k ∧
      k ∉ check_da4e42fac18c_11.named := other_level_iff check_da4e42fac18c_11 e
example : tests check_da4e42fac18c_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十一条（节选）　市、县（区）人民政府应当将冰雪运动融入全国及全省赛事，建立赛事合作机制，明确流程和标准，支持社会力量申办赛事活动，引导公众参与各类竞技赛事活动。
层级履行核对
-/
def check_da4e42fac18c_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将冰雪运动融入全国及全省赛事，建立赛事合作机制，明确流程和标准，支持社会力量申办赛事活动，引导公众参与各类竞技赛事活动"⟩
theorem rule_da4e42fac18c_21 (e : Evidence) :
    review check_da4e42fac18c_21 e = .differentLevel ↔
    (e check_da4e42fac18c_21).area = .yes ∧ ∃ k, (e check_da4e42fac18c_21).category = some k ∧
      k ∉ check_da4e42fac18c_21.named := other_level_iff check_da4e42fac18c_21 e
example : tests check_da4e42fac18c_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十二条（节选）　市、县（区）人民政府应当依托社会组织和学校开展冰雪文化创意活动，利用全市自然资源和历史、民俗等人文资源，举办冰雪主题会展活动。
层级履行核对
-/
def check_da4e42fac18c_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托社会组织和学校开展冰雪文化创意活动，利用全市自然资源和历史、民俗等人文资源，举办冰雪主题会展活动"⟩
theorem rule_da4e42fac18c_22 (e : Evidence) :
    review check_da4e42fac18c_22 e = .differentLevel ↔
    (e check_da4e42fac18c_22).area = .yes ∧ ∃ k, (e check_da4e42fac18c_22).category = some k ∧
      k ∉ check_da4e42fac18c_22.named := other_level_iff check_da4e42fac18c_22 e
example : tests check_da4e42fac18c_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十四条（节选）　市、县（区）人民政府及有关部门应当落实国家和省规定的税收优惠和行政事业性收费减免政策等激励措施。
层级履行核对
-/
def check_da4e42fac18c_44 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "落实国家和省规定的税收优惠和行政事业性收费减免政策等激励措施"⟩
theorem rule_da4e42fac18c_44 (e : Evidence) :
    review check_da4e42fac18c_44 e = .differentLevel ↔
    (e check_da4e42fac18c_44).area = .yes ∧ ∃ k, (e check_da4e42fac18c_44).category = some k ∧
      k ∉ check_da4e42fac18c_44.named := other_level_iff check_da4e42fac18c_44 e
example : tests check_da4e42fac18c_44 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十六条（节选）　市、县（区）人民政府应当利用本行政区域内闲置资源，作为城乡社区综合服务设施。
层级履行核对
-/
def check_81363e7a7b78_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "利用本行政区域内闲置资源，作为城乡社区综合服务设施"⟩
theorem rule_81363e7a7b78_16 (e : Evidence) :
    review check_81363e7a7b78_16 e = .differentLevel ↔
    (e check_81363e7a7b78_16).area = .yes ∧ ∃ k, (e check_81363e7a7b78_16).category = some k ∧
      k ∉ check_81363e7a7b78_16.named := other_level_iff check_81363e7a7b78_16 e
example : tests check_81363e7a7b78_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十七条（节选）　市、县（区）人民政府应当运用互联网、物联网、大数据、云平台、人工智能等现代信息技术，整合既有城乡社区信息资源，建立统一的城乡社区公共服务信息平台，实现互联互通、信息共享，促进智慧社区建设。
层级履行核对
-/
def check_81363e7a7b78_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "运用互联网、物联网、大数据、云平台、人工智能等现代信息技术，整合既有城乡社区信息资源，建立统一的城乡社区公共服务信息平台，实现互联互通、信息共享，促进智慧社区建设"⟩
theorem rule_81363e7a7b78_27 (e : Evidence) :
    review check_81363e7a7b78_27 e = .differentLevel ↔
    (e check_81363e7a7b78_27).area = .yes ∧ ∃ k, (e check_81363e7a7b78_27).category = some k ∧
      k ∉ check_81363e7a7b78_27.named := other_level_iff check_81363e7a7b78_27 e
example : tests check_81363e7a7b78_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十七条（节选）　市、县（区）人民政府环境卫生主管部门应当为生活垃圾分类投放管理责任人提供指导与服务，提升生活垃圾分类管理效果。
层级履行核对
-/
def check_1b2583f55ed4_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "环境卫生主管部门"), false, .duty, "为生活垃圾分类投放管理责任人提供指导与服务，提升生活垃圾分类管理效果"⟩
theorem rule_1b2583f55ed4_17 (e : Evidence) :
    review check_1b2583f55ed4_17 e = .differentLevel ↔
    (e check_1b2583f55ed4_17).area = .yes ∧ ∃ k, (e check_1b2583f55ed4_17).category = some k ∧
      k ∉ check_1b2583f55ed4_17.named := other_level_iff check_1b2583f55ed4_17 e
example : tests check_1b2583f55ed4_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第六条（节选）　市、县、区人民政府应当设立水源保护专项资金或者增加水源保护方面的财政经费，用于水源保护的项目和补偿机制建设以及污染防治和监督管理工作。
层级履行核对
-/
def check_84ac870ae1df_6 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "设立水源保护专项资金或者增加水源保护方面的财政经费，用于水源保护的项目和补偿机制建设以及污染防治和监督管理工作"⟩
theorem rule_84ac870ae1df_6 (e : Evidence) :
    review check_84ac870ae1df_6 e = .differentLevel ↔
    (e check_84ac870ae1df_6).area = .yes ∧ ∃ k, (e check_84ac870ae1df_6).category = some k ∧
      k ∉ check_84ac870ae1df_6.named := other_level_iff check_84ac870ae1df_6 e
example : tests check_84ac870ae1df_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十四条（节选）　市、县、区人民政府应当在保护区、准保护区采用工程措施或建造水源涵养林、人工湿地等生态保护措施，防止水污染物直接排入水源。
层级履行核对
-/
def check_84ac870ae1df_14 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "在保护区、准保护区采用工程措施或建造水源涵养林、人工湿地等生态保护措施，防止水污染物直接排入水源"⟩
theorem rule_84ac870ae1df_14 (e : Evidence) :
    review check_84ac870ae1df_14 e = .differentLevel ↔
    (e check_84ac870ae1df_14).area = .yes ∧ ∃ k, (e check_84ac870ae1df_14).category = some k ∧
      k ∉ check_84ac870ae1df_14.named := other_level_iff check_84ac870ae1df_14 e
example : tests check_84ac870ae1df_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十六条（节选）　市、县、区人民政府应当组织生态环境、水行政以及其他有关部门，整合水源的水环境质量监测资源，科学确定监测范围、项目和位置，加强水环境质量预警系统平台建设。
层级履行核对
-/
def check_84ac870ae1df_26 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "组织生态环境、水行政以及其他有关部门，整合水源的水环境质量监测资源，科学确定监测范围、项目和位置，加强水环境质量预警系统平台建设"⟩
theorem rule_84ac870ae1df_26 (e : Evidence) :
    review check_84ac870ae1df_26 e = .differentLevel ↔
    (e check_84ac870ae1df_26).area = .yes ∧ ∃ k, (e check_84ac870ae1df_26).category = some k ∧
      k ∉ check_84ac870ae1df_26.named := other_level_iff check_84ac870ae1df_26 e
example : tests check_84ac870ae1df_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十一条（节选）　市、县、区人民政府应当组织制定水源污染事故应急处置预案，建立或者确定应急救援队伍，配备应急救援设施、设备。
层级履行核对
-/
def check_84ac870ae1df_31 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "组织制定水源污染事故应急处置预案，建立或者确定应急救援队伍，配备应急救援设施、设备"⟩
theorem rule_84ac870ae1df_31 (e : Evidence) :
    review check_84ac870ae1df_31 e = .differentLevel ↔
    (e check_84ac870ae1df_31).area = .yes ∧ ∃ k, (e check_84ac870ae1df_31).category = some k ∧
      k ∉ check_84ac870ae1df_31.named := other_level_iff check_84ac870ae1df_31 e
example : tests check_84ac870ae1df_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
