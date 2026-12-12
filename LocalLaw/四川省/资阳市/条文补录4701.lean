import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十六条（节选）　市、区人民政府应当在纳入保护专项规划的山体设立保护界碑或者标志，标明保护范围、责任主体和举报方式。
层级履行核对
-/
def check_a770aac2e55d_16 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在纳入保护专项规划的山体设立保护界碑或者标志，标明保护范围、责任主体和举报方式"⟩
theorem rule_a770aac2e55d_16 (e : Evidence) :
    review check_a770aac2e55d_16 e = .differentLevel ↔
    (e check_a770aac2e55d_16).area = .yes ∧ ∃ k, (e check_a770aac2e55d_16).category = some k ∧
      k ∉ check_a770aac2e55d_16.named := other_level_iff check_a770aac2e55d_16 e
example : tests check_a770aac2e55d_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十条（节选）　市、县（区）人民政府有关部门应当严格执行省级部门编制的涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。
层级履行核对
-/
def check_e2b28ad575cd_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), false, .duty, "严格执行省级部门编制的涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单"⟩
theorem rule_e2b28ad575cd_20 (e : Evidence) :
    review check_e2b28ad575cd_20 e = .differentLevel ↔
    (e check_e2b28ad575cd_20).area = .yes ∧ ∃ k, (e check_e2b28ad575cd_20).category = some k ∧
      k ∉ check_e2b28ad575cd_20.named := other_level_iff check_e2b28ad575cd_20 e
example : tests check_e2b28ad575cd_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十七条（节选）　市、县（区）人民政府应当依法统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息。
层级履行核对
-/
def check_e2b28ad575cd_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依法统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息"⟩
theorem rule_e2b28ad575cd_27 (e : Evidence) :
    review check_e2b28ad575cd_27 e = .differentLevel ↔
    (e check_e2b28ad575cd_27).area = .yes ∧ ∃ k, (e check_e2b28ad575cd_27).category = some k ∧
      k ∉ check_e2b28ad575cd_27.named := other_level_iff check_e2b28ad575cd_27 e
example : tests check_e2b28ad575cd_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当持续推进投资项目审批制度改革。
层级履行核对
-/
def check_e2b28ad575cd_35 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "持续推进投资项目审批制度改革"⟩
theorem rule_e2b28ad575cd_35 (e : Evidence) :
    review check_e2b28ad575cd_35 e = .differentLevel ↔
    (e check_e2b28ad575cd_35).area = .yes ∧ ∃ k, (e check_e2b28ad575cd_35).category = some k ∧
      k ∉ check_e2b28ad575cd_35.named := other_level_iff check_e2b28ad575cd_35 e
example : tests check_e2b28ad575cd_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十一条（节选）　市、县（区）人民政府及其有关部门应当通过信息化政务服务平台、社交平台、电话、短信或者人工上门等提醒方式，为市场主体提供办事节点、证照临期、风险预警等方面的提醒服务，为市场主体及时办理手续、提前获知信息提供便利。
层级履行核对
-/
def check_e2b28ad575cd_41 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "通过信息化政务服务平台、社交平台、电话、短信或者人工上门等提醒方式，为市场主体提供办事节点、证照临期、风险预警等方面的提醒服务，为市场主体及时办理手续、提前获知信息提供便利"⟩
theorem rule_e2b28ad575cd_41 (e : Evidence) :
    review check_e2b28ad575cd_41 e = .differentLevel ↔
    (e check_e2b28ad575cd_41).area = .yes ∧ ∃ k, (e check_e2b28ad575cd_41).category = some k ∧
      k ∉ check_e2b28ad575cd_41.named := other_level_iff check_e2b28ad575cd_41 e
example : tests check_e2b28ad575cd_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第九条（节选）　市、县（区）人民政府应当对农贸市场管理工作中成绩显著的单位和个人，按照有关规定给予表扬或者奖励。
层级履行核对
-/
def check_7783ed141a44_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对农贸市场管理工作中成绩显著的单位和个人，按照有关规定给予表扬或者奖励"⟩
theorem rule_7783ed141a44_9 (e : Evidence) :
    review check_7783ed141a44_9 e = .differentLevel ↔
    (e check_7783ed141a44_9).area = .yes ∧ ∃ k, (e check_7783ed141a44_9).category = some k ∧
      k ∉ check_7783ed141a44_9.named := other_level_iff check_7783ed141a44_9 e
example : tests check_7783ed141a44_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十三条（节选）　市、县（区）人民政府应当安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建。
层级履行核对
-/
def check_7783ed141a44_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建"⟩
theorem rule_7783ed141a44_13 (e : Evidence) :
    review check_7783ed141a44_13 e = .differentLevel ↔
    (e check_7783ed141a44_13).area = .yes ∧ ∃ k, (e check_7783ed141a44_13).category = some k ∧
      k ∉ check_7783ed141a44_13.named := other_level_iff check_7783ed141a44_13 e
example : tests check_7783ed141a44_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第七条（节选）　市、县（区）人民政府应当有序推进机动车停车服务、管理和执法的智能化、信息化建设。
层级履行核对
-/
def check_be2d2b58c510_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "有序推进机动车停车服务、管理和执法的智能化、信息化建设"⟩
theorem rule_be2d2b58c510_7 (e : Evidence) :
    review check_be2d2b58c510_7 e = .differentLevel ↔
    (e check_be2d2b58c510_7).area = .yes ∧ ∃ k, (e check_be2d2b58c510_7).category = some k ∧
      k ∉ check_be2d2b58c510_7.named := other_level_iff check_be2d2b58c510_7 e
example : tests check_be2d2b58c510_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十条（节选）　市、县（区）人民政府可以在未划分物业服务区域的老旧小区探索实施区域整合，在业主自愿前提下，选择专业物业服务人进驻，根据实际情况采取相应物业管理模式，开展分项委托服务，并给予政策扶持和资金补助。
层级权限核对
-/
def check_8a1feecfd901_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "在未划分物业服务区域的老旧小区探索实施区域整合，在业主自愿前提下，选择专业物业服务人进驻，根据实际情况采取相应物业管理模式，开展分项委托服务，并给予政策扶持和资金补助"⟩
theorem rule_8a1feecfd901_40 (e : Evidence) :
    review check_8a1feecfd901_40 e = .differentLevel ↔
    (e check_8a1feecfd901_40).area = .yes ∧ ∃ k, (e check_8a1feecfd901_40).category = some k ∧
      k ∉ check_8a1feecfd901_40.named := other_level_iff check_8a1feecfd901_40 e
example : tests check_8a1feecfd901_40 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
