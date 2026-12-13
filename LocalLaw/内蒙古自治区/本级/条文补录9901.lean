import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第五十条（节选）　高等学校、科研院所等事业单位的专业技术人员通过挂职、兼职或者在职创办企业等方式创新创业，取得的突出创新业绩可以作为专业技术人员职称评审、岗位聘用、考核的重要依据。
可选行为记录
-/
def check_1ae0a7d47f2d_50 : Rule :=
  ⟨"高等学校、科研院所等事业单位的专业技术人员通过挂职、兼职或者在职创办企业等方式创新创业，取得的突出创新业绩", "作为专业技术人员职称评审、岗位聘用、考核的重要依据", .ordinary⟩
theorem rule_1ae0a7d47f2d_50 (e : Evidence) :
    (review check_1ae0a7d47f2d_50 e = success check_1ae0a7d47f2d_50.mode ↔
      e.scope check_1ae0a7d47f2d_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ae0a7d47f2d_50 e = .yes ∧ e.actionRecord check_1ae0a7d47f2d_50.action = .yes) ∧
    (review check_1ae0a7d47f2d_50 e = .unused ↔
      e.scope check_1ae0a7d47f2d_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ae0a7d47f2d_50 e, unused_iff check_1ae0a7d47f2d_50 e⟩
example : tests check_1ae0a7d47f2d_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十三条（节选）　根据需要，也可以召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论。
可选行为记录
-/
def check_da16ed88b4cb_33 : Rule :=
  ⟨"根据需要，也", "召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论", .ordinary⟩
theorem rule_da16ed88b4cb_33 (e : Evidence) :
    (review check_da16ed88b4cb_33 e = success check_da16ed88b4cb_33.mode ↔
      e.scope check_da16ed88b4cb_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da16ed88b4cb_33 e = .yes ∧ e.actionRecord check_da16ed88b4cb_33.action = .yes) ∧
    (review check_da16ed88b4cb_33 e = .unused ↔
      e.scope check_da16ed88b4cb_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da16ed88b4cb_33 e, unused_iff check_da16ed88b4cb_33 e⟩
example : tests check_da16ed88b4cb_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第二十三条（节选）　常务委员会根据自治区人民检察院检察长的建议，可以撤换下级人民检察院检察长、副检察长和检察委员会委员。
可选行为记录
-/
def check_297a9f0ac344_23 : Rule :=
  ⟨"常务委员会根据自治区人民检察院检察长的建议，", "撤换下级人民检察院检察长、副检察长和检察委员会委员", .ordinary⟩
theorem rule_297a9f0ac344_23 (e : Evidence) :
    (review check_297a9f0ac344_23 e = success check_297a9f0ac344_23.mode ↔
      e.scope check_297a9f0ac344_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_297a9f0ac344_23 e = .yes ∧ e.actionRecord check_297a9f0ac344_23.action = .yes) ∧
    (review check_297a9f0ac344_23 e = .unused ↔
      e.scope check_297a9f0ac344_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_297a9f0ac344_23 e, unused_iff check_297a9f0ac344_23 e⟩
example : tests check_297a9f0ac344_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第四十一条（节选）　常务委员会表决任免案，采用无记名方式逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_b034799a37f9_41 : Rule :=
  ⟨"常务委员会表决任免案，采用无记名方式逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_b034799a37f9_41 (e : Evidence) :
    (review check_b034799a37f9_41 e = success check_b034799a37f9_41.mode ↔
      e.scope check_b034799a37f9_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b034799a37f9_41 e = .yes ∧ e.actionRecord check_b034799a37f9_41.action = .yes) ∧
    (review check_b034799a37f9_41 e = .unused ↔
      e.scope check_b034799a37f9_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b034799a37f9_41 e, unused_iff check_b034799a37f9_41 e⟩
example : tests check_b034799a37f9_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十一条（节选）　自治区人民代表大会常务委员会主任会议根据代表提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定。
可选行为记录
-/
def check_f3c0ede61e6b_11 : Rule :=
  ⟨"自治区人民代表大会常务委员会主任会议根据代表提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定", .ordinary⟩
theorem rule_f3c0ede61e6b_11 (e : Evidence) :
    (review check_f3c0ede61e6b_11 e = success check_f3c0ede61e6b_11.mode ↔
      e.scope check_f3c0ede61e6b_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f3c0ede61e6b_11 e = .yes ∧ e.actionRecord check_f3c0ede61e6b_11.action = .yes) ∧
    (review check_f3c0ede61e6b_11 e = .unused ↔
      e.scope check_f3c0ede61e6b_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f3c0ede61e6b_11 e, unused_iff check_f3c0ede61e6b_11 e⟩
example : tests check_f3c0ede61e6b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十三条（节选）　会议举行前可以组织代表研读讨论地方性法规草案。
可选行为记录
-/
def check_f3c0ede61e6b_13 : Rule :=
  ⟨"会议举行前", "组织代表研读讨论地方性法规草案", .ordinary⟩
theorem rule_f3c0ede61e6b_13 (e : Evidence) :
    (review check_f3c0ede61e6b_13 e = success check_f3c0ede61e6b_13.mode ↔
      e.scope check_f3c0ede61e6b_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f3c0ede61e6b_13 e = .yes ∧ e.actionRecord check_f3c0ede61e6b_13.action = .yes) ∧
    (review check_f3c0ede61e6b_13 e = .unused ↔
      e.scope check_f3c0ede61e6b_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f3c0ede61e6b_13 e, unused_iff check_f3c0ede61e6b_13 e⟩
example : tests check_f3c0ede61e6b_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十四条（节选）　代表团根据便于议事的原则，可以分设若干代表小组，代表小组会议推选小组召集人。
可选行为记录
-/
def check_f3c0ede61e6b_14 : Rule :=
  ⟨"代表团根据便于议事的原则，", "分设若干代表小组，代表小组会议推选小组召集人", .ordinary⟩
theorem rule_f3c0ede61e6b_14 (e : Evidence) :
    (review check_f3c0ede61e6b_14 e = success check_f3c0ede61e6b_14.mode ↔
      e.scope check_f3c0ede61e6b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f3c0ede61e6b_14 e = .yes ∧ e.actionRecord check_f3c0ede61e6b_14.action = .yes) ∧
    (review check_f3c0ede61e6b_14 e = .unused ↔
      e.scope check_f3c0ede61e6b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f3c0ede61e6b_14 e, unused_iff check_f3c0ede61e6b_14 e⟩
example : tests check_f3c0ede61e6b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十七条（节选）　自治区人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_f3c0ede61e6b_67 : Rule :=
  ⟨"自治区人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_f3c0ede61e6b_67 (e : Evidence) :
    (review check_f3c0ede61e6b_67 e = success check_f3c0ede61e6b_67.mode ↔
      e.scope check_f3c0ede61e6b_67.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f3c0ede61e6b_67 e = .yes ∧ e.actionRecord check_f3c0ede61e6b_67.action = .yes) ∧
    (review check_f3c0ede61e6b_67 e = .unused ↔
      e.scope check_f3c0ede61e6b_67.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f3c0ede61e6b_67 e, unused_iff check_f3c0ede61e6b_67 e⟩
example : tests check_f3c0ede61e6b_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十三条（节选）　工会和企业代表组织可以从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为企业方或者职工方提供法律法规和政策咨询，接受委托代表一方向另一方提出协商要求，参与工资集体协商和工资集体合同履约情况的监督检查。
可选行为记录
-/
def check_4a1dbb6d9782_13 : Rule :=
  ⟨"工会和企业代表组织", "从熟悉劳动工资、经济、法律、财务等工作的人员中聘任工资集体协商指导员，为企业方或者职工方提供法律法规和政策咨询，接受委托代表一方向另一方提出协商要求，参与工资集体协商和工资集体合同履约情况的监督检查", .ordinary⟩
theorem rule_4a1dbb6d9782_13 (e : Evidence) :
    (review check_4a1dbb6d9782_13 e = success check_4a1dbb6d9782_13.mode ↔
      e.scope check_4a1dbb6d9782_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4a1dbb6d9782_13 e = .yes ∧ e.actionRecord check_4a1dbb6d9782_13.action = .yes) ∧
    (review check_4a1dbb6d9782_13 e = .unused ↔
      e.scope check_4a1dbb6d9782_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4a1dbb6d9782_13 e, unused_iff check_4a1dbb6d9782_13 e⟩
example : tests check_4a1dbb6d9782_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第三十四条（节选）　对科技人员开展技术开发、技术咨询、技术服务等活动给予的奖励，可以按照第三十二条执行。
可选行为记录
-/
def check_f430d07044b0_34 : Rule :=
  ⟨"对科技人员开展技术开发、技术咨询、技术服务等活动给予的奖励，", "按照第三十二条执行", .ordinary⟩
theorem rule_f430d07044b0_34 (e : Evidence) :
    (review check_f430d07044b0_34 e = success check_f430d07044b0_34.mode ↔
      e.scope check_f430d07044b0_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f430d07044b0_34 e = .yes ∧ e.actionRecord check_f430d07044b0_34.action = .yes) ∧
    (review check_f430d07044b0_34 e = .unused ↔
      e.scope check_f430d07044b0_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f430d07044b0_34 e, unused_iff check_f430d07044b0_34 e⟩
example : tests check_f430d07044b0_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十九条（节选）　散居的少数民族应选当地人民代表大会代表，每一代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_7af522fa468a_19 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会代表，每一代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_7af522fa468a_19 (e : Evidence) :
    (review check_7af522fa468a_19 e = success check_7af522fa468a_19.mode ↔
      e.scope check_7af522fa468a_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7af522fa468a_19 e = .yes ∧ e.actionRecord check_7af522fa468a_19.action = .yes) ∧
    (review check_7af522fa468a_19 e = .unused ↔
      e.scope check_7af522fa468a_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7af522fa468a_19 e, unused_iff check_7af522fa468a_19 e⟩
example : tests check_7af522fa468a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
