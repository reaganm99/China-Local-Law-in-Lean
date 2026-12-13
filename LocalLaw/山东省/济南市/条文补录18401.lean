import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十二条（节选）　市、区县人民政府及其有关部门应当推动产学研深度融合，
首项明确行为的履行义务
-/
def check_0a7fa5f7b162_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区县人民政府及其有关部门", "", "推动产学研深度融合", .duty⟩
theorem rule_0a7fa5f7b162_12 (e : Evidence) :
    review check_0a7fa5f7b162_12 e = outcome check_0a7fa5f7b162_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a7fa5f7b162_12.context = .yes ∧ e.party check_0a7fa5f7b162_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a7fa5f7b162_12.action = .yes ∧ qualification check_0a7fa5f7b162_12 e = .yes :=
  review_iff check_0a7fa5f7b162_12 e
example : tests check_0a7fa5f7b162_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第六条（节选）　公民举行集会、游行、示威必须有负责人，
首项明确行为的履行义务
-/
def check_e679374f2202_6 : Rule :=
  ⟨"公民举行集会、游行、示威", "本分句依上下文确定的适用主体", "", "有负责人", .duty⟩
theorem rule_e679374f2202_6 (e : Evidence) :
    review check_e679374f2202_6 e = outcome check_e679374f2202_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e679374f2202_6.context = .yes ∧ e.party check_e679374f2202_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e679374f2202_6.action = .yes ∧ qualification check_e679374f2202_6 e = .yes :=
  review_iff check_e679374f2202_6 e
example : tests check_e679374f2202_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十五条（节选）　集会、游行、示威的负责人在集会、游行、示威中，应当佩戴负责人标志，
首项明确行为的履行义务
-/
def check_e679374f2202_15 : Rule :=
  ⟨"集会、游行、示威的负责人在集会、游行、示威中，", "本分句依上下文确定的适用主体", "", "佩戴负责人标志", .duty⟩
theorem rule_e679374f2202_15 (e : Evidence) :
    review check_e679374f2202_15 e = outcome check_e679374f2202_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e679374f2202_15.context = .yes ∧ e.party check_e679374f2202_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e679374f2202_15.action = .yes ∧ qualification check_e679374f2202_15 e = .yes :=
  review_iff check_e679374f2202_15 e
example : tests check_e679374f2202_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第九条（节选）　城市供水设施工程施工图设计文件应当作为建设项目施工图审查的重要内容，
首项明确行为的履行义务
-/
def check_9af1d8333214_9 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供水设施工程施工图设计文件", "", "作为建设项目施工图审查的重要内容", .duty⟩
theorem rule_9af1d8333214_9 (e : Evidence) :
    review check_9af1d8333214_9 e = outcome check_9af1d8333214_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9af1d8333214_9.context = .yes ∧ e.party check_9af1d8333214_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9af1d8333214_9.action = .yes ∧ qualification check_9af1d8333214_9 e = .yes :=
  review_iff check_9af1d8333214_9 e
example : tests check_9af1d8333214_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十七条（节选）　城市集中供用热设施建设工程竣工，建设单位应当依法组织验收，
首项明确行为的履行义务
-/
def check_85792f03d51e_17 : Rule :=
  ⟨"城市集中供用热设施建设工程竣工", "建设单位", "依法", "组织验收", .duty⟩
theorem rule_85792f03d51e_17 (e : Evidence) :
    review check_85792f03d51e_17 e = outcome check_85792f03d51e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_85792f03d51e_17.context = .yes ∧ e.party check_85792f03d51e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85792f03d51e_17.action = .yes ∧ qualification check_85792f03d51e_17 e = .yes :=
  review_iff check_85792f03d51e_17 e
example : tests check_85792f03d51e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十二条（节选）　新建、改建、扩建地下管线等需要挖掘城市道路的单位，应当于每年十月三十一日前向市政设施主管部门报送下一年度道路挖掘计划，
首项明确行为的履行义务
-/
def check_1d68ba7b3e30_32 : Rule :=
  ⟨"新建、改建、扩建地下管线等需要挖掘城市道路的单位，", "本分句依上下文确定的适用主体", "", "于每年十月三十一日前向市政设施主管部门报送下一年度道路挖掘计划", .duty⟩
theorem rule_1d68ba7b3e30_32 (e : Evidence) :
    review check_1d68ba7b3e30_32 e = outcome check_1d68ba7b3e30_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d68ba7b3e30_32.context = .yes ∧ e.party check_1d68ba7b3e30_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d68ba7b3e30_32.action = .yes ∧ qualification check_1d68ba7b3e30_32 e = .yes :=
  review_iff check_1d68ba7b3e30_32 e
example : tests check_1d68ba7b3e30_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十三条（节选）　市、县（市、区）人民政府应当有计划地组织封山育林，
首项明确行为的履行义务
-/
def check_600cb1eb0c98_13 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "有计划地组织封山育林", .duty⟩
theorem rule_600cb1eb0c98_13 (e : Evidence) :
    review check_600cb1eb0c98_13 e = outcome check_600cb1eb0c98_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_600cb1eb0c98_13.context = .yes ∧ e.party check_600cb1eb0c98_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_600cb1eb0c98_13.action = .yes ∧ qualification check_600cb1eb0c98_13 e = .yes :=
  review_iff check_600cb1eb0c98_13 e
example : tests check_600cb1eb0c98_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十一条（节选）　生活垃圾分类收集、运输单位应当科学安排收集、运输作业时间，
首项明确行为的履行义务
-/
def check_5792722dfe78_31 : Rule :=
  ⟨"本条适用范围与共同条件", "生活垃圾分类收集、运输单位", "", "科学安排收集、运输作业时间", .duty⟩
theorem rule_5792722dfe78_31 (e : Evidence) :
    review check_5792722dfe78_31 e = outcome check_5792722dfe78_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5792722dfe78_31.context = .yes ∧ e.party check_5792722dfe78_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5792722dfe78_31.action = .yes ∧ qualification check_5792722dfe78_31 e = .yes :=
  review_iff check_5792722dfe78_31 e
example : tests check_5792722dfe78_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十一条（节选）　本市各级人民政府及其部门应当依法及时、准确、完整地公开政府信息，
首项明确行为的履行义务
-/
def check_dab875d950e5_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本市各级人民政府及其部门", "", "依法及时、准确、完整地公开政府信息", .duty⟩
theorem rule_dab875d950e5_11 (e : Evidence) :
    review check_dab875d950e5_11 e = outcome check_dab875d950e5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_dab875d950e5_11.context = .yes ∧ e.party check_dab875d950e5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dab875d950e5_11.action = .yes ∧ qualification check_dab875d950e5_11 e = .yes :=
  review_iff check_dab875d950e5_11 e
example : tests check_dab875d950e5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十一条（节选）　科技工作者在完成本职工作和不侵犯本单位技术权益及经济利益的前提下，可以从事业余科技服务活动，
首项明确行为的选择办理
-/
def check_a73b39daba73_21 : Rule :=
  ⟨"科技工作者在完成本职工作和不侵犯本单位技术权益及经济利益的前提下，", "本分句依上下文确定的适用主体", "", "从事业余科技服务活动", .choice⟩
theorem rule_a73b39daba73_21 (e : Evidence) :
    review check_a73b39daba73_21 e = outcome check_a73b39daba73_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a73b39daba73_21.context = .yes ∧ e.party check_a73b39daba73_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a73b39daba73_21.action = .yes ∧ qualification check_a73b39daba73_21 e = .yes :=
  review_iff check_a73b39daba73_21 e
example : tests check_a73b39daba73_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第二十条（节选）　公民、法人和其他组织可以通过12345市民服务热线等方式对行政审批服务部门和监督管理部门违法违规行为进行投诉和举报，
首项明确行为的选择办理
-/
def check_a9954c042f91_20 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "通过12345市民服务热线等方式对行政审批服务部门和监督管理部门违法违规行为进行投诉和举报", .choice⟩
theorem rule_a9954c042f91_20 (e : Evidence) :
    review check_a9954c042f91_20 e = outcome check_a9954c042f91_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9954c042f91_20.context = .yes ∧ e.party check_a9954c042f91_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9954c042f91_20.action = .yes ∧ qualification check_a9954c042f91_20 e = .yes :=
  review_iff check_a9954c042f91_20 e
example : tests check_a9954c042f91_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
