import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十七条（节选）　有关部门应当引导和监督场馆单位和服务单位提升服务质量，完善收费机制，明确收费标准，降低办展参展和办会参会成本。
适用语境与履行义务
-/
def check_3f2aa6336533_17 : Rule :=
  ⟨"有关部门", "有关部门", "", "引导和监督场馆单位和服务单位提升服务质量，完善收费机制，明确收费标准，降低办展参展和办会参会成本", .duty⟩
theorem rule_3f2aa6336533_17 (e : Evidence) :
    review check_3f2aa6336533_17 e = outcome check_3f2aa6336533_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f2aa6336533_17.context = .yes ∧ e.party check_3f2aa6336533_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f2aa6336533_17.action = .yes ∧ qualification check_3f2aa6336533_17 e = .yes :=
  review_iff check_3f2aa6336533_17 e
example : tests check_3f2aa6336533_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十一条（节选）　核定单位补缴缓缴的职工住房公积金数额时，职工年度月平均工资按照单位或者职工提供的相关证明材料确定，住房公积金缴存比例不得低于经批准的当年最低缴存比例。
适用语境与禁止行为
-/
def check_1d3b17c1168b_21 : Rule :=
  ⟨"核定单位补缴缓缴的职工住房公积金数额时，职工年度月平均工资按照单位或者职工提供的相关证明材料确定", "住房公积金缴存比例", "", "低于经批准的当年最低缴存比例", .ban⟩
theorem rule_1d3b17c1168b_21 (e : Evidence) :
    review check_1d3b17c1168b_21 e = outcome check_1d3b17c1168b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d3b17c1168b_21.context = .yes ∧ e.party check_1d3b17c1168b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d3b17c1168b_21.action = .yes ∧ qualification check_1d3b17c1168b_21 e = .yes :=
  review_iff check_1d3b17c1168b_21 e
example : tests check_1d3b17c1168b_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第二十四条（节选）　城市生活垃圾应当逐步做到分类收集、贮存和运输，实行无害化处置和综合利用。
适用语境与履行义务
-/
def check_010ccf4d1ae8_24 : Rule :=
  ⟨"城市生活垃圾", "城市生活垃圾", "", "逐步做到分类收集、贮存和运输，实行无害化处置和综合利用", .duty⟩
theorem rule_010ccf4d1ae8_24 (e : Evidence) :
    review check_010ccf4d1ae8_24 e = outcome check_010ccf4d1ae8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_010ccf4d1ae8_24.context = .yes ∧ e.party check_010ccf4d1ae8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_010ccf4d1ae8_24.action = .yes ∧ qualification check_010ccf4d1ae8_24 e = .yes :=
  review_iff check_010ccf4d1ae8_24 e
example : tests check_010ccf4d1ae8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十五条（节选）　新闻媒体应当加强平安建设工作和见义勇为典型事迹的公益宣传，引导公民参与平安建设。
适用语境与履行义务
-/
def check_0031ec4127a1_45 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "加强平安建设工作和见义勇为典型事迹的公益宣传，引导公民参与平安建设", .duty⟩
theorem rule_0031ec4127a1_45 (e : Evidence) :
    review check_0031ec4127a1_45 e = outcome check_0031ec4127a1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_45.context = .yes ∧ e.party check_0031ec4127a1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_45.action = .yes ∧ qualification check_0031ec4127a1_45 e = .yes :=
  review_iff check_0031ec4127a1_45 e
example : tests check_0031ec4127a1_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十五条（节选）　承担行政执法职责的部门应当进行文明行为促进法律法规的普法宣传教育，及时处理投诉、举报，制止不文明行为，依法查处违法行为。
适用语境与履行义务
-/
def check_e183ce488332_25 : Rule :=
  ⟨"承担行政执法职责的部门", "承担行政执法职责的部门", "", "进行文明行为促进法律法规的普法宣传教育，及时处理投诉、举报，制止不文明行为，依法查处违法行为", .duty⟩
theorem rule_e183ce488332_25 (e : Evidence) :
    review check_e183ce488332_25 e = outcome check_e183ce488332_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e183ce488332_25.context = .yes ∧ e.party check_e183ce488332_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e183ce488332_25.action = .yes ∧ qualification check_e183ce488332_25 e = .yes :=
  review_iff check_e183ce488332_25 e
example : tests check_e183ce488332_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第六条（节选）　市生态环境主管部门和其他负有机动车和非道路移动机械排放污染防治监督管理职责的部门，应当依法向社会公开机动车和非道路移动机械排放污染防治信息。
适用语境与履行义务
-/
def check_007f4facfc71_6 : Rule :=
  ⟨"市生态环境主管部门和其他负有机动车和非道路移动机械排放污染防治监督管理职责的部门", "市生态环境主管部门和其他负有机动车和非道路移动机械排放污染防治监督管理职责的部门", "", "依法向社会公开机动车和非道路移动机械排放污染防治信息", .duty⟩
theorem rule_007f4facfc71_6 (e : Evidence) :
    review check_007f4facfc71_6 e = outcome check_007f4facfc71_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_007f4facfc71_6.context = .yes ∧ e.party check_007f4facfc71_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_007f4facfc71_6.action = .yes ∧ qualification check_007f4facfc71_6 e = .yes :=
  review_iff check_007f4facfc71_6 e
example : tests check_007f4facfc71_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十三条（节选）　火化遗体必须凭死亡证明和丧事承办人签署的同意火化确认书办理。
适用语境与履行义务
-/
def check_7017398b2769_23 : Rule :=
  ⟨"火化遗体", "火化遗体", "", "凭死亡证明和丧事承办人签署的同意火化确认书办理", .duty⟩
theorem rule_7017398b2769_23 (e : Evidence) :
    review check_7017398b2769_23 e = outcome check_7017398b2769_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7017398b2769_23.context = .yes ∧ e.party check_7017398b2769_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7017398b2769_23.action = .yes ∧ qualification check_7017398b2769_23 e = .yes :=
  review_iff check_7017398b2769_23 e
example : tests check_7017398b2769_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十一条（节选）　因自然条件等原因，不适合布设围油栏的，应当采取有效的替代措施。
适用语境与履行义务
-/
def check_4f541893adba_31 : Rule :=
  ⟨"因自然条件等原因，不适合布设围油栏的", "因自然条件等原因，不适合布设围油栏的", "", "采取有效的替代措施", .duty⟩
theorem rule_4f541893adba_31 (e : Evidence) :
    review check_4f541893adba_31 e = outcome check_4f541893adba_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f541893adba_31.context = .yes ∧ e.party check_4f541893adba_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f541893adba_31.action = .yes ∧ qualification check_4f541893adba_31 e = .yes :=
  review_iff check_4f541893adba_31 e
example : tests check_4f541893adba_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十二条（节选）　市、区县（市）人民政府及其环境卫生、住房和城乡建设、农业农村等有关部门，街道办事处、乡（镇）人民政府应当重点支持住宅小区、农村集中居住点生活垃圾分类投放管理责任人履行生活垃圾分类投放管理职责，对成绩突出的管理责任人给予表彰奖励。
适用语境与履行义务
-/
def check_9a13eacbc090_42 : Rule :=
  ⟨"市、区县（市）人民政府及其环境卫生、住房和城乡建设、农业农村等有关部门", "街道办事处、乡（镇）人民政府", "", "重点支持住宅小区、农村集中居住点生活垃圾分类投放管理责任人履行生活垃圾分类投放管理职责，对成绩突出的管理责任人给予表彰奖励", .duty⟩
theorem rule_9a13eacbc090_42 (e : Evidence) :
    review check_9a13eacbc090_42 e = outcome check_9a13eacbc090_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a13eacbc090_42.context = .yes ∧ e.party check_9a13eacbc090_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a13eacbc090_42.action = .yes ∧ qualification check_9a13eacbc090_42 e = .yes :=
  review_iff check_9a13eacbc090_42 e
example : tests check_9a13eacbc090_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十一条（节选）　交通疏解方案应当在实施日的七日前在本市主要媒体上发布。
适用语境与履行义务
-/
def check_22e2bec29548_31 : Rule :=
  ⟨"交通疏解方案", "交通疏解方案", "", "在实施日的七日前在本市主要媒体上发布", .duty⟩
theorem rule_22e2bec29548_31 (e : Evidence) :
    review check_22e2bec29548_31 e = outcome check_22e2bec29548_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_31.context = .yes ∧ e.party check_22e2bec29548_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_31.action = .yes ∧ qualification check_22e2bec29548_31 e = .yes :=
  review_iff check_22e2bec29548_31 e
example : tests check_22e2bec29548_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十二条（节选）　收费项目名称、标准等应当公示。
适用语境与履行义务
-/
def check_83b81b3316f7_22 : Rule :=
  ⟨"收费项目名称、标准等", "收费项目名称、标准等", "", "公示", .duty⟩
theorem rule_83b81b3316f7_22 (e : Evidence) :
    review check_83b81b3316f7_22 e = outcome check_83b81b3316f7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_83b81b3316f7_22.context = .yes ∧ e.party check_83b81b3316f7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83b81b3316f7_22.action = .yes ∧ qualification check_83b81b3316f7_22 e = .yes :=
  review_iff check_83b81b3316f7_22 e
example : tests check_83b81b3316f7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第五条（节选）　长沙铜官窑遗址保护管理机构负责遗址的日常保护和管理工作，文化等相关管理部门可以依法委托长沙铜官窑遗址保护管理机构行使与遗址保护有关的行政管理职权。
适用语境与选择办理
-/
def check_ccf8c61819f7_5 : Rule :=
  ⟨"长沙铜官窑遗址保护管理机构负责遗址的日常保护和管理工作", "文化等相关管理部门", "", "依法委托长沙铜官窑遗址保护管理机构行使与遗址保护有关的行政管理职权", .choice⟩
theorem rule_ccf8c61819f7_5 (e : Evidence) :
    review check_ccf8c61819f7_5 e = outcome check_ccf8c61819f7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf8c61819f7_5.context = .yes ∧ e.party check_ccf8c61819f7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf8c61819f7_5.action = .yes ∧ qualification check_ccf8c61819f7_5 e = .yes :=
  review_iff check_ccf8c61819f7_5 e
example : tests check_ccf8c61819f7_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
