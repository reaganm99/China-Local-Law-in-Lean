import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第二十条（节选）　业主大会定期会议应当按照业主大会议事规则召开，每年至少召开一次，审议下列内容：（一）上一年度物业管理实施情况报告、业主委员会工作报告和业主大会收支情况报告；（二）下一年度业主大会年度计划和预算方案；（三）物业管理的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d7f796a17a9e_20 : Rule :=
  ⟨"业主大会定期会议应当按照业主大会议事规则召开，每年至少召开一次，审议下列内容：", .candidate, ["上一年度物业管理实施情况报告、业主委员会工作报告和业主大会收支情况报告", "下一年度业主大会年度计划和预算方案", "物业管理的其他事项"]⟩
theorem rule_d7f796a17a9e_20 (e : Evidence) :
    confirmed check_d7f796a17a9e_20 e = true ↔ e.sameCase = true ∧ e.common check_d7f796a17a9e_20.head = .yes ∧
      (∃ s ∈ check_d7f796a17a9e_20.items, matched check_d7f796a17a9e_20 e s = true) ∧
      (requiresAll check_d7f796a17a9e_20.mode = true → ∀ s ∈ check_d7f796a17a9e_20.items, accounted check_d7f796a17a9e_20 e s = true) :=
  confirmed_iff check_d7f796a17a9e_20 e
set_option maxRecDepth 4096 in
example : tests check_d7f796a17a9e_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第二十条（节选）　农贸市场开办者应当履行下列公共卫生管理责任：（一）建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作；（二）在农贸市场入口处以及场内醒目位置张贴禁止吸烟、禁止携带犬只等宠物入内标识，并确定专（兼）职人员对相关行为人进行劝阻；（三）法律、法规规定的其他公共卫生管理责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_2b7ce37ec522_20 : Rule :=
  ⟨"农贸市场开办者应当履行下列公共卫生管理责任：", .duty, ["建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作", "在农贸市场入口处以及场内醒目位置张贴禁止吸烟、禁止携带犬只等宠物入内标识，并确定专（兼）职人员对相关行为人进行劝阻", "法律、法规规定的其他公共卫生管理责任"]⟩
theorem rule_2b7ce37ec522_20 (e : Evidence) :
    confirmed check_2b7ce37ec522_20 e = true ↔ e.sameCase = true ∧ e.common check_2b7ce37ec522_20.head = .yes ∧
      (∃ s ∈ check_2b7ce37ec522_20.items, matched check_2b7ce37ec522_20 e s = true) ∧
      (requiresAll check_2b7ce37ec522_20.mode = true → ∀ s ∈ check_2b7ce37ec522_20.items, accounted check_2b7ce37ec522_20 e s = true) :=
  confirmed_iff check_2b7ce37ec522_20 e
set_option maxRecDepth 4096 in
example : tests check_2b7ce37ec522_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第二十八条（节选）　市、县级市（区）人民政府建立由市场监督管理部门牵头，商务、城市管理、农业农村、卫生健康、公安等部门以及消防救援机构参与的农贸市场管理协调机制，负责下列事项：（一）研究、解决农贸市场建设、管理过程中的重大问题；（二）建立农贸市场联合监督考评制度；（三）制定、实施农贸市场联合监督检查制度；（四）制定农贸市场建设管理优惠政策。
连续编号分项核对·列举事项的分项归属
-/
def check_2b7ce37ec522_28 : Rule :=
  ⟨"市、县级市（区）人民政府建立由市场监督管理部门牵头，商务、城市管理、农业农村、卫生健康、公安等部门以及消防救援机构参与的农贸市场管理协调机制，负责下列事项：", .candidate, ["研究、解决农贸市场建设、管理过程中的重大问题", "建立农贸市场联合监督考评制度", "制定、实施农贸市场联合监督检查制度", "制定农贸市场建设管理优惠政策"]⟩
theorem rule_2b7ce37ec522_28 (e : Evidence) :
    confirmed check_2b7ce37ec522_28 e = true ↔ e.sameCase = true ∧ e.common check_2b7ce37ec522_28.head = .yes ∧
      (∃ s ∈ check_2b7ce37ec522_28.items, matched check_2b7ce37ec522_28 e s = true) ∧
      (requiresAll check_2b7ce37ec522_28.mode = true → ∀ s ∈ check_2b7ce37ec522_28.items, accounted check_2b7ce37ec522_28 e s = true) :=
  confirmed_iff check_2b7ce37ec522_28 e
set_option maxRecDepth 4096 in
example : tests check_2b7ce37ec522_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第十二条（节选）　三山南山风景区管理机构和有关部门对风景名胜资源按下列要求进行保护：（一）建立古建筑、古墓葬、碑碣石刻、遗址等文物古迹档案，划定保护范围，设立保护标志，落实保护措施；（二）划定生态保护区域，保护野生动植物，维护生态平衡；（三）对古树名木登记造册，实施管理保护；（四）在焦北滩、焦东滩、征润洲等区域划定湿地保护范围，制定保护方案；（五）防治地质灾害，整治滑坡山体，修复废弃宕口；（六）加强南山国家森林公园的林木保护，督促有关单位订立护林公约，划定护林责任区，配备护林员。
连续编号分项核对·列举事项的分项归属
-/
def check_16454eef4f5d_12 : Rule :=
  ⟨"三山南山风景区管理机构和有关部门对风景名胜资源按下列要求进行保护：", .candidate, ["建立古建筑、古墓葬、碑碣石刻、遗址等文物古迹档案，划定保护范围，设立保护标志，落实保护措施", "划定生态保护区域，保护野生动植物，维护生态平衡", "对古树名木登记造册，实施管理保护", "在焦北滩、焦东滩、征润洲等区域划定湿地保护范围，制定保护方案", "防治地质灾害，整治滑坡山体，修复废弃宕口", "加强南山国家森林公园的林木保护，督促有关单位订立护林公约，划定护林责任区，配备护林员"]⟩
theorem rule_16454eef4f5d_12 (e : Evidence) :
    confirmed check_16454eef4f5d_12 e = true ↔ e.sameCase = true ∧ e.common check_16454eef4f5d_12.head = .yes ∧
      (∃ s ∈ check_16454eef4f5d_12.items, matched check_16454eef4f5d_12 e s = true) ∧
      (requiresAll check_16454eef4f5d_12.mode = true → ∀ s ∈ check_16454eef4f5d_12.items, accounted check_16454eef4f5d_12 e s = true) :=
  confirmed_iff check_16454eef4f5d_12 e
set_option maxRecDepth 4096 in
example : tests check_16454eef4f5d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第二十条（节选）　市、辖市（区）人民政府应当组织有关部门以下列方式，支持非遗代表性传承人开展传承、传播活动：（一）提供必要的活动场所，帮助改善工作条件；（二）组织开展研讨、宣传、展示等活动；（三）协助非遗代表性传承人对原创作品进行知识产权保护、维权等；（四）提供其他有利于传承、传播的必要帮助。
连续编号分项核对·列举事项的分项归属
-/
def check_7da007a04c20_20 : Rule :=
  ⟨"市、辖市（区）人民政府应当组织有关部门以下列方式，支持非遗代表性传承人开展传承、传播活动：", .candidate, ["提供必要的活动场所，帮助改善工作条件", "组织开展研讨、宣传、展示等活动", "协助非遗代表性传承人对原创作品进行知识产权保护、维权等", "提供其他有利于传承、传播的必要帮助"]⟩
theorem rule_7da007a04c20_20 (e : Evidence) :
    confirmed check_7da007a04c20_20 e = true ↔ e.sameCase = true ∧ e.common check_7da007a04c20_20.head = .yes ∧
      (∃ s ∈ check_7da007a04c20_20.items, matched check_7da007a04c20_20 e s = true) ∧
      (requiresAll check_7da007a04c20_20.mode = true → ∀ s ∈ check_7da007a04c20_20.items, accounted check_7da007a04c20_20 e s = true) :=
  confirmed_iff check_7da007a04c20_20 e
set_option maxRecDepth 4096 in
example : tests check_7da007a04c20_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
