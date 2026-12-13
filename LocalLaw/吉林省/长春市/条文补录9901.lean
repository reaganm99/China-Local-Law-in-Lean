import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十条（节选）　经主任或者主任委托主持会议的副主任同意，可以增加有关人员列席会议。
可选行为记录
-/
def check_9cd8f479527a_10 : Rule :=
  ⟨"经主任或者主任委托主持会议的副主任同意，", "增加有关人员列席会议", .ordinary⟩
theorem rule_9cd8f479527a_10 (e : Evidence) :
    (review check_9cd8f479527a_10 e = success check_9cd8f479527a_10.mode ↔
      e.scope check_9cd8f479527a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9cd8f479527a_10 e = .yes ∧ e.actionRecord check_9cd8f479527a_10.action = .yes) ∧
    (review check_9cd8f479527a_10 e = .unused ↔
      e.scope check_9cd8f479527a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9cd8f479527a_10 e, unused_iff check_9cd8f479527a_10 e⟩
example : tests check_9cd8f479527a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十七条（节选）　提议案机关的负责人或者提案人，可以在常务委员会会议上对议案作补充说明。
可选行为记录
-/
def check_9873515ea450_27 : Rule :=
  ⟨"提议案机关的负责人或者提案人，", "在常务委员会会议上对议案作补充说明", .ordinary⟩
theorem rule_9873515ea450_27 (e : Evidence) :
    (review check_9873515ea450_27 e = success check_9873515ea450_27.mode ↔
      e.scope check_9873515ea450_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9873515ea450_27 e = .yes ∧ e.actionRecord check_9873515ea450_27.action = .yes) ∧
    (review check_9873515ea450_27 e = .unused ↔
      e.scope check_9873515ea450_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9873515ea450_27 e, unused_iff check_9873515ea450_27 e⟩
example : tests check_9873515ea450_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十九条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_9873515ea450_39 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_9873515ea450_39 (e : Evidence) :
    (review check_9873515ea450_39 e = success check_9873515ea450_39.mode ↔
      e.scope check_9873515ea450_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9873515ea450_39 e = .yes ∧ e.actionRecord check_9873515ea450_39.action = .yes) ∧
    (review check_9873515ea450_39 e = .unused ↔
      e.scope check_9873515ea450_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9873515ea450_39 e, unused_iff check_9873515ea450_39 e⟩
example : tests check_9873515ea450_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第二十九条（节选）　公园内可以配置清洁能源的交通工具。
可选行为记录
-/
def check_5dd8178d2b35_29 : Rule :=
  ⟨"公园内", "配置清洁能源的交通工具", .ordinary⟩
theorem rule_5dd8178d2b35_29 (e : Evidence) :
    (review check_5dd8178d2b35_29 e = success check_5dd8178d2b35_29.mode ↔
      e.scope check_5dd8178d2b35_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5dd8178d2b35_29 e = .yes ∧ e.actionRecord check_5dd8178d2b35_29.action = .yes) ∧
    (review check_5dd8178d2b35_29 e = .unused ↔
      e.scope check_5dd8178d2b35_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5dd8178d2b35_29 e, unused_iff check_5dd8178d2b35_29 e⟩
example : tests check_5dd8178d2b35_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十四条（节选）　列入常务委员会会议议程的重要法规案，经主任会议决定，可以将法规草案在《长春日报》上公布，征求意见。
可选行为记录
-/
def check_3808b0159140_34 : Rule :=
  ⟨"列入常务委员会会议议程的重要法规案，经主任会议决定，", "将法规草案在《长春日报》上公布，征求意见", .ordinary⟩
theorem rule_3808b0159140_34 (e : Evidence) :
    (review check_3808b0159140_34 e = success check_3808b0159140_34.mode ↔
      e.scope check_3808b0159140_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3808b0159140_34 e = .yes ∧ e.actionRecord check_3808b0159140_34.action = .yes) ∧
    (review check_3808b0159140_34 e = .unused ↔
      e.scope check_3808b0159140_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3808b0159140_34 e, unused_iff check_3808b0159140_34 e⟩
example : tests check_3808b0159140_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十条（节选）　少数民族人口占全村总人口30％以上的村，可以称为少数民族聚居村。
可选行为记录
-/
def check_0f14257b68c7_10 : Rule :=
  ⟨"少数民族人口占全村总人口30％以上的村，", "称为少数民族聚居村", .ordinary⟩
theorem rule_0f14257b68c7_10 (e : Evidence) :
    (review check_0f14257b68c7_10 e = success check_0f14257b68c7_10.mode ↔
      e.scope check_0f14257b68c7_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0f14257b68c7_10 e = .yes ∧ e.actionRecord check_0f14257b68c7_10.action = .yes) ∧
    (review check_0f14257b68c7_10 e = .unused ↔
      e.scope check_0f14257b68c7_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0f14257b68c7_10 e, unused_iff check_0f14257b68c7_10 e⟩
example : tests check_0f14257b68c7_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第三十六条（节选）　专业采伐队可以由县级为单位组建。
可选行为记录
-/
def check_08b28a7c83e7_36 : Rule :=
  ⟨"专业采伐队", "由县级为单位组建", .ordinary⟩
theorem rule_08b28a7c83e7_36 (e : Evidence) :
    (review check_08b28a7c83e7_36 e = success check_08b28a7c83e7_36.mode ↔
      e.scope check_08b28a7c83e7_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_08b28a7c83e7_36 e = .yes ∧ e.actionRecord check_08b28a7c83e7_36.action = .yes) ∧
    (review check_08b28a7c83e7_36 e = .unused ↔
      e.scope check_08b28a7c83e7_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_08b28a7c83e7_36 e, unused_iff check_08b28a7c83e7_36 e⟩
example : tests check_08b28a7c83e7_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十四条（节选）　利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者可以依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等。
可选行为记录
-/
def check_61cff7ee9619_24 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者", "依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等", .ordinary⟩
theorem rule_61cff7ee9619_24 (e : Evidence) :
    (review check_61cff7ee9619_24 e = success check_61cff7ee9619_24.mode ↔
      e.scope check_61cff7ee9619_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_61cff7ee9619_24 e = .yes ∧ e.actionRecord check_61cff7ee9619_24.action = .yes) ∧
    (review check_61cff7ee9619_24 e = .unused ↔
      e.scope check_61cff7ee9619_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_61cff7ee9619_24 e, unused_iff check_61cff7ee9619_24 e⟩
example : tests check_61cff7ee9619_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十二条（节选）　前两款规定以外的严重精神障碍患者确有困难的，民政部门可以采取临时救助等措施，帮助其解决生活困难。
可选行为记录
-/
def check_8107e6000256_12 : Rule :=
  ⟨"前两款规定以外的严重精神障碍患者确有困难的，民政部门", "采取临时救助等措施，帮助其解决生活困难", .ordinary⟩
theorem rule_8107e6000256_12 (e : Evidence) :
    (review check_8107e6000256_12 e = success check_8107e6000256_12.mode ↔
      e.scope check_8107e6000256_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8107e6000256_12 e = .yes ∧ e.actionRecord check_8107e6000256_12.action = .yes) ∧
    (review check_8107e6000256_12 e = .unused ↔
      e.scope check_8107e6000256_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8107e6000256_12 e, unused_iff check_8107e6000256_12 e⟩
example : tests check_8107e6000256_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
