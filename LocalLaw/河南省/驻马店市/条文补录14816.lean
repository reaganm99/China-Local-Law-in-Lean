import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十条（节选）　对规划不足三千人的零星住宅建设或者组团开发区域，自然资源和规划部门应当进行区域统筹，合理规划幼儿园建设项目。
适用语境与履行义务
-/
def check_2e9d104412a2_10 : Rule :=
  ⟨"对规划不足三千人的零星住宅建设或者组团开发区域", "自然资源和规划部门", "", "进行区域统筹，合理规划幼儿园建设项目", .duty⟩
theorem rule_2e9d104412a2_10 (e : Evidence) :
    review check_2e9d104412a2_10 e = outcome check_2e9d104412a2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9d104412a2_10.context = .yes ∧ e.party check_2e9d104412a2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9d104412a2_10.action = .yes ∧ qualification check_2e9d104412a2_10 e = .yes :=
  review_iff check_2e9d104412a2_10 e
example : tests check_2e9d104412a2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十二条（节选）　经批准的中小学校、幼儿园专项规划应当作为强制性内容纳入详细规划予以落实。
适用语境与履行义务
-/
def check_2e9d104412a2_12 : Rule :=
  ⟨"经批准的中小学校、幼儿园专项规划", "经批准的中小学校、幼儿园专项规划", "", "作为强制性内容纳入详细规划予以落实", .duty⟩
theorem rule_2e9d104412a2_12 (e : Evidence) :
    review check_2e9d104412a2_12 e = outcome check_2e9d104412a2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9d104412a2_12.context = .yes ∧ e.party check_2e9d104412a2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9d104412a2_12.action = .yes ∧ qualification check_2e9d104412a2_12 e = .yes :=
  review_iff check_2e9d104412a2_12 e
example : tests check_2e9d104412a2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十七条（节选）　因国家和省重大建设工程确需拆迁中小学校、幼儿园的，市、县（区）人民政府应当按照中小学校、幼儿园专项规划和先建后拆的原则，就近选址建设新校（园），新校（园）投入使用后再进行拆迁。
适用语境与履行义务
-/
def check_2e9d104412a2_17 : Rule :=
  ⟨"因国家和省重大建设工程确需拆迁中小学校、幼儿园的", "市、县（区）人民政府", "", "按照中小学校、幼儿园专项规划和先建后拆的原则，就近选址建设新校（园），新校（园）投入使用后再进行拆迁", .duty⟩
theorem rule_2e9d104412a2_17 (e : Evidence) :
    review check_2e9d104412a2_17 e = outcome check_2e9d104412a2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9d104412a2_17.context = .yes ∧ e.party check_2e9d104412a2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9d104412a2_17.action = .yes ∧ qualification check_2e9d104412a2_17 e = .yes :=
  review_iff check_2e9d104412a2_17 e
example : tests check_2e9d104412a2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第二十四条（节选）　配套建设中小学校、幼儿园应当与城区居民住宅建设项目同时办理相关审批手续，与居民住宅建设项目同步设计、同步施工、同步验收、同步交付使用。
适用语境与履行义务
-/
def check_2e9d104412a2_24 : Rule :=
  ⟨"配套建设中小学校、幼儿园", "配套建设中小学校、幼儿园", "", "与城区居民住宅建设项目同时办理相关审批手续，与居民住宅建设项目同步设计、同步施工、同步验收、同步交付使用", .duty⟩
theorem rule_2e9d104412a2_24 (e : Evidence) :
    review check_2e9d104412a2_24 e = outcome check_2e9d104412a2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9d104412a2_24.context = .yes ∧ e.party check_2e9d104412a2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9d104412a2_24.action = .yes ∧ qualification check_2e9d104412a2_24 e = .yes :=
  review_iff check_2e9d104412a2_24 e
example : tests check_2e9d104412a2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第四条（节选）　市政设施管理应当坚持政府主导、统筹规划、配套建设、建管并重、协调发展、高效便民的原则。
适用语境与履行义务
-/
def check_6bfc63f50cca_4 : Rule :=
  ⟨"市政设施管理", "市政设施管理", "", "坚持政府主导、统筹规划、配套建设、建管并重、协调发展、高效便民的原则", .duty⟩
theorem rule_6bfc63f50cca_4 (e : Evidence) :
    review check_6bfc63f50cca_4 e = outcome check_6bfc63f50cca_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_4.context = .yes ∧ e.party check_6bfc63f50cca_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_4.action = .yes ∧ qualification check_6bfc63f50cca_4 e = .yes :=
  review_iff check_6bfc63f50cca_4 e
example : tests check_6bfc63f50cca_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十一条（节选）　市政设施的设计、施工应当符合有关技术标准和规范。
适用语境与履行义务
-/
def check_6bfc63f50cca_11 : Rule :=
  ⟨"市政设施的设计、施工", "市政设施的设计、施工", "", "符合有关技术标准和规范", .duty⟩
theorem rule_6bfc63f50cca_11 (e : Evidence) :
    review check_6bfc63f50cca_11 e = outcome check_6bfc63f50cca_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_11.context = .yes ∧ e.party check_6bfc63f50cca_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_11.action = .yes ∧ qualification check_6bfc63f50cca_11 e = .yes :=
  review_iff check_6bfc63f50cca_11 e
example : tests check_6bfc63f50cca_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十七条（节选）　市政设施养护、维修工程的施工单位，应当在施工现场显著位置公示项目名称、施工单位、项目责任人、施工期限、监督电话等内容。
适用语境与履行义务
-/
def check_6bfc63f50cca_17 : Rule :=
  ⟨"市政设施养护、维修工程的施工单位", "市政设施养护、维修工程的施工单位", "", "在施工现场显著位置公示项目名称、施工单位、项目责任人、施工期限、监督电话等内容", .duty⟩
theorem rule_6bfc63f50cca_17 (e : Evidence) :
    review check_6bfc63f50cca_17 e = outcome check_6bfc63f50cca_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_17.context = .yes ∧ e.party check_6bfc63f50cca_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_17.action = .yes ∧ qualification check_6bfc63f50cca_17 e = .yes :=
  review_iff check_6bfc63f50cca_17 e
example : tests check_6bfc63f50cca_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十四条（节选）　城市道路应当保持平整完好。
适用语境与履行义务
-/
def check_6bfc63f50cca_24 : Rule :=
  ⟨"城市道路", "城市道路", "", "保持平整完好", .duty⟩
theorem rule_6bfc63f50cca_24 (e : Evidence) :
    review check_6bfc63f50cca_24 e = outcome check_6bfc63f50cca_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_24.context = .yes ∧ e.party check_6bfc63f50cca_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_24.action = .yes ∧ qualification check_6bfc63f50cca_24 e = .yes :=
  review_iff check_6bfc63f50cca_24 e
example : tests check_6bfc63f50cca_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二十七条（节选）　车辆通过城市桥涵时，应当遵守限载、限高、限宽、限长和限速等相关规定。
适用语境与履行义务
-/
def check_6bfc63f50cca_27 : Rule :=
  ⟨"车辆通过城市桥涵时", "车辆通过城市桥涵时", "", "遵守限载、限高、限宽、限长和限速等相关规定", .duty⟩
theorem rule_6bfc63f50cca_27 (e : Evidence) :
    review check_6bfc63f50cca_27 e = outcome check_6bfc63f50cca_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfc63f50cca_27.context = .yes ∧ e.party check_6bfc63f50cca_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfc63f50cca_27.action = .yes ∧ qualification check_6bfc63f50cca_27 e = .yes :=
  review_iff check_6bfc63f50cca_27 e
example : tests check_6bfc63f50cca_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第七条（节选）　国家公职人员、社会公众人物等应当在文明行为促进工作中发挥表率作用。
适用语境与履行义务
-/
def check_106b3a7d4343_7 : Rule :=
  ⟨"国家公职人员、社会公众人物等", "国家公职人员、社会公众人物等", "", "在文明行为促进工作中发挥表率作用", .duty⟩
theorem rule_106b3a7d4343_7 (e : Evidence) :
    review check_106b3a7d4343_7 e = outcome check_106b3a7d4343_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_106b3a7d4343_7.context = .yes ∧ e.party check_106b3a7d4343_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_106b3a7d4343_7.action = .yes ∧ qualification check_106b3a7d4343_7 e = .yes :=
  review_iff check_106b3a7d4343_7 e
example : tests check_106b3a7d4343_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第八条（节选）　报纸、广播、电视、政府门户网站等媒体应当宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围。
适用语境与履行义务
-/
def check_106b3a7d4343_8 : Rule :=
  ⟨"报纸、广播、电视、政府门户网站等媒体", "报纸、广播、电视、政府门户网站等媒体", "", "宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围", .duty⟩
theorem rule_106b3a7d4343_8 (e : Evidence) :
    review check_106b3a7d4343_8 e = outcome check_106b3a7d4343_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_106b3a7d4343_8.context = .yes ∧ e.party check_106b3a7d4343_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_106b3a7d4343_8.action = .yes ∧ qualification check_106b3a7d4343_8 e = .yes :=
  review_iff check_106b3a7d4343_8 e
example : tests check_106b3a7d4343_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
