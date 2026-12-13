import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十七条（节选）　人民调解委员会调解民间纠纷，应当指定一名调解主持人，根据需要可以指定若干人民调解员或者由纠纷双方当事人选定人民调解员参加调解。
分句前提与独立义务核查
-/
def check_dffff1f9936f_27 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，", "本分句依上下文确定的适用主体", "", "指定一名调解主持人", .duty⟩
theorem rule_dffff1f9936f_27 (e : Evidence) :
    review check_dffff1f9936f_27 e = outcome check_dffff1f9936f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_dffff1f9936f_27.context = .yes ∧ e.party check_dffff1f9936f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dffff1f9936f_27.action = .yes ∧ qualification check_dffff1f9936f_27 e = .yes :=
  review_iff check_dffff1f9936f_27 e
example : tests check_dffff1f9936f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二十条（节选）　前款规定以外的其他生产经营单位的主要负责人以及生产经营单位的兼职安全生产管理人员，应当具备与本单位所从事的生产经营活动相适应的安全生产知识和管理能力，并参加负有安全生产监督管理职责的部门组织的安全生产培训。
分句前提与独立义务核查
-/
def check_818fff0eb814_20 : Rule :=
  ⟨"前款规定以外的其他生产经营单位的主要负责人以及生产经营单位的兼职安全生产管理人员，", "本分句依上下文确定的适用主体", "", "具备与本单位所从事的生产经营活动相适应的安全生产知识和管理能力", .duty⟩
theorem rule_818fff0eb814_20 (e : Evidence) :
    review check_818fff0eb814_20 e = outcome check_818fff0eb814_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_818fff0eb814_20.context = .yes ∧ e.party check_818fff0eb814_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_818fff0eb814_20.action = .yes ∧ qualification check_818fff0eb814_20 e = .yes :=
  review_iff check_818fff0eb814_20 e
example : tests check_818fff0eb814_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第二十九条（节选）　生产经营单位建立的重大危险源运行管理档案，纸质文档应当至少保存一年，视频数据应当至少保存三十天。
分句前提与独立义务核查
-/
def check_818fff0eb814_29 : Rule :=
  ⟨"生产经营单位建立的重大危险源运行管理档案，纸质文档", "本分句依上下文确定的适用主体", "", "至少保存一年", .duty⟩
theorem rule_818fff0eb814_29 (e : Evidence) :
    review check_818fff0eb814_29 e = outcome check_818fff0eb814_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_818fff0eb814_29.context = .yes ∧ e.party check_818fff0eb814_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_818fff0eb814_29.action = .yes ∧ qualification check_818fff0eb814_29 e = .yes :=
  review_iff check_818fff0eb814_29 e
example : tests check_818fff0eb814_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十三条（节选）　居民较少的居民委员会可以不设下属的委员会，由居民委员会成员分工负责有关的工作。
分句前提与独立选择许可核查
-/
def check_ce621314ae84_23 : Rule :=
  ⟨"本条适用范围与共同条件", "居民较少的居民委员会", "", "不设下属的委员会", .choice⟩
theorem rule_ce621314ae84_23 (e : Evidence) :
    review check_ce621314ae84_23 e = outcome check_ce621314ae84_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce621314ae84_23.context = .yes ∧ e.party check_ce621314ae84_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce621314ae84_23.action = .yes ∧ qualification check_ce621314ae84_23 e = .yes :=
  review_iff check_ce621314ae84_23 e
example : tests check_ce621314ae84_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十五条（节选）　开展依法不需要市交通运输主管部门或者国家直属海事管理机构许可的水上活动（以下简称不需要许可的水上活动），区、县（市）人民政府应当确定相应的管理部门或者机构。
分句前提与独立义务核查
-/
def check_c5fc6d525c75_25 : Rule :=
  ⟨"开展依法不需要市交通运输主管部门或者国家直属海事管理机构许可的水上活动（以下简称不需要许可的水上活动）", "区、县（市）人民政府", "", "确定相应的管理部门或者机构", .duty⟩
theorem rule_c5fc6d525c75_25 (e : Evidence) :
    review check_c5fc6d525c75_25 e = outcome check_c5fc6d525c75_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fc6d525c75_25.context = .yes ∧ e.party check_c5fc6d525c75_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fc6d525c75_25.action = .yes ∧ qualification check_c5fc6d525c75_25 e = .yes :=
  review_iff check_c5fc6d525c75_25 e
example : tests check_c5fc6d525c75_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十九条（节选）　信用主体有权知晓其信用信息的采集、归集、披露、共享、修复、应用等情况以及其信用报告载明的信息来源、主要内容、使用目的、使用范围和使用时限等。
分句前提与独立行权核查
-/
def check_0c87d3256e78_29 : Rule :=
  ⟨"本条适用范围与共同条件", "信用主体", "", "知晓其信用信息的采集、归集、披露、共享、修复、应用等情况以及其信用报告载明的信息来源、主要内容、使用目的、使用范围和使用时限等", .right⟩
theorem rule_0c87d3256e78_29 (e : Evidence) :
    review check_0c87d3256e78_29 e = outcome check_0c87d3256e78_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c87d3256e78_29.context = .yes ∧ e.party check_0c87d3256e78_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c87d3256e78_29.action = .yes ∧ qualification check_0c87d3256e78_29 e = .yes :=
  review_iff check_0c87d3256e78_29 e
example : tests check_0c87d3256e78_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十四条（节选）　在自来水供水管网到达的区域，禁止抽取地下水、截留地表水和开凿集水井等，现有的集水井等设施应当停止使用，予以封闭。
分句前提与独立禁止事项核查
-/
def check_c7039608f55f_24 : Rule :=
  ⟨"在自来水供水管网到达的区域，", "本分句依上下文确定的适用主体", "", "抽取地下水、截留地表水和开凿集水井等", .ban⟩
theorem rule_c7039608f55f_24 (e : Evidence) :
    review check_c7039608f55f_24 e = outcome check_c7039608f55f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7039608f55f_24.context = .yes ∧ e.party check_c7039608f55f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7039608f55f_24.action = .yes ∧ qualification check_c7039608f55f_24 e = .yes :=
  review_iff check_c7039608f55f_24 e
example : tests check_c7039608f55f_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
