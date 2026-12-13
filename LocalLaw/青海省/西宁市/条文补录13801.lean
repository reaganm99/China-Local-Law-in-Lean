import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第四条（节选）　市、县（区）人民政府、园区管委会应当加强对养犬管理工作的领导，建立相关部门参加的养犬管理协调工作机制，组织召开协调工作会议，协调解决养犬管理工作中的重大问题，保障养犬管理工作所需的人员、经费、场所、装备设施。
适用语境与履行义务
-/
def check_b4919a16664c_4 : Rule :=
  ⟨"市、县（区）人民政府、园区管委会", "市、县（区）人民政府、园区管委会", "", "加强对养犬管理工作的领导，建立相关部门参加的养犬管理协调工作机制，组织召开协调工作会议，协调解决养犬管理工作中的重大问题，保障养犬管理工作所需的人员、经费、场所、装备设施", .duty⟩
theorem rule_b4919a16664c_4 (e : Evidence) :
    review check_b4919a16664c_4 e = outcome check_b4919a16664c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4919a16664c_4.context = .yes ∧ e.party check_b4919a16664c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4919a16664c_4.action = .yes ∧ qualification check_b4919a16664c_4 e = .yes :=
  review_iff check_b4919a16664c_4 e
example : tests check_b4919a16664c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第十五条（节选）　村（居）民委员会、居民住宅小区业主委员会可以就本区域内养犬有关事项制定公约，约定村、社区或者住宅小区内允许遛犬的区域和时间。
适用语境与选择办理
-/
def check_b4919a16664c_15 : Rule :=
  ⟨"村（居）民委员会、居民住宅小区业主委员会", "村（居）民委员会、居民住宅小区业主委员会", "", "就本区域内养犬有关事项制定公约，约定村、社区或者住宅小区内允许遛犬的区域和时间", .choice⟩
theorem rule_b4919a16664c_15 (e : Evidence) :
    review check_b4919a16664c_15 e = outcome check_b4919a16664c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4919a16664c_15.context = .yes ∧ e.party check_b4919a16664c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4919a16664c_15.action = .yes ∧ qualification check_b4919a16664c_15 e = .yes :=
  review_iff check_b4919a16664c_15 e
example : tests check_b4919a16664c_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十一条（节选）　林地所有权人应当与承包方签订绿化承包合同或者协议，明确双方的权利和义务。
适用语境与履行义务
-/
def check_313ea1f1c963_11 : Rule :=
  ⟨"林地所有权人", "林地所有权人", "", "与承包方签订绿化承包合同或者协议，明确双方的权利和义务", .duty⟩
theorem rule_313ea1f1c963_11 (e : Evidence) :
    review check_313ea1f1c963_11 e = outcome check_313ea1f1c963_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_313ea1f1c963_11.context = .yes ∧ e.party check_313ea1f1c963_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_313ea1f1c963_11.action = .yes ∧ qualification check_313ea1f1c963_11 e = .yes :=
  review_iff check_313ea1f1c963_11 e
example : tests check_313ea1f1c963_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十六条（节选）　城市地下管线普查和补测补绘形成的地下管线档案应当在普查、测绘结束后３个月内移交城建档案馆（室）。
适用语境与履行义务
-/
def check_a064dd8dea17_16 : Rule :=
  ⟨"城市地下管线普查和补测补绘形成的地下管线档案", "城市地下管线普查和补测补绘形成的地下管线档案", "", "在普查、测绘结束后３个月内移交城建档案馆（室）", .duty⟩
theorem rule_a064dd8dea17_16 (e : Evidence) :
    review check_a064dd8dea17_16 e = outcome check_a064dd8dea17_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a064dd8dea17_16.context = .yes ∧ e.party check_a064dd8dea17_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a064dd8dea17_16.action = .yes ∧ qualification check_a064dd8dea17_16 e = .yes :=
  review_iff check_a064dd8dea17_16 e
example : tests check_a064dd8dea17_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_19e1887cc19d_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_19e1887cc19d_3 (e : Evidence) :
    review check_19e1887cc19d_3 e = outcome check_19e1887cc19d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_19e1887cc19d_3.context = .yes ∧ e.party check_19e1887cc19d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19e1887cc19d_3.action = .yes ∧ qualification check_19e1887cc19d_3 e = .yes :=
  review_iff check_19e1887cc19d_3 e
example : tests check_19e1887cc19d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十八条（节选）　根据城市建设或者其他特殊需要，市、县（区）市政设施行政主管部门可以对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费。
适用语境与选择办理
-/
def check_972e51a6eb71_28 : Rule :=
  ⟨"根据城市建设或者其他特殊需要", "市、县（区）市政设施行政主管部门", "", "对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费", .choice⟩
theorem rule_972e51a6eb71_28 (e : Evidence) :
    review check_972e51a6eb71_28 e = outcome check_972e51a6eb71_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_972e51a6eb71_28.context = .yes ∧ e.party check_972e51a6eb71_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972e51a6eb71_28.action = .yes ∧ qualification check_972e51a6eb71_28 e = .yes :=
  review_iff check_972e51a6eb71_28 e
example : tests check_972e51a6eb71_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十二条（节选）　遗体火化后，殡仪馆应当向丧属或者丧事承办人出具火化证明。
适用语境与履行义务
-/
def check_907ec1880fad_22 : Rule :=
  ⟨"遗体火化后", "殡仪馆", "", "向丧属或者丧事承办人出具火化证明", .duty⟩
theorem rule_907ec1880fad_22 (e : Evidence) :
    review check_907ec1880fad_22 e = outcome check_907ec1880fad_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_907ec1880fad_22.context = .yes ∧ e.party check_907ec1880fad_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_907ec1880fad_22.action = .yes ∧ qualification check_907ec1880fad_22 e = .yes :=
  review_iff check_907ec1880fad_22 e
example : tests check_907ec1880fad_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第八条（节选）　任何单位和个人对破坏、浪费和污染水资源的行为，有权予以监督和举报。
适用语境与行使权利
-/
def check_87d5b40165a1_8 : Rule :=
  ⟨"任何单位和个人对破坏、浪费和污染水资源的行为", "任何单位和个人对破坏、浪费和污染水资源的行为", "", "予以监督和举报", .right⟩
theorem rule_87d5b40165a1_8 (e : Evidence) :
    review check_87d5b40165a1_8 e = outcome check_87d5b40165a1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_87d5b40165a1_8.context = .yes ∧ e.party check_87d5b40165a1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87d5b40165a1_8.action = .yes ∧ qualification check_87d5b40165a1_8 e = .yes :=
  review_iff check_87d5b40165a1_8 e
example : tests check_87d5b40165a1_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第二十条（节选）　物业服务人应当协助筹备组开展筹备工作。
适用语境与履行义务
-/
def check_0e50ab69a8e7_20 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "协助筹备组开展筹备工作", .duty⟩
theorem rule_0e50ab69a8e7_20 (e : Evidence) :
    review check_0e50ab69a8e7_20 e = outcome check_0e50ab69a8e7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e50ab69a8e7_20.context = .yes ∧ e.party check_0e50ab69a8e7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e50ab69a8e7_20.action = .yes ∧ qualification check_0e50ab69a8e7_20 e = .yes :=
  review_iff check_0e50ab69a8e7_20 e
example : tests check_0e50ab69a8e7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十条（节选）　因历史原因、公共利益或者重大自然灾害等情形导致具有重要生态服务功能和生态价值的水体、森林、草原、湿地、水源涵养地等生态系统的生态功能和价值退化或者受到损害的，自然资源规划、生态环境、水务、农业农村、林草等主管部门和自然保护地的相关管理机构等应当依职责组织、指导、协调实施生态修复。
适用语境与履行义务
-/
def check_666ea80f18bf_20 : Rule :=
  ⟨"因历史原因、公共利益或者重大自然灾害等情形导致具有重要生态服务功能和生态价值的水体、森林、草原、湿地、水源涵养地等生态系统的生态功能和价值退化或者受到损害的", "自然资源规划、生态环境、水务、农业农村、林草等主管部门和自然保护地的相关管理机构等", "", "依职责组织、指导、协调实施生态修复", .duty⟩
theorem rule_666ea80f18bf_20 (e : Evidence) :
    review check_666ea80f18bf_20 e = outcome check_666ea80f18bf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_666ea80f18bf_20.context = .yes ∧ e.party check_666ea80f18bf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666ea80f18bf_20.action = .yes ∧ qualification check_666ea80f18bf_20 e = .yes :=
  review_iff check_666ea80f18bf_20 e
example : tests check_666ea80f18bf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第二条（节选）　在本市行政区域内从事防雷减灾活动，应当遵守本条例。
适用语境与履行义务
-/
def check_c9ecac3a64b9_2 : Rule :=
  ⟨"在本市行政区域内从事防雷减灾活动", "在本市行政区域内从事防雷减灾活动", "", "遵守本条例", .duty⟩
theorem rule_c9ecac3a64b9_2 (e : Evidence) :
    review check_c9ecac3a64b9_2 e = outcome check_c9ecac3a64b9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9ecac3a64b9_2.context = .yes ∧ e.party check_c9ecac3a64b9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9ecac3a64b9_2.action = .yes ∧ qualification check_c9ecac3a64b9_2 e = .yes :=
  review_iff check_c9ecac3a64b9_2 e
example : tests check_c9ecac3a64b9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
