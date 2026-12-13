import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十四条（节选）　市、县人民政府公安机关应当对农贸市场及其周边治安秩序进行监督管理。
明示主体的整句履行义务
-/
def check_738bdd90df0a_44 : Rule :=
  ⟨"市、县人民政府公安机关", "市、县人民政府公安机关", "", "对农贸市场及其周边治安秩序进行监督管理", .duty⟩
theorem rule_738bdd90df0a_44 (e : Evidence) :
    review check_738bdd90df0a_44 e = outcome check_738bdd90df0a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_738bdd90df0a_44.context = .yes ∧ e.party check_738bdd90df0a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_738bdd90df0a_44.action = .yes ∧ qualification check_738bdd90df0a_44 e = .yes :=
  review_iff check_738bdd90df0a_44 e
example : tests check_738bdd90df0a_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第八条（节选）　乡、镇人民政府和街道办事处应当了解掌握所辖区域内生产经营单位的安全生产状况，并及时报告和协助处理生产安全事故。
明示主体的整句履行义务
-/
def check_4731334622b0_8 : Rule :=
  ⟨"乡、镇人民政府和街道办事处", "乡、镇人民政府和街道办事处", "", "了解掌握所辖区域内生产经营单位的安全生产状况，并及时报告和协助处理生产安全事故", .duty⟩
theorem rule_4731334622b0_8 (e : Evidence) :
    review check_4731334622b0_8 e = outcome check_4731334622b0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_8.context = .yes ∧ e.party check_4731334622b0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_8.action = .yes ∧ qualification check_4731334622b0_8 e = .yes :=
  review_iff check_4731334622b0_8 e
example : tests check_4731334622b0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第九条（节选）　作出许可的公安机关应当将许可燃放的时间、地点、种类、规格、数量向社会公告。
明示主体的整句履行义务
-/
def check_615cfa1435e9_9 : Rule :=
  ⟨"作出许可的公安机关", "作出许可的公安机关", "", "将许可燃放的时间、地点、种类、规格、数量向社会公告", .duty⟩
theorem rule_615cfa1435e9_9 (e : Evidence) :
    review check_615cfa1435e9_9 e = outcome check_615cfa1435e9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_615cfa1435e9_9.context = .yes ∧ e.party check_615cfa1435e9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_615cfa1435e9_9.action = .yes ∧ qualification check_615cfa1435e9_9 e = .yes :=
  review_iff check_615cfa1435e9_9 e
example : tests check_615cfa1435e9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第五条（节选）　公安、民政、劳动和社会保障、卫生、财政、人事、教育、工商、税务等行政管理部门应当按照各自职责，做好对见义勇为人员的奖励和保护工作。
明示主体的整句履行义务
-/
def check_9d688e19a9fb_5 : Rule :=
  ⟨"公安、民政、劳动和社会保障、卫生、财政、人事、教育、工商、税务等行政管理部门", "公安、民政、劳动和社会保障、卫生、财政、人事、教育、工商、税务等行政管理部门", "", "按照各自职责，做好对见义勇为人员的奖励和保护工作", .duty⟩
theorem rule_9d688e19a9fb_5 (e : Evidence) :
    review check_9d688e19a9fb_5 e = outcome check_9d688e19a9fb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_5.context = .yes ∧ e.party check_9d688e19a9fb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_5.action = .yes ∧ qualification check_9d688e19a9fb_5 e = .yes :=
  review_iff check_9d688e19a9fb_5 e
example : tests check_9d688e19a9fb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十二条（节选）　市社会治安综合治理委员会应当在30日内将复核结果告知申报人。
明示主体的整句履行义务
-/
def check_9d688e19a9fb_12 : Rule :=
  ⟨"市社会治安综合治理委员会", "市社会治安综合治理委员会", "", "在30日内将复核结果告知申报人", .duty⟩
theorem rule_9d688e19a9fb_12 (e : Evidence) :
    review check_9d688e19a9fb_12 e = outcome check_9d688e19a9fb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_12.context = .yes ∧ e.party check_9d688e19a9fb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_12.action = .yes ∧ qualification check_9d688e19a9fb_12 e = .yes :=
  review_iff check_9d688e19a9fb_12 e
example : tests check_9d688e19a9fb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十条（节选）　市、县（区）社会治安综合治理委员会应当监督有关部门和单位履行保护义务。
明示主体的整句履行义务
-/
def check_9d688e19a9fb_30 : Rule :=
  ⟨"市、县（区）社会治安综合治理委员会", "市、县（区）社会治安综合治理委员会", "", "监督有关部门和单位履行保护义务", .duty⟩
theorem rule_9d688e19a9fb_30 (e : Evidence) :
    review check_9d688e19a9fb_30 e = outcome check_9d688e19a9fb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_30.context = .yes ∧ e.party check_9d688e19a9fb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_30.action = .yes ∧ qualification check_9d688e19a9fb_30 e = .yes :=
  review_iff check_9d688e19a9fb_30 e
example : tests check_9d688e19a9fb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
