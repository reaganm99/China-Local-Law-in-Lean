import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十八条（节选）　法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，
首项明确行为的履行义务
-/
def check_7e740532c39c_18 : Rule :=
  ⟨"法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_7e740532c39c_18 (e : Evidence) :
    review check_7e740532c39c_18 e = outcome check_7e740532c39c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e740532c39c_18.context = .yes ∧ e.party check_7e740532c39c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e740532c39c_18.action = .yes ∧ qualification check_7e740532c39c_18 e = .yes :=
  review_iff check_7e740532c39c_18 e
example : tests check_7e740532c39c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十二条（节选）　市、县（区）人民政府、园区管委会应当加强义务植树成果巩固，
首项明确行为的履行义务
-/
def check_57a001b8b52d_12 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会", "本分句依上下文确定的适用主体", "", "加强义务植树成果巩固", .duty⟩
theorem rule_57a001b8b52d_12 (e : Evidence) :
    review check_57a001b8b52d_12 e = outcome check_57a001b8b52d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_57a001b8b52d_12.context = .yes ∧ e.party check_57a001b8b52d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57a001b8b52d_12.action = .yes ∧ qualification check_57a001b8b52d_12 e = .yes :=
  review_iff check_57a001b8b52d_12 e
example : tests check_57a001b8b52d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十四条（节选）　在乡、村庄规划区内进行中小企业、乡村公共设施和公益事业建设的，建设单位或者个人应当持建设项目批准、核准、备案文件及其他有关材料，
首项明确行为的履行义务
-/
def check_162beafa22b5_24 : Rule :=
  ⟨"在乡、村庄规划区内进行中小企业、乡村公共设施和公益事业建设的", "建设单位或者个人", "", "持建设项目批准、核准、备案文件及其他有关材料", .duty⟩
theorem rule_162beafa22b5_24 (e : Evidence) :
    review check_162beafa22b5_24 e = outcome check_162beafa22b5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_162beafa22b5_24.context = .yes ∧ e.party check_162beafa22b5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_162beafa22b5_24.action = .yes ∧ qualification check_162beafa22b5_24 e = .yes :=
  review_iff check_162beafa22b5_24 e
example : tests check_162beafa22b5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十七条（节选）　建设单位应当按照自然资源规划主管部门许可的建设规模进行建设，
首项明确行为的履行义务
-/
def check_162beafa22b5_37 : Rule :=
  ⟨"本条适用范围与共同条件", "建设单位", "", "按照自然资源规划主管部门许可的建设规模进行建设", .duty⟩
theorem rule_162beafa22b5_37 (e : Evidence) :
    review check_162beafa22b5_37 e = outcome check_162beafa22b5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_162beafa22b5_37.context = .yes ∧ e.party check_162beafa22b5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_162beafa22b5_37.action = .yes ∧ qualification check_162beafa22b5_37 e = .yes :=
  review_iff check_162beafa22b5_37 e
example : tests check_162beafa22b5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第八条（节选）　管廊专项规划应当符合国土空间规划，
首项明确行为的履行义务
-/
def check_fc1a75d9e9cf_8 : Rule :=
  ⟨"本条适用范围与共同条件", "管廊专项规划", "", "符合国土空间规划", .duty⟩
theorem rule_fc1a75d9e9cf_8 (e : Evidence) :
    review check_fc1a75d9e9cf_8 e = outcome check_fc1a75d9e9cf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a75d9e9cf_8.context = .yes ∧ e.party check_fc1a75d9e9cf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a75d9e9cf_8.action = .yes ∧ qualification check_fc1a75d9e9cf_8 e = .yes :=
  review_iff check_fc1a75d9e9cf_8 e
example : tests check_fc1a75d9e9cf_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十二条（节选）　市、县（区）人民政府应当支持新型农业经营主体发展，
首项明确行为的履行义务
-/
def check_1445905ad4fa_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "支持新型农业经营主体发展", .duty⟩
theorem rule_1445905ad4fa_12 (e : Evidence) :
    review check_1445905ad4fa_12 e = outcome check_1445905ad4fa_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1445905ad4fa_12.context = .yes ∧ e.party check_1445905ad4fa_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1445905ad4fa_12.action = .yes ∧ qualification check_1445905ad4fa_12 e = .yes :=
  review_iff check_1445905ad4fa_12 e
example : tests check_1445905ad4fa_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十三条（节选）　经认定登记的技术合同，当事人可以持认定登记证明，
首项明确行为的选择办理
-/
def check_c66e1fa99fdb_23 : Rule :=
  ⟨"经认定登记的技术合同", "当事人", "", "持认定登记证明", .choice⟩
theorem rule_c66e1fa99fdb_23 (e : Evidence) :
    review check_c66e1fa99fdb_23 e = outcome check_c66e1fa99fdb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c66e1fa99fdb_23.context = .yes ∧ e.party check_c66e1fa99fdb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c66e1fa99fdb_23.action = .yes ∧ qualification check_c66e1fa99fdb_23 e = .yes :=
  review_iff check_c66e1fa99fdb_23 e
example : tests check_c66e1fa99fdb_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十条（节选）　中小学生研学旅行活动应当由教育主管部门或者学校组织，
首项明确行为的履行义务
-/
def check_282bce5024c0_30 : Rule :=
  ⟨"本条适用范围与共同条件", "中小学生研学旅行活动", "", "由教育主管部门或者学校组织", .duty⟩
theorem rule_282bce5024c0_30 (e : Evidence) :
    review check_282bce5024c0_30 e = outcome check_282bce5024c0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_282bce5024c0_30.context = .yes ∧ e.party check_282bce5024c0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282bce5024c0_30.action = .yes ∧ qualification check_282bce5024c0_30 e = .yes :=
  review_iff check_282bce5024c0_30 e
example : tests check_282bce5024c0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
