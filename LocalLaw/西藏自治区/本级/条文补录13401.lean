import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十九条（节选）　口岸所在地人民政府及其有关部门应当加强与海关、边检等相关部门的通关协作，建立跨境贸易信息共享、联检联查工作机制，优化通关流程，提高通关效率，清理规范口岸收费，降低通关成本，为市场主体提供优惠政策申报、通关物流信息查询、出口信用保险办理、跨境结算和融资等服务，推动口岸和国际贸易领域相关业务统一通过“单一窗口”办理。
机构身份与应办事项记录
-/
def check_dcc6233eef38_39 : Rule :=
  ⟨"口岸所在地人民政府及其有关部门", "加强与海关、边检等相关部门的通关协作，建立跨境贸易信息共享、联检联查工作机制，优化通关流程，提高通关效率，清理规范口岸收费，降低通关成本，为市场主体提供优惠政策申报、通关物流信息查询、出口信用保险办理、跨境结算和融资等服务，推动口岸和国际贸易领域相关业务统一通过“单一窗口”办理", .duty⟩
theorem rule_dcc6233eef38_39 (e : Evidence) :
    review check_dcc6233eef38_39 e = finding check_dcc6233eef38_39.role true ↔ e.sameCase = true ∧
    e.identity check_dcc6233eef38_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dcc6233eef38_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dcc6233eef38_39.office check_dcc6233eef38_39.remit = .yes :=
  seen_iff check_dcc6233eef38_39 e
example : tests check_dcc6233eef38_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三条（节选）　各级工会组织应当坚持以习近平新时代中国特色社会主义思想为指导，全面贯彻习近平总书记关于工人阶级和工会工作的重要论述、关于西藏工作的重要指示和新时代党的治藏方略，以铸牢中华民族共同体意识为工作主线，倡导和弘扬社会主义核心价值观，坚持和发展全过程人民民主，组织动员各族职工积极参与创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地、国家固边兴边富民行动示范区，为西藏长治久安和高质量发展贡献力量。
机构身份与应办事项记录
-/
def check_6b3e1c481ee2_3 : Rule :=
  ⟨"各级工会组织", "坚持以习近平新时代中国特色社会主义思想为指导，全面贯彻习近平总书记关于工人阶级和工会工作的重要论述、关于西藏工作的重要指示和新时代党的治藏方略，以铸牢中华民族共同体意识为工作主线，倡导和弘扬社会主义核心价值观，坚持和发展全过程人民民主，组织动员各族职工积极参与创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地、国家固边兴边富民行动示范区，为西藏长治久安和高质量发展贡献力量", .duty⟩
theorem rule_6b3e1c481ee2_3 (e : Evidence) :
    review check_6b3e1c481ee2_3 e = finding check_6b3e1c481ee2_3.role true ↔ e.sameCase = true ∧
    e.identity check_6b3e1c481ee2_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b3e1c481ee2_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b3e1c481ee2_3.office check_6b3e1c481ee2_3.remit = .yes :=
  seen_iff check_6b3e1c481ee2_3 e
example : tests check_6b3e1c481ee2_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十九条（节选）　各级工会组织应当对职工进行马克思主义国家观、历史观、民族观、文化观、宗教观教育和社会主义核心价值观教育，教育引导职工铸牢中华民族共同体意识，旗帜鲜明反对分裂、坚决维护祖国统一和民族团结，弘扬老西藏精神、“两路”精神、劳模精神、劳动精神和工匠精神，不断提高职工政治思想觉悟和科学文化水平，使各族职工成为有理想、有道德、有文化、有纪律的劳动者。
机构身份与应办事项记录
-/
def check_6b3e1c481ee2_19 : Rule :=
  ⟨"各级工会组织", "对职工进行马克思主义国家观、历史观、民族观、文化观、宗教观教育和社会主义核心价值观教育，教育引导职工铸牢中华民族共同体意识，旗帜鲜明反对分裂、坚决维护祖国统一和民族团结，弘扬老西藏精神、“两路”精神、劳模精神、劳动精神和工匠精神，不断提高职工政治思想觉悟和科学文化水平，使各族职工成为有理想、有道德、有文化、有纪律的劳动者", .duty⟩
theorem rule_6b3e1c481ee2_19 (e : Evidence) :
    review check_6b3e1c481ee2_19 e = finding check_6b3e1c481ee2_19.role true ↔ e.sameCase = true ∧
    e.identity check_6b3e1c481ee2_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b3e1c481ee2_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b3e1c481ee2_19.office check_6b3e1c481ee2_19.remit = .yes :=
  seen_iff check_6b3e1c481ee2_19 e
example : tests check_6b3e1c481ee2_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第九条（节选）　国家机关、企事业单位、社会团体、村（居）民委员会应当动员本单位和本居住区域内的适龄公民参加自愿献血。
机构身份与应办事项记录
-/
def check_942944ab0fa6_9 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、村（居）民委员会", "动员本单位和本居住区域内的适龄公民参加自愿献血", .duty⟩
theorem rule_942944ab0fa6_9 (e : Evidence) :
    review check_942944ab0fa6_9 e = finding check_942944ab0fa6_9.role true ↔ e.sameCase = true ∧
    e.identity check_942944ab0fa6_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_942944ab0fa6_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_942944ab0fa6_9.office check_942944ab0fa6_9.remit = .yes :=
  seen_iff check_942944ab0fa6_9 e
example : tests check_942944ab0fa6_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十九条（节选）　民航管理机构可以将无专职人员值守的民航台(站)委托当地县（市、区）、乡（镇）人民政府或者个人保护，并签订保护协议。
机构身份与可选事项记录
-/
def check_655d09f74285_59 : Rule :=
  ⟨"民航管理机构", "将无专职人员值守的民航台(站)委托当地县（市、区）、乡（镇）人民政府或者个人保护，并签订保护协议", .permission⟩
theorem rule_655d09f74285_59 (e : Evidence) :
    review check_655d09f74285_59 e = finding check_655d09f74285_59.role true ↔ e.sameCase = true ∧
    e.identity check_655d09f74285_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_655d09f74285_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_655d09f74285_59.office check_655d09f74285_59.remit = .yes :=
  seen_iff check_655d09f74285_59 e
example : tests check_655d09f74285_59 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
