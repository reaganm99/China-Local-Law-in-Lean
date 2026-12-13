import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十八条（节选）　乡、民族乡、镇人民代表大会设专职主席一人，可以设专职副主席一至两人。
可选行为记录
-/
def check_9b97a36c3f65_28 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会设专职主席一人，", "设专职副主席一至两人", .ordinary⟩
theorem rule_9b97a36c3f65_28 (e : Evidence) :
    (review check_9b97a36c3f65_28 e = success check_9b97a36c3f65_28.mode ↔
      e.scope check_9b97a36c3f65_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b97a36c3f65_28 e = .yes ∧ e.actionRecord check_9b97a36c3f65_28.action = .yes) ∧
    (review check_9b97a36c3f65_28 e = .unused ↔
      e.scope check_9b97a36c3f65_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b97a36c3f65_28 e, unused_iff check_9b97a36c3f65_28 e⟩
example : tests check_9b97a36c3f65_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第三条（节选）　省人大常委会直接与代表联系，也可以通过各选举单位与代表联系。
可选行为记录
-/
def check_aab7dead4818_3 : Rule :=
  ⟨"省人大常委会直接与代表联系，也", "通过各选举单位与代表联系", .ordinary⟩
theorem rule_aab7dead4818_3 (e : Evidence) :
    (review check_aab7dead4818_3 e = success check_aab7dead4818_3.mode ↔
      e.scope check_aab7dead4818_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aab7dead4818_3 e = .yes ∧ e.actionRecord check_aab7dead4818_3.action = .yes) ∧
    (review check_aab7dead4818_3 e = .unused ↔
      e.scope check_aab7dead4818_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aab7dead4818_3 e, unused_iff check_aab7dead4818_3 e⟩
example : tests check_aab7dead4818_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十四条（节选）　在省人民代表大会闭会期间，由常务委员会主任会议提名，常务委员会会议可以补充任命专门委员会个别副主任委员和部分委员。
可选行为记录
-/
def check_07c7abefa00e_34 : Rule :=
  ⟨"在省人民代表大会闭会期间，由常务委员会主任会议提名，常务委员会会议", "补充任命专门委员会个别副主任委员和部分委员", .ordinary⟩
theorem rule_07c7abefa00e_34 (e : Evidence) :
    (review check_07c7abefa00e_34 e = success check_07c7abefa00e_34.mode ↔
      e.scope check_07c7abefa00e_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_07c7abefa00e_34 e = .yes ∧ e.actionRecord check_07c7abefa00e_34.action = .yes) ∧
    (review check_07c7abefa00e_34 e = .unused ↔
      e.scope check_07c7abefa00e_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_07c7abefa00e_34 e, unused_iff check_07c7abefa00e_34 e⟩
example : tests check_07c7abefa00e_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十一条（节选）　常务委员会联组会议，可以听取和审议专门委员会或者常务委员会办公厅、工作委员会对议案审议或者研究意见的汇报，对会议议题进行讨论。
可选行为记录
-/
def check_e2000a668a9f_31 : Rule :=
  ⟨"常务委员会联组会议，", "听取和审议专门委员会或者常务委员会办公厅、工作委员会对议案审议或者研究意见的汇报，对会议议题进行讨论", .ordinary⟩
theorem rule_e2000a668a9f_31 (e : Evidence) :
    (review check_e2000a668a9f_31 e = success check_e2000a668a9f_31.mode ↔
      e.scope check_e2000a668a9f_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2000a668a9f_31 e = .yes ∧ e.actionRecord check_e2000a668a9f_31.action = .yes) ∧
    (review check_e2000a668a9f_31 e = .unused ↔
      e.scope check_e2000a668a9f_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2000a668a9f_31 e, unused_iff check_e2000a668a9f_31 e⟩
example : tests check_e2000a668a9f_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十二条（节选）　提议案的机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_e2000a668a9f_32 : Rule :=
  ⟨"提议案的机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_e2000a668a9f_32 (e : Evidence) :
    (review check_e2000a668a9f_32 e = success check_e2000a668a9f_32.mode ↔
      e.scope check_e2000a668a9f_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2000a668a9f_32 e = .yes ∧ e.actionRecord check_e2000a668a9f_32.action = .yes) ∧
    (review check_e2000a668a9f_32 e = .unused ↔
      e.scope check_e2000a668a9f_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2000a668a9f_32 e, unused_iff check_e2000a668a9f_32 e⟩
example : tests check_e2000a668a9f_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十七条（节选）　常务委员会全体会议听取报告后，召开分组会议对报告进行审议，也可以召开联组会议或者全体会议进行审议。
可选行为记录
-/
def check_e2000a668a9f_37 : Rule :=
  ⟨"常务委员会全体会议听取报告后，召开分组会议对报告进行审议，也", "召开联组会议或者全体会议进行审议", .ordinary⟩
theorem rule_e2000a668a9f_37 (e : Evidence) :
    (review check_e2000a668a9f_37 e = success check_e2000a668a9f_37.mode ↔
      e.scope check_e2000a668a9f_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2000a668a9f_37 e = .yes ∧ e.actionRecord check_e2000a668a9f_37.action = .yes) ∧
    (review check_e2000a668a9f_37 e = .unused ↔
      e.scope check_e2000a668a9f_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2000a668a9f_37 e, unused_iff check_e2000a668a9f_37 e⟩
example : tests check_e2000a668a9f_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十一条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_e2000a668a9f_41 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_e2000a668a9f_41 (e : Evidence) :
    (review check_e2000a668a9f_41 e = success check_e2000a668a9f_41.mode ↔
      e.scope check_e2000a668a9f_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2000a668a9f_41 e = .yes ∧ e.actionRecord check_e2000a668a9f_41.action = .yes) ∧
    (review check_e2000a668a9f_41 e = .unused ↔
      e.scope check_e2000a668a9f_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2000a668a9f_41 e, unused_iff check_e2000a668a9f_41 e⟩
example : tests check_e2000a668a9f_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十八条（节选）　设区的市、自治州和县级人民代表大会议事可以参照本规则。
可选行为记录
-/
def check_b84ce2eb02a2_68 : Rule :=
  ⟨"设区的市、自治州和县级人民代表大会议事", "参照本规则", .ordinary⟩
theorem rule_b84ce2eb02a2_68 (e : Evidence) :
    (review check_b84ce2eb02a2_68 e = success check_b84ce2eb02a2_68.mode ↔
      e.scope check_b84ce2eb02a2_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b84ce2eb02a2_68 e = .yes ∧ e.actionRecord check_b84ce2eb02a2_68.action = .yes) ∧
    (review check_b84ce2eb02a2_68 e = .unused ↔
      e.scope check_b84ce2eb02a2_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b84ce2eb02a2_68 e, unused_iff check_b84ce2eb02a2_68 e⟩
example : tests check_b84ce2eb02a2_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十六条（节选）　人民调解员的任期与所属人民调解委员会的任期相同，可以连选连任或者续聘。
可选行为记录
-/
def check_b40bb51e2733_16 : Rule :=
  ⟨"人民调解员的任期与所属人民调解委员会的任期相同，", "连选连任或者续聘", .ordinary⟩
theorem rule_b40bb51e2733_16 (e : Evidence) :
    (review check_b40bb51e2733_16 e = success check_b40bb51e2733_16.mode ↔
      e.scope check_b40bb51e2733_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b40bb51e2733_16 e = .yes ∧ e.actionRecord check_b40bb51e2733_16.action = .yes) ∧
    (review check_b40bb51e2733_16 e = .unused ↔
      e.scope check_b40bb51e2733_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b40bb51e2733_16 e, unused_iff check_b40bb51e2733_16 e⟩
example : tests check_b40bb51e2733_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十条（节选）　疑难、复杂的民间纠纷和跨地区、跨单位的民间纠纷，由乡、民族乡、镇、街道人民调解委员会受理调解，也可以由共同的上级人民政府指定相关的人民调解委员会共同调解。
可选行为记录
-/
def check_b40bb51e2733_20 : Rule :=
  ⟨"疑难、复杂的民间纠纷和跨地区、跨单位的民间纠纷，由乡、民族乡、镇、街道人民调解委员会受理调解，也", "由共同的上级人民政府指定相关的人民调解委员会共同调解", .ordinary⟩
theorem rule_b40bb51e2733_20 (e : Evidence) :
    (review check_b40bb51e2733_20 e = success check_b40bb51e2733_20.mode ↔
      e.scope check_b40bb51e2733_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b40bb51e2733_20 e = .yes ∧ e.actionRecord check_b40bb51e2733_20.action = .yes) ∧
    (review check_b40bb51e2733_20 e = .unused ↔
      e.scope check_b40bb51e2733_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b40bb51e2733_20 e, unused_iff check_b40bb51e2733_20 e⟩
example : tests check_b40bb51e2733_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二十五条（节选）　人民调解委员会调解纠纷，一般在专门设置的调解场所进行，根据需要也可以在便利当事人的其他场所进行。
可选行为记录
-/
def check_b40bb51e2733_25 : Rule :=
  ⟨"人民调解委员会调解纠纷，一般在专门设置的调解场所进行，根据需要也", "在便利当事人的其他场所进行", .ordinary⟩
theorem rule_b40bb51e2733_25 (e : Evidence) :
    (review check_b40bb51e2733_25 e = success check_b40bb51e2733_25.mode ↔
      e.scope check_b40bb51e2733_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b40bb51e2733_25 e = .yes ∧ e.actionRecord check_b40bb51e2733_25.action = .yes) ∧
    (review check_b40bb51e2733_25 e = .unused ↔
      e.scope check_b40bb51e2733_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b40bb51e2733_25 e, unused_iff check_b40bb51e2733_25 e⟩
example : tests check_b40bb51e2733_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十九条（节选）　工会和企业代表组织可以从熟悉劳动工资、企业管理、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为企业方或者职工方提供法律法规和政策咨询，接受委托代表一方向另一方提出协商要求，参与工资集体协商和工资集体合同履约情况的监督检查。
可选行为记录
-/
def check_2e4dd505878b_19 : Rule :=
  ⟨"工会和企业代表组织", "从熟悉劳动工资、企业管理、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为企业方或者职工方提供法律法规和政策咨询，接受委托代表一方向另一方提出协商要求，参与工资集体协商和工资集体合同履约情况的监督检查", .ordinary⟩
theorem rule_2e4dd505878b_19 (e : Evidence) :
    (review check_2e4dd505878b_19 e = success check_2e4dd505878b_19.mode ↔
      e.scope check_2e4dd505878b_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2e4dd505878b_19 e = .yes ∧ e.actionRecord check_2e4dd505878b_19.action = .yes) ∧
    (review check_2e4dd505878b_19 e = .unused ↔
      e.scope check_2e4dd505878b_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2e4dd505878b_19 e, unused_iff check_2e4dd505878b_19 e⟩
example : tests check_2e4dd505878b_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第二十条（节选）　各级人民政府在保护生态环境的前提下，可以在自然保护地一般控制区划定适当区域开展生态教育、自然体验、生态旅游等活动，构建高品质、多样化的生态产品体系。
可选行为记录
-/
def check_725980c6b219_20 : Rule :=
  ⟨"各级人民政府在保护生态环境的前提下，", "在自然保护地一般控制区划定适当区域开展生态教育、自然体验、生态旅游等活动，构建高品质、多样化的生态产品体系", .ordinary⟩
theorem rule_725980c6b219_20 (e : Evidence) :
    (review check_725980c6b219_20 e = success check_725980c6b219_20.mode ↔
      e.scope check_725980c6b219_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_725980c6b219_20 e = .yes ∧ e.actionRecord check_725980c6b219_20.action = .yes) ∧
    (review check_725980c6b219_20 e = .unused ↔
      e.scope check_725980c6b219_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_725980c6b219_20 e, unused_iff check_725980c6b219_20 e⟩
example : tests check_725980c6b219_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十六条（节选）　县级以上人民政府根据乡村产业发展、乡镇和村公共设施、公益事业建设用地需求，可以按照国家规定在国土空间规划中预留建设用地机动指标。
可选行为记录
-/
def check_97e01ac587f5_46 : Rule :=
  ⟨"县级以上人民政府根据乡村产业发展、乡镇和村公共设施、公益事业建设用地需求，", "按照国家规定在国土空间规划中预留建设用地机动指标", .ordinary⟩
theorem rule_97e01ac587f5_46 (e : Evidence) :
    (review check_97e01ac587f5_46 e = success check_97e01ac587f5_46.mode ↔
      e.scope check_97e01ac587f5_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_97e01ac587f5_46 e = .yes ∧ e.actionRecord check_97e01ac587f5_46.action = .yes) ∧
    (review check_97e01ac587f5_46 e = .unused ↔
      e.scope check_97e01ac587f5_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_97e01ac587f5_46 e, unused_iff check_97e01ac587f5_46 e⟩
example : tests check_97e01ac587f5_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十八条（节选）　根据安排，省、设区的市、自治州的人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_934efe060df5_28 : Rule :=
  ⟨"根据安排，省、设区的市、自治州的人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_934efe060df5_28 (e : Evidence) :
    (review check_934efe060df5_28 e = success check_934efe060df5_28.mode ↔
      e.scope check_934efe060df5_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_934efe060df5_28 e = .yes ∧ e.actionRecord check_934efe060df5_28.action = .yes) ∧
    (review check_934efe060df5_28 e = .unused ↔
      e.scope check_934efe060df5_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_934efe060df5_28 e, unused_iff check_934efe060df5_28 e⟩
example : tests check_934efe060df5_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第十二条（节选）　各级残疾人联合会可以通过社会募集、个人捐助等多种渠道筹措资金，对残疾人康复服务项目进行补助。
可选行为记录
-/
def check_73df013f4bfe_12 : Rule :=
  ⟨"各级残疾人联合会", "通过社会募集、个人捐助等多种渠道筹措资金，对残疾人康复服务项目进行补助", .ordinary⟩
theorem rule_73df013f4bfe_12 (e : Evidence) :
    (review check_73df013f4bfe_12 e = success check_73df013f4bfe_12.mode ↔
      e.scope check_73df013f4bfe_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73df013f4bfe_12 e = .yes ∧ e.actionRecord check_73df013f4bfe_12.action = .yes) ∧
    (review check_73df013f4bfe_12 e = .unused ↔
      e.scope check_73df013f4bfe_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73df013f4bfe_12 e, unused_iff check_73df013f4bfe_12 e⟩
example : tests check_73df013f4bfe_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十二条（节选）　申请开采零星分散的矿产资源和只能用作普通建筑材料的砂、石、粘土的，地质矿产主管部门在划定矿区范围和审批颁发采矿许可证，可以根据不同矿种，减少申请资料，简化审批手续。
可选行为记录
-/
def check_06a1ef19c08b_32 : Rule :=
  ⟨"申请开采零星分散的矿产资源和只能用作普通建筑材料的砂、石、粘土的，地质矿产主管部门在划定矿区范围和审批颁发采矿许可证，", "根据不同矿种，减少申请资料，简化审批手续", .ordinary⟩
theorem rule_06a1ef19c08b_32 (e : Evidence) :
    (review check_06a1ef19c08b_32 e = success check_06a1ef19c08b_32.mode ↔
      e.scope check_06a1ef19c08b_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06a1ef19c08b_32 e = .yes ∧ e.actionRecord check_06a1ef19c08b_32.action = .yes) ∧
    (review check_06a1ef19c08b_32 e = .unused ↔
      e.scope check_06a1ef19c08b_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06a1ef19c08b_32 e, unused_iff check_06a1ef19c08b_32 e⟩
example : tests check_06a1ef19c08b_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十八条（节选）　科普论著、科普成果和科普奖励，可以作为晋升专业技术职称的依据。
可选行为记录
-/
def check_1c0ae4883950_28 : Rule :=
  ⟨"科普论著、科普成果和科普奖励，", "作为晋升专业技术职称的依据", .ordinary⟩
theorem rule_1c0ae4883950_28 (e : Evidence) :
    (review check_1c0ae4883950_28 e = success check_1c0ae4883950_28.mode ↔
      e.scope check_1c0ae4883950_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1c0ae4883950_28 e = .yes ∧ e.actionRecord check_1c0ae4883950_28.action = .yes) ∧
    (review check_1c0ae4883950_28 e = .unused ↔
      e.scope check_1c0ae4883950_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1c0ae4883950_28 e, unused_iff check_1c0ae4883950_28 e⟩
example : tests check_1c0ae4883950_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十九条（节选）　县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的代表性项目，可以认定代表性传承人并实行动态管理。
可选行为记录
-/
def check_5c83bb455641_29 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的代表性项目，", "认定代表性传承人并实行动态管理", .ordinary⟩
theorem rule_5c83bb455641_29 (e : Evidence) :
    (review check_5c83bb455641_29 e = success check_5c83bb455641_29.mode ↔
      e.scope check_5c83bb455641_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c83bb455641_29 e = .yes ∧ e.actionRecord check_5c83bb455641_29.action = .yes) ∧
    (review check_5c83bb455641_29 e = .unused ↔
      e.scope check_5c83bb455641_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c83bb455641_29 e, unused_iff check_5c83bb455641_29 e⟩
example : tests check_5c83bb455641_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三十一条（节选）　本省行政区域内传承实绩突出，并且在全省享有较高知名度的传承人，经代表性项目所在地项目保护单位及文化和旅游主管部门同意，可以跨地域申报代表性传承人。
可选行为记录
-/
def check_5c83bb455641_31 : Rule :=
  ⟨"本省行政区域内传承实绩突出，并且在全省享有较高知名度的传承人，经代表性项目所在地项目保护单位及文化和旅游主管部门同意，", "跨地域申报代表性传承人", .ordinary⟩
theorem rule_5c83bb455641_31 (e : Evidence) :
    (review check_5c83bb455641_31 e = success check_5c83bb455641_31.mode ↔
      e.scope check_5c83bb455641_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c83bb455641_31 e = .yes ∧ e.actionRecord check_5c83bb455641_31.action = .yes) ∧
    (review check_5c83bb455641_31 e = .unused ↔
      e.scope check_5c83bb455641_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c83bb455641_31 e, unused_iff check_5c83bb455641_31 e⟩
example : tests check_5c83bb455641_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
