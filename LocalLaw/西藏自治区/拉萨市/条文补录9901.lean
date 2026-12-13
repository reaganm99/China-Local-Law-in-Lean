import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十九条（节选）　代表也可以约定时间，随时来访。
可选行为记录
-/
def check_fc288d91b5cd_49 : Rule :=
  ⟨"代表也", "约定时间，随时来访", .ordinary⟩
theorem rule_fc288d91b5cd_49 (e : Evidence) :
    (review check_fc288d91b5cd_49 e = success check_fc288d91b5cd_49.mode ↔
      e.scope check_fc288d91b5cd_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fc288d91b5cd_49 e = .yes ∧ e.actionRecord check_fc288d91b5cd_49.action = .yes) ∧
    (review check_fc288d91b5cd_49 e = .unused ↔
      e.scope check_fc288d91b5cd_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fc288d91b5cd_49 e, unused_iff check_fc288d91b5cd_49 e⟩
example : tests check_fc288d91b5cd_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十七条（节选）　提议案机关的负责人或者提议案人可以在常务委员会全体会议、分组会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_53f650789672_17 : Rule :=
  ⟨"提议案机关的负责人或者提议案人", "在常务委员会全体会议、分组会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_53f650789672_17 (e : Evidence) :
    (review check_53f650789672_17 e = success check_53f650789672_17.mode ↔
      e.scope check_53f650789672_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53f650789672_17 e = .yes ∧ e.actionRecord check_53f650789672_17.action = .yes) ∧
    (review check_53f650789672_17 e = .unused ↔
      e.scope check_53f650789672_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53f650789672_17 e, unused_iff check_53f650789672_17 e⟩
example : tests check_53f650789672_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十三条（节选）　市人民政府向常务委员会作专项工作报告，由市长或者副市长到会报告，也可以委托有关部门或者单位主要负责人到会报告。
可选委托记录
-/
def check_53f650789672_23 : Rule :=
  ⟨"市人民政府向常务委员会作专项工作报告，由市长或者副市长到会报告，也", "委托有关部门或者单位主要负责人到会报告", .delegate⟩
theorem rule_53f650789672_23 (e : Evidence) :
    (review check_53f650789672_23 e = success check_53f650789672_23.mode ↔
      e.scope check_53f650789672_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53f650789672_23 e = .yes ∧ e.actionRecord check_53f650789672_23.action = .yes) ∧
    (review check_53f650789672_23 e = .unused ↔
      e.scope check_53f650789672_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53f650789672_23 e, unused_iff check_53f650789672_23 e⟩
example : tests check_53f650789672_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十一条（节选）　常务委员会表决任免案，一般应逐人表决，也可以合并表决。
可选行为记录
-/
def check_53f650789672_41 : Rule :=
  ⟨"常务委员会表决任免案，一般应逐人表决，也", "合并表决", .ordinary⟩
theorem rule_53f650789672_41 (e : Evidence) :
    (review check_53f650789672_41 e = success check_53f650789672_41.mode ↔
      e.scope check_53f650789672_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53f650789672_41 e = .yes ∧ e.actionRecord check_53f650789672_41.action = .yes) ∧
    (review check_53f650789672_41 e = .unused ↔
      e.scope check_53f650789672_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53f650789672_41 e, unused_iff check_53f650789672_41 e⟩
example : tests check_53f650789672_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及会议的其他事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_ebd26707a46a_13 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及会议的其他事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_ebd26707a46a_13 (e : Evidence) :
    (review check_ebd26707a46a_13 e = success check_ebd26707a46a_13.mode ↔
      e.scope check_ebd26707a46a_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ebd26707a46a_13 e = .yes ∧ e.actionRecord check_ebd26707a46a_13.action = .yes) ∧
    (review check_ebd26707a46a_13 e = .unused ↔
      e.scope check_ebd26707a46a_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ebd26707a46a_13 e, unused_iff check_ebd26707a46a_13 e⟩
example : tests check_ebd26707a46a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十一条（节选）　秘书处可以下设若干工作组。
可选行为记录
-/
def check_ebd26707a46a_21 : Rule :=
  ⟨"秘书处", "下设若干工作组", .ordinary⟩
theorem rule_ebd26707a46a_21 (e : Evidence) :
    (review check_ebd26707a46a_21 e = success check_ebd26707a46a_21.mode ↔
      e.scope check_ebd26707a46a_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ebd26707a46a_21 e = .yes ∧ e.actionRecord check_ebd26707a46a_21.action = .yes) ∧
    (review check_ebd26707a46a_21 e = .unused ↔
      e.scope check_ebd26707a46a_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ebd26707a46a_21 e, unused_iff check_ebd26707a46a_21 e⟩
example : tests check_ebd26707a46a_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十七条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_ebd26707a46a_47 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_ebd26707a46a_47 (e : Evidence) :
    (review check_ebd26707a46a_47 e = success check_ebd26707a46a_47.mode ↔
      e.scope check_ebd26707a46a_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ebd26707a46a_47 e = .yes ∧ e.actionRecord check_ebd26707a46a_47.action = .yes) ∧
    (review check_ebd26707a46a_47 e = .unused ↔
      e.scope check_ebd26707a46a_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ebd26707a46a_47 e, unused_iff check_ebd26707a46a_47 e⟩
example : tests check_ebd26707a46a_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十二条（节选）　鼓励古村落内的历史建筑、房屋的集体土地使用权可以通过保留集体建设用地性质的方式流转，或者将集体土地征收为国有后依法出让，土地出让收益专项用于古村落的保护。
可选行为记录
-/
def check_726544264685_22 : Rule :=
  ⟨"鼓励古村落内的历史建筑、房屋的集体土地使用权", "通过保留集体建设用地性质的方式流转，或者将集体土地征收为国有后依法出让，土地出让收益专项用于古村落的保护", .ordinary⟩
theorem rule_726544264685_22 (e : Evidence) :
    (review check_726544264685_22 e = success check_726544264685_22.mode ↔
      e.scope check_726544264685_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_726544264685_22 e = .yes ∧ e.actionRecord check_726544264685_22.action = .yes) ∧
    (review check_726544264685_22 e = .unused ↔
      e.scope check_726544264685_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_726544264685_22 e, unused_iff check_726544264685_22 e⟩
example : tests check_726544264685_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
