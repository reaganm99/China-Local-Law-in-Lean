import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第八条（节选）　市人民代表大会及其常务委员会应当加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法队伍正规化、专业化、职业化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fcaf3647d60e_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "", "加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法队伍正规化、专业化、职业化", .duty⟩
theorem rule_fcaf3647d60e_8 (e : Evidence) :
    review check_fcaf3647d60e_8 e = outcome check_fcaf3647d60e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcaf3647d60e_8.context = .yes ∧ e.party check_fcaf3647d60e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcaf3647d60e_8.action = .yes ∧ qualification check_fcaf3647d60e_8 e = .yes :=
  review_iff check_fcaf3647d60e_8 e
example : tests check_fcaf3647d60e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第二十条（节选）　县级以上农业农村、自然规划等有关部门应当制定农药、化肥等农业投入品减量计划和畜禽粪污、农作物秸秆等农业废弃物资源化利用目标；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac4e1145cbad_20 : Rule :=
  ⟨"县级以上农业农村、自然规划等有关部门", "县级以上农业农村、自然规划等有关部门", "", "制定农药、化肥等农业投入品减量计划和畜禽粪污、农作物秸秆等农业废弃物资源化利用目标", .duty⟩
theorem rule_ac4e1145cbad_20 (e : Evidence) :
    review check_ac4e1145cbad_20 e = outcome check_ac4e1145cbad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac4e1145cbad_20.context = .yes ∧ e.party check_ac4e1145cbad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac4e1145cbad_20.action = .yes ∧ qualification check_ac4e1145cbad_20 e = .yes :=
  review_iff check_ac4e1145cbad_20 e
example : tests check_ac4e1145cbad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十一条（节选）　畜禽养殖专业户可以自行配套农田、园地、林地等，或者与其他养殖、种植经营者等合作，对畜禽养殖废弃物进行无害化处理后消纳利用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac4e1145cbad_31 : Rule :=
  ⟨"畜禽养殖专业户", "本分句依上下文确定的适用主体", "", "自行配套农田、园地、林地等，或者与其他养殖、种植经营者等合作，对畜禽养殖废弃物进行无害化处理后消纳利用", .choice⟩
theorem rule_ac4e1145cbad_31 (e : Evidence) :
    review check_ac4e1145cbad_31 e = outcome check_ac4e1145cbad_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac4e1145cbad_31.context = .yes ∧ e.party check_ac4e1145cbad_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac4e1145cbad_31.action = .yes ∧ qualification check_ac4e1145cbad_31 e = .yes :=
  review_iff check_ac4e1145cbad_31 e
example : tests check_ac4e1145cbad_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十三条（节选）　排放水产养殖尾水应当符合有关排放标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac4e1145cbad_33 : Rule :=
  ⟨"排放水产养殖尾水", "本分句依上下文确定的适用主体", "", "符合有关排放标准", .duty⟩
theorem rule_ac4e1145cbad_33 (e : Evidence) :
    review check_ac4e1145cbad_33 e = outcome check_ac4e1145cbad_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac4e1145cbad_33.context = .yes ∧ e.party check_ac4e1145cbad_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac4e1145cbad_33.action = .yes ∧ qualification check_ac4e1145cbad_33 e = .yes :=
  review_iff check_ac4e1145cbad_33 e
example : tests check_ac4e1145cbad_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十八条（节选）　工程建设施工单位应当在施工工地规范设置硬质密闭围挡；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0369012b6af4_28 : Rule :=
  ⟨"工程建设施工单位", "工程建设施工单位", "", "在施工工地规范设置硬质密闭围挡", .duty⟩
theorem rule_0369012b6af4_28 (e : Evidence) :
    review check_0369012b6af4_28 e = outcome check_0369012b6af4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0369012b6af4_28.context = .yes ∧ e.party check_0369012b6af4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0369012b6af4_28.action = .yes ∧ qualification check_0369012b6af4_28 e = .yes :=
  review_iff check_0369012b6af4_28 e
example : tests check_0369012b6af4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十四条（节选）　携带犬只外出的，应当为犬只束犬绳；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0369012b6af4_34 : Rule :=
  ⟨"携带犬只外出的，", "本分句依上下文确定的适用主体", "", "为犬只束犬绳", .duty⟩
theorem rule_0369012b6af4_34 (e : Evidence) :
    review check_0369012b6af4_34 e = outcome check_0369012b6af4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0369012b6af4_34.context = .yes ∧ e.party check_0369012b6af4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0369012b6af4_34.action = .yes ∧ qualification check_0369012b6af4_34 e = .yes :=
  review_iff check_0369012b6af4_34 e
example : tests check_0369012b6af4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十二条（节选）　民用建筑装饰装修工程施工时，对供水、供电、供气、供热设施以及其他隐蔽工程中相关管线进行安装、改造的，应当符合有关施工技术标准和规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b688ea95188a_12 : Rule :=
  ⟨"民用建筑装饰装修工程施工时，对供水、供电、供气、供热设施以及其他隐蔽工程中相关管线进行安装、改造的，", "本分句依上下文确定的适用主体", "", "符合有关施工技术标准和规范", .duty⟩
theorem rule_b688ea95188a_12 (e : Evidence) :
    review check_b688ea95188a_12 e = outcome check_b688ea95188a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b688ea95188a_12.context = .yes ∧ e.party check_b688ea95188a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b688ea95188a_12.action = .yes ∧ qualification check_b688ea95188a_12 e = .yes :=
  review_iff check_b688ea95188a_12 e
example : tests check_b688ea95188a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十三条（节选）　县级人民政府应当在跨越漳河水库的桥梁、濒临水面的道路和法律、法规规定的其他重点区域，配套建设防撞护栏、事故导流槽和应急池等设施，防止车辆发生事故污染水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba0116bd5c90_43 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "在跨越漳河水库的桥梁、濒临水面的道路和法律、法规规定的其他重点区域，配套建设防撞护栏、事故导流槽和应急池等设施，防止车辆发生事故污染水体", .duty⟩
theorem rule_ba0116bd5c90_43 (e : Evidence) :
    review check_ba0116bd5c90_43 e = outcome check_ba0116bd5c90_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba0116bd5c90_43.context = .yes ∧ e.party check_ba0116bd5c90_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba0116bd5c90_43.action = .yes ∧ qualification check_ba0116bd5c90_43 e = .yes :=
  review_iff check_ba0116bd5c90_43 e
example : tests check_ba0116bd5c90_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
