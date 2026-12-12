import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十三条（节选）　市、县（区）人民政府应当安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建；
层级履行核对
-/
def check_713f456be461_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "安排农贸市场建设资金，用于支持农贸市场新建、改建、扩建"⟩
theorem rule_713f456be461_13 (e : Evidence) :
    review check_713f456be461_13 e = .differentLevel ↔
    (e check_713f456be461_13).area = .yes ∧ ∃ k, (e check_713f456be461_13).category = some k ∧
      k ∉ check_713f456be461_13.named := other_level_iff check_713f456be461_13 e
example : tests check_713f456be461_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十三条（节选）　市、县（区）人民政府应当结合老旧小区改造、城市公共空间治理等工作，逐步对超过设计使用年限、材质落后、不符合城市容貌标准的老旧管线进行更新改造。
层级履行核对
-/
def check_2321b96cf4fd_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "结合老旧小区改造、城市公共空间治理等工作，逐步对超过设计使用年限、材质落后、不符合城市容貌标准的老旧管线进行更新改造"⟩
theorem rule_2321b96cf4fd_33 (e : Evidence) :
    review check_2321b96cf4fd_33 e = .differentLevel ↔
    (e check_2321b96cf4fd_33).area = .yes ∧ ∃ k, (e check_2321b96cf4fd_33).category = some k ∧
      k ∉ check_2321b96cf4fd_33.named := other_level_iff check_2321b96cf4fd_33 e
example : tests check_2321b96cf4fd_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十条（节选）　市、县人民政府应当规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用。
层级履行核对
-/
def check_b1c05b6a9296_20 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "规划、建设专用的建筑垃圾和工程渣土处置场，规范处置行为，推进资源综合利用"⟩
theorem rule_b1c05b6a9296_20 (e : Evidence) :
    review check_b1c05b6a9296_20 e = .differentLevel ↔
    (e check_b1c05b6a9296_20).area = .yes ∧ ∃ k, (e check_b1c05b6a9296_20).category = some k ∧
      k ∉ check_b1c05b6a9296_20.named := other_level_iff check_b1c05b6a9296_20 e
example : tests check_b1c05b6a9296_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十五条（节选）　市、县（区）人民政府应当把符合规划要求的重大旅游项目、重要旅游基础设施和公共服务设施优先列为年度重大产业推进项目、重点工程建设项目。
层级履行核对
-/
def check_7bd1d74e24e6_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "把符合规划要求的重大旅游项目、重要旅游基础设施和公共服务设施优先列为年度重大产业推进项目、重点工程建设项目"⟩
theorem rule_7bd1d74e24e6_15 (e : Evidence) :
    review check_7bd1d74e24e6_15 e = .differentLevel ↔
    (e check_7bd1d74e24e6_15).area = .yes ∧ ∃ k, (e check_7bd1d74e24e6_15).category = some k ∧
      k ∉ check_7bd1d74e24e6_15.named := other_level_iff check_7bd1d74e24e6_15 e
example : tests check_7bd1d74e24e6_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十七条（节选）　市、县（区）人民政府应当将智慧消防纳入智慧城市、数字政府整体布局，推动消防科学技术研究与创新，推广使用先进消防和应急救援科技成果，拓展应急机器人、无人机等智能化装备及大数据、物联网、云计算等先进科学技术在消防救援领域的应用，提升火灾预防、扑救和应急救援工作科技支撑保障及信息化水平。
层级履行核对
-/
def check_f98c956b8467_47 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将智慧消防纳入智慧城市、数字政府整体布局，推动消防科学技术研究与创新，推广使用先进消防和应急救援科技成果，拓展应急机器人、无人机等智能化装备及大数据、物联网、云计算等先进科学技术在消防救援领域的应用，提升火灾预防、扑救和应急救援工作科技支撑保障及信息化水平"⟩
theorem rule_f98c956b8467_47 (e : Evidence) :
    review check_f98c956b8467_47 e = .differentLevel ↔
    (e check_f98c956b8467_47).area = .yes ∧ ∃ k, (e check_f98c956b8467_47).category = some k ∧
      k ∉ check_f98c956b8467_47.named := other_level_iff check_f98c956b8467_47 e
example : tests check_f98c956b8467_47 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
