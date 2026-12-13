import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第五条（节选）　主席团常务主席、民族乡常务副主席，由主席团在主席团成员中提名，也可以由代表十人以上联合在主席团成员中提名，提交本级人民代表大会选举产生。
可选行为记录
-/
def check_d5ca48b12460_5 : Rule :=
  ⟨"主席团常务主席、民族乡常务副主席，由主席团在主席团成员中提名，也", "由代表十人以上联合在主席团成员中提名，提交本级人民代表大会选举产生", .ordinary⟩
theorem rule_d5ca48b12460_5 (e : Evidence) :
    (review check_d5ca48b12460_5 e = success check_d5ca48b12460_5.mode ↔
      e.scope check_d5ca48b12460_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d5ca48b12460_5 e = .yes ∧ e.actionRecord check_d5ca48b12460_5.action = .yes) ∧
    (review check_d5ca48b12460_5 e = .unused ↔
      e.scope check_d5ca48b12460_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d5ca48b12460_5 e, unused_iff check_d5ca48b12460_5 e⟩
example : tests check_d5ca48b12460_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十七条（节选）　人事行政部门所属的人才服务机构可以在规定的范围内接受用人单位或者个人的委托，开展人才档案管理等人事代理服务。
可选行为记录
-/
def check_f96a3e24ac96_27 : Rule :=
  ⟨"人事行政部门所属的人才服务机构", "在规定的范围内接受用人单位或者个人的委托，开展人才档案管理等人事代理服务", .ordinary⟩
theorem rule_f96a3e24ac96_27 (e : Evidence) :
    (review check_f96a3e24ac96_27 e = success check_f96a3e24ac96_27.mode ↔
      e.scope check_f96a3e24ac96_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f96a3e24ac96_27 e = .yes ∧ e.actionRecord check_f96a3e24ac96_27.action = .yes) ∧
    (review check_f96a3e24ac96_27 e = .unused ↔
      e.scope check_f96a3e24ac96_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f96a3e24ac96_27 e, unused_iff check_f96a3e24ac96_27 e⟩
example : tests check_f96a3e24ac96_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十三条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议对地方性法规案中的重要问题进行审议。
可选行为记录
-/
def check_97c3cc85b930_33 : Rule :=
  ⟨"常务委员会审议地方性法规案时，根据需要，", "召开联组会议对地方性法规案中的重要问题进行审议", .ordinary⟩
theorem rule_97c3cc85b930_33 (e : Evidence) :
    (review check_97c3cc85b930_33 e = success check_97c3cc85b930_33.mode ↔
      e.scope check_97c3cc85b930_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_97c3cc85b930_33 e = .yes ∧ e.actionRecord check_97c3cc85b930_33.action = .yes) ∧
    (review check_97c3cc85b930_33 e = .unused ↔
      e.scope check_97c3cc85b930_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_97c3cc85b930_33 e, unused_iff check_97c3cc85b930_33 e⟩
example : tests check_97c3cc85b930_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十八条（节选）　受主任会议委托，常务委员会有关机构可以代拟议案草案，并向常务委员会会议作说明。
可选行为记录
-/
def check_3160e2171dd0_18 : Rule :=
  ⟨"受主任会议委托，常务委员会有关机构", "代拟议案草案，并向常务委员会会议作说明", .ordinary⟩
theorem rule_3160e2171dd0_18 (e : Evidence) :
    (review check_3160e2171dd0_18 e = success check_3160e2171dd0_18.mode ↔
      e.scope check_3160e2171dd0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3160e2171dd0_18 e = .yes ∧ e.actionRecord check_3160e2171dd0_18.action = .yes) ∧
    (review check_3160e2171dd0_18 e = .unused ↔
      e.scope check_3160e2171dd0_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3160e2171dd0_18 e, unused_iff check_3160e2171dd0_18 e⟩
example : tests check_3160e2171dd0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十六条（节选）　列入常务委员会会议议程需要表决的议案，在审议中有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交有关专门委员会或者常务委员会有关机构进一步研究后向主任会议报告。
暂缓表决记录
-/
def check_3160e2171dd0_26 : Rule :=
  ⟨"列入常务委员会会议议程需要表决的议案，在审议中有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，", "暂不付表决，交有关专门委员会或者常务委员会有关机构进一步研究后向主任会议报告", .deferVote⟩
theorem rule_3160e2171dd0_26 (e : Evidence) :
    (review check_3160e2171dd0_26 e = success check_3160e2171dd0_26.mode ↔
      e.scope check_3160e2171dd0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3160e2171dd0_26 e = .yes ∧ e.actionRecord check_3160e2171dd0_26.action = .yes) ∧
    (review check_3160e2171dd0_26 e = .unused ↔
      e.scope check_3160e2171dd0_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3160e2171dd0_26 e, unused_iff check_3160e2171dd0_26 e⟩
example : tests check_3160e2171dd0_26 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十八条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_3160e2171dd0_28 : Rule :=
  ⟨"常务委员会认为必要时，", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_3160e2171dd0_28 (e : Evidence) :
    (review check_3160e2171dd0_28 e = success check_3160e2171dd0_28.mode ↔
      e.scope check_3160e2171dd0_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3160e2171dd0_28 e = .yes ∧ e.actionRecord check_3160e2171dd0_28.action = .yes) ∧
    (review check_3160e2171dd0_28 e = .unused ↔
      e.scope check_3160e2171dd0_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3160e2171dd0_28 e, unused_iff check_3160e2171dd0_28 e⟩
example : tests check_3160e2171dd0_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十四条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_3160e2171dd0_34 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_3160e2171dd0_34 (e : Evidence) :
    (review check_3160e2171dd0_34 e = success check_3160e2171dd0_34.mode ↔
      e.scope check_3160e2171dd0_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3160e2171dd0_34 e = .yes ∧ e.actionRecord check_3160e2171dd0_34.action = .yes) ∧
    (review check_3160e2171dd0_34 e = .unused ↔
      e.scope check_3160e2171dd0_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3160e2171dd0_34 e, unused_iff check_3160e2171dd0_34 e⟩
example : tests check_3160e2171dd0_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十三条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_3160e2171dd0_43 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_3160e2171dd0_43 (e : Evidence) :
    (review check_3160e2171dd0_43 e = success check_3160e2171dd0_43.mode ↔
      e.scope check_3160e2171dd0_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3160e2171dd0_43 e = .yes ∧ e.actionRecord check_3160e2171dd0_43.action = .yes) ∧
    (review check_3160e2171dd0_43 e = .unused ↔
      e.scope check_3160e2171dd0_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3160e2171dd0_43 e, unused_iff check_3160e2171dd0_43 e⟩
example : tests check_3160e2171dd0_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十三条（节选）　代表团根据需要可以分设若干代表小组，代表小组会议推选小组召集人。
可选行为记录
-/
def check_b8a7c30951b7_13 : Rule :=
  ⟨"代表团根据需要", "分设若干代表小组，代表小组会议推选小组召集人", .ordinary⟩
theorem rule_b8a7c30951b7_13 (e : Evidence) :
    (review check_b8a7c30951b7_13 e = success check_b8a7c30951b7_13.mode ↔
      e.scope check_b8a7c30951b7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8a7c30951b7_13 e = .yes ∧ e.actionRecord check_b8a7c30951b7_13.action = .yes) ∧
    (review check_b8a7c30951b7_13 e = .unused ↔
      e.scope check_b8a7c30951b7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8a7c30951b7_13 e, unused_iff check_b8a7c30951b7_13 e⟩
example : tests check_b8a7c30951b7_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十六条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_b8a7c30951b7_66 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_b8a7c30951b7_66 (e : Evidence) :
    (review check_b8a7c30951b7_66 e = success check_b8a7c30951b7_66.mode ↔
      e.scope check_b8a7c30951b7_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8a7c30951b7_66 e = .yes ∧ e.actionRecord check_b8a7c30951b7_66.action = .yes) ∧
    (review check_b8a7c30951b7_66 e = .unused ↔
      e.scope check_b8a7c30951b7_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8a7c30951b7_66 e, unused_iff check_b8a7c30951b7_66 e⟩
example : tests check_b8a7c30951b7_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十条（节选）　代表在大会全体会议上发言，每人可以发言两次，第一次不超过10分钟，第二次不超过5分钟。
可选行为记录
-/
def check_b8a7c30951b7_70 : Rule :=
  ⟨"代表在大会全体会议上发言，每人", "发言两次，第一次不超过10分钟，第二次不超过5分钟", .ordinary⟩
theorem rule_b8a7c30951b7_70 (e : Evidence) :
    (review check_b8a7c30951b7_70 e = success check_b8a7c30951b7_70.mode ↔
      e.scope check_b8a7c30951b7_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8a7c30951b7_70 e = .yes ∧ e.actionRecord check_b8a7c30951b7_70.action = .yes) ∧
    (review check_b8a7c30951b7_70 e = .unused ↔
      e.scope check_b8a7c30951b7_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8a7c30951b7_70 e, unused_iff check_b8a7c30951b7_70 e⟩
example : tests check_b8a7c30951b7_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十条（节选）　企业工会会员代表大会的代表由企业工会会员民主选举产生，实行常任制，任期与企业工会本届工会委员会的任期相同，可以连选连任。
可选行为记录
-/
def check_7f8c9d6542a0_10 : Rule :=
  ⟨"企业工会会员代表大会的代表由企业工会会员民主选举产生，实行常任制，任期与企业工会本届工会委员会的任期相同，", "连选连任", .ordinary⟩
theorem rule_7f8c9d6542a0_10 (e : Evidence) :
    (review check_7f8c9d6542a0_10 e = success check_7f8c9d6542a0_10.mode ↔
      e.scope check_7f8c9d6542a0_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f8c9d6542a0_10 e = .yes ∧ e.actionRecord check_7f8c9d6542a0_10.action = .yes) ∧
    (review check_7f8c9d6542a0_10 e = .unused ↔
      e.scope check_7f8c9d6542a0_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f8c9d6542a0_10 e, unused_iff check_7f8c9d6542a0_10 e⟩
example : tests check_7f8c9d6542a0_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十九条（节选）　县级以下区域内，同行业或者小型企业集中的地区、经济开发区，可以由行业工会或者区域性工会联合会代表职工与同级企业代表或者企业代表组织进行平等协商，签订行业性或者区域性集体合同和专项集体合同。
可选行为记录
-/
def check_7f8c9d6542a0_19 : Rule :=
  ⟨"县级以下区域内，同行业或者小型企业集中的地区、经济开发区，", "由行业工会或者区域性工会联合会代表职工与同级企业代表或者企业代表组织进行平等协商，签订行业性或者区域性集体合同和专项集体合同", .ordinary⟩
theorem rule_7f8c9d6542a0_19 (e : Evidence) :
    (review check_7f8c9d6542a0_19 e = success check_7f8c9d6542a0_19.mode ↔
      e.scope check_7f8c9d6542a0_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f8c9d6542a0_19 e = .yes ∧ e.actionRecord check_7f8c9d6542a0_19.action = .yes) ∧
    (review check_7f8c9d6542a0_19 e = .unused ↔
      e.scope check_7f8c9d6542a0_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f8c9d6542a0_19 e, unused_iff check_7f8c9d6542a0_19 e⟩
example : tests check_7f8c9d6542a0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十九条（节选）　在中小企业或者同行业集中的县级以下区域内，可以就本区域、本行业企业职工工资水平、劳动定额标准、工资支付办法等工资相关事项开展区域性、行业性工资集体协商。
可选行为记录
-/
def check_0cffaca70271_29 : Rule :=
  ⟨"在中小企业或者同行业集中的县级以下区域内，", "就本区域、本行业企业职工工资水平、劳动定额标准、工资支付办法等工资相关事项开展区域性、行业性工资集体协商", .ordinary⟩
theorem rule_0cffaca70271_29 (e : Evidence) :
    (review check_0cffaca70271_29 e = success check_0cffaca70271_29.mode ↔
      e.scope check_0cffaca70271_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0cffaca70271_29 e = .yes ∧ e.actionRecord check_0cffaca70271_29.action = .yes) ∧
    (review check_0cffaca70271_29 e = .unused ↔
      e.scope check_0cffaca70271_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0cffaca70271_29 e, unused_iff check_0cffaca70271_29 e⟩
example : tests check_0cffaca70271_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第四十二条（节选）　基层综合性文化服务中心可以通过委托运营整体场馆或者部分项目、培养积极分子、聘用兼职队伍、跨区域跨村寨灵活调配人员等措施，提高运营效率和服务水平。
可选行为记录
-/
def check_e2cb45fe740c_42 : Rule :=
  ⟨"基层综合性文化服务中心", "通过委托运营整体场馆或者部分项目、培养积极分子、聘用兼职队伍、跨区域跨村寨灵活调配人员等措施，提高运营效率和服务水平", .ordinary⟩
theorem rule_e2cb45fe740c_42 (e : Evidence) :
    (review check_e2cb45fe740c_42 e = success check_e2cb45fe740c_42.mode ↔
      e.scope check_e2cb45fe740c_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2cb45fe740c_42 e = .yes ∧ e.actionRecord check_e2cb45fe740c_42.action = .yes) ∧
    (review check_e2cb45fe740c_42 e = .unused ↔
      e.scope check_e2cb45fe740c_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2cb45fe740c_42 e, unused_iff check_e2cb45fe740c_42 e⟩
example : tests check_e2cb45fe740c_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十三条（节选）　当年未完工项目的建设资金以及结余的养护和管理资金，按照规定程序批准后可以结转下一年度使用。
可选行为记录
-/
def check_d68e3d3cfcfe_33 : Rule :=
  ⟨"当年未完工项目的建设资金以及结余的养护和管理资金，按照规定程序批准后", "结转下一年度使用", .ordinary⟩
theorem rule_d68e3d3cfcfe_33 (e : Evidence) :
    (review check_d68e3d3cfcfe_33 e = success check_d68e3d3cfcfe_33.mode ↔
      e.scope check_d68e3d3cfcfe_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d68e3d3cfcfe_33 e = .yes ∧ e.actionRecord check_d68e3d3cfcfe_33.action = .yes) ∧
    (review check_d68e3d3cfcfe_33 e = .unused ↔
      e.scope check_d68e3d3cfcfe_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d68e3d3cfcfe_33 e, unused_iff check_d68e3d3cfcfe_33 e⟩
example : tests check_d68e3d3cfcfe_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十一条（节选）　县级选举委员会根据需要可以按照乡级行政辖区、城市街道办事处辖区和企业事业单位设立选举工作领导小组，作为派出机构，负责所属选区的选举工作。
可选行为记录
-/
def check_dbd3652ddcc7_11 : Rule :=
  ⟨"县级选举委员会根据需要", "按照乡级行政辖区、城市街道办事处辖区和企业事业单位设立选举工作领导小组，作为派出机构，负责所属选区的选举工作", .ordinary⟩
theorem rule_dbd3652ddcc7_11 (e : Evidence) :
    (review check_dbd3652ddcc7_11 e = success check_dbd3652ddcc7_11.mode ↔
      e.scope check_dbd3652ddcc7_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dbd3652ddcc7_11 e = .yes ∧ e.actionRecord check_dbd3652ddcc7_11.action = .yes) ∧
    (review check_dbd3652ddcc7_11 e = .unused ↔
      e.scope check_dbd3652ddcc7_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dbd3652ddcc7_11 e, unused_iff check_dbd3652ddcc7_11 e⟩
example : tests check_dbd3652ddcc7_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十条（节选）　散居的少数民族，每一代表所代表的人口数可以少于当地每一代表所代表的人口数。
可选行为记录
-/
def check_dbd3652ddcc7_20 : Rule :=
  ⟨"散居的少数民族，每一代表所代表的人口数", "少于当地每一代表所代表的人口数", .ordinary⟩
theorem rule_dbd3652ddcc7_20 (e : Evidence) :
    (review check_dbd3652ddcc7_20 e = success check_dbd3652ddcc7_20.mode ↔
      e.scope check_dbd3652ddcc7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dbd3652ddcc7_20 e = .yes ∧ e.actionRecord check_dbd3652ddcc7_20.action = .yes) ∧
    (review check_dbd3652ddcc7_20 e = .unused ↔
      e.scope check_dbd3652ddcc7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dbd3652ddcc7_20 e, unused_iff check_dbd3652ddcc7_20 e⟩
example : tests check_dbd3652ddcc7_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十一条（节选）　对聚居境内人口特少的少数民族代表的选举，可以将该少数民族聚居的地方单独划为一个选区，选举1名代表。
可选行为记录
-/
def check_dbd3652ddcc7_21 : Rule :=
  ⟨"对聚居境内人口特少的少数民族代表的选举，", "将该少数民族聚居的地方单独划为一个选区，选举1名代表", .ordinary⟩
theorem rule_dbd3652ddcc7_21 (e : Evidence) :
    (review check_dbd3652ddcc7_21 e = success check_dbd3652ddcc7_21.mode ↔
      e.scope check_dbd3652ddcc7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dbd3652ddcc7_21 e = .yes ∧ e.actionRecord check_dbd3652ddcc7_21.action = .yes) ∧
    (review check_dbd3652ddcc7_21 e = .unused ↔
      e.scope check_dbd3652ddcc7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dbd3652ddcc7_21 e, unused_iff check_dbd3652ddcc7_21 e⟩
example : tests check_dbd3652ddcc7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十八条（节选）　推荐代表候选人的政党、人民团体和选民可以在选民小组会议上介绍所推荐的代表候选人的情况。
可选行为记录
-/
def check_dbd3652ddcc7_38 : Rule :=
  ⟨"推荐代表候选人的政党、人民团体和选民", "在选民小组会议上介绍所推荐的代表候选人的情况", .ordinary⟩
theorem rule_dbd3652ddcc7_38 (e : Evidence) :
    (review check_dbd3652ddcc7_38 e = success check_dbd3652ddcc7_38.mode ↔
      e.scope check_dbd3652ddcc7_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dbd3652ddcc7_38 e = .yes ∧ e.actionRecord check_dbd3652ddcc7_38.action = .yes) ∧
    (review check_dbd3652ddcc7_38 e = .unused ↔
      e.scope check_dbd3652ddcc7_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dbd3652ddcc7_38 e, unused_iff check_dbd3652ddcc7_38 e⟩
example : tests check_dbd3652ddcc7_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十一条（节选）　人大街道工委可以按照就近就便的原则，根据地域、领域等将街道辖区内的各级人大代表编入人大代表小组，组织开展活动。
可选行为记录
-/
def check_e59ace26e153_11 : Rule :=
  ⟨"人大街道工委", "按照就近就便的原则，根据地域、领域等将街道辖区内的各级人大代表编入人大代表小组，组织开展活动", .ordinary⟩
theorem rule_e59ace26e153_11 (e : Evidence) :
    (review check_e59ace26e153_11 e = success check_e59ace26e153_11.mode ↔
      e.scope check_e59ace26e153_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e59ace26e153_11 e = .yes ∧ e.actionRecord check_e59ace26e153_11.action = .yes) ∧
    (review check_e59ace26e153_11 e = .unused ↔
      e.scope check_e59ace26e153_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e59ace26e153_11 e, unused_iff check_e59ace26e153_11 e⟩
example : tests check_e59ace26e153_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第七条（节选）　主体功能区规划的规划期一般为10年，可以展望到10年以上。
可选行为记录
-/
def check_d41f376829e3_7 : Rule :=
  ⟨"主体功能区规划的规划期一般为10年，", "展望到10年以上", .ordinary⟩
theorem rule_d41f376829e3_7 (e : Evidence) :
    (review check_d41f376829e3_7 e = success check_d41f376829e3_7.mode ↔
      e.scope check_d41f376829e3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d41f376829e3_7 e = .yes ∧ e.actionRecord check_d41f376829e3_7.action = .yes) ∧
    (review check_d41f376829e3_7 e = .unused ↔
      e.scope check_d41f376829e3_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d41f376829e3_7 e, unused_iff check_d41f376829e3_7 e⟩
example : tests check_d41f376829e3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十七条（节选）　公民姓名中的姓可以保留和使用异体字，名提倡使用规范汉字。
可选行为记录
-/
def check_9425964b76fa_17 : Rule :=
  ⟨"公民姓名中的姓", "保留和使用异体字，名提倡使用规范汉字", .ordinary⟩
theorem rule_9425964b76fa_17 (e : Evidence) :
    (review check_9425964b76fa_17 e = success check_9425964b76fa_17.mode ↔
      e.scope check_9425964b76fa_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9425964b76fa_17 e = .yes ∧ e.actionRecord check_9425964b76fa_17.action = .yes) ∧
    (review check_9425964b76fa_17 e = .unused ↔
      e.scope check_9425964b76fa_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9425964b76fa_17 e, unused_iff check_9425964b76fa_17 e⟩
example : tests check_9425964b76fa_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十八条（节选）　县级以上人民政府负责地方志工作的机构可以采取购买服务、项目合作等方式，委托或者联合高等学校、科研机构等专业机构以及个人，承担地方志编纂、地方志信息化、方志馆建设和运行维护、地方志资源开发利用、地情调查研究等工作。
可选行为记录
-/
def check_d100e2576239_18 : Rule :=
  ⟨"县级以上人民政府负责地方志工作的机构", "采取购买服务、项目合作等方式，委托或者联合高等学校、科研机构等专业机构以及个人，承担地方志编纂、地方志信息化、方志馆建设和运行维护、地方志资源开发利用、地情调查研究等工作", .ordinary⟩
theorem rule_d100e2576239_18 (e : Evidence) :
    (review check_d100e2576239_18 e = success check_d100e2576239_18.mode ↔
      e.scope check_d100e2576239_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d100e2576239_18 e = .yes ∧ e.actionRecord check_d100e2576239_18.action = .yes) ∧
    (review check_d100e2576239_18 e = .unused ↔
      e.scope check_d100e2576239_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d100e2576239_18 e, unused_iff check_d100e2576239_18 e⟩
example : tests check_d100e2576239_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十五条（节选）　房屋承租人在租赁期限内，经房屋出租人书面同意，可以将承租房屋的部分或者全部转租给他人，并签订转租合同。
可选行为记录
-/
def check_0b2ce50a859b_25 : Rule :=
  ⟨"房屋承租人在租赁期限内，经房屋出租人书面同意，", "将承租房屋的部分或者全部转租给他人，并签订转租合同", .ordinary⟩
theorem rule_0b2ce50a859b_25 (e : Evidence) :
    (review check_0b2ce50a859b_25 e = success check_0b2ce50a859b_25.mode ↔
      e.scope check_0b2ce50a859b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0b2ce50a859b_25 e = .yes ∧ e.actionRecord check_0b2ce50a859b_25.action = .yes) ∧
    (review check_0b2ce50a859b_25 e = .unused ↔
      e.scope check_0b2ce50a859b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0b2ce50a859b_25 e, unused_iff check_0b2ce50a859b_25 e⟩
example : tests check_0b2ce50a859b_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十九条（节选）　设定抵押权的房地产价值大于所担保债权的余额部分，可以在不超出余额部分价值的范围内再次抵押。
可选行为记录
-/
def check_0b2ce50a859b_29 : Rule :=
  ⟨"设定抵押权的房地产价值大于所担保债权的余额部分，", "在不超出余额部分价值的范围内再次抵押", .ordinary⟩
theorem rule_0b2ce50a859b_29 (e : Evidence) :
    (review check_0b2ce50a859b_29 e = success check_0b2ce50a859b_29.mode ↔
      e.scope check_0b2ce50a859b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0b2ce50a859b_29 e = .yes ∧ e.actionRecord check_0b2ce50a859b_29.action = .yes) ∧
    (review check_0b2ce50a859b_29 e = .unused ↔
      e.scope check_0b2ce50a859b_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0b2ce50a859b_29 e, unused_iff check_0b2ce50a859b_29 e⟩
example : tests check_0b2ce50a859b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十八条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_3bc990566fe4_48 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_3bc990566fe4_48 (e : Evidence) :
    (review check_3bc990566fe4_48 e = success check_3bc990566fe4_48.mode ↔
      e.scope check_3bc990566fe4_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3bc990566fe4_48 e = .yes ∧ e.actionRecord check_3bc990566fe4_48.action = .yes) ∧
    (review check_3bc990566fe4_48 e = .unused ↔
      e.scope check_3bc990566fe4_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3bc990566fe4_48 e, unused_iff check_3bc990566fe4_48 e⟩
example : tests check_3bc990566fe4_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十条（节选）　开展专题询问前，常务委员会可以组织或者委托有关委员会组织本级人民代表大会常务委员会组成人员和本级人大代表开展专题调查研究，深入了解情况，广泛听取意见，并及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
可选行为记录
-/
def check_3bc990566fe4_50 : Rule :=
  ⟨"开展专题询问前，常务委员会", "组织或者委托有关委员会组织本级人民代表大会常务委员会组成人员和本级人大代表开展专题调查研究，深入了解情况，广泛听取意见，并及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员", .ordinary⟩
theorem rule_3bc990566fe4_50 (e : Evidence) :
    (review check_3bc990566fe4_50 e = success check_3bc990566fe4_50.mode ↔
      e.scope check_3bc990566fe4_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3bc990566fe4_50 e = .yes ∧ e.actionRecord check_3bc990566fe4_50.action = .yes) ∧
    (review check_3bc990566fe4_50 e = .unused ↔
      e.scope check_3bc990566fe4_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3bc990566fe4_50 e, unused_iff check_3bc990566fe4_50 e⟩
example : tests check_3bc990566fe4_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十九条（节选）　在边境地区、贫困县工作，具有高、中级职称的教师，累计工作年限男性满三十年、女性满二十五年，按国家规定退休后，可以回到本省行政区域内的原籍或者其配偶、子女工作所在地安置。
可选行为记录
-/
def check_de55a09ceed6_19 : Rule :=
  ⟨"在边境地区、贫困县工作，具有高、中级职称的教师，累计工作年限男性满三十年、女性满二十五年，按国家规定退休后，", "回到本省行政区域内的原籍或者其配偶、子女工作所在地安置", .ordinary⟩
theorem rule_de55a09ceed6_19 (e : Evidence) :
    (review check_de55a09ceed6_19 e = success check_de55a09ceed6_19.mode ↔
      e.scope check_de55a09ceed6_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de55a09ceed6_19 e = .yes ∧ e.actionRecord check_de55a09ceed6_19.action = .yes) ∧
    (review check_de55a09ceed6_19 e = .unused ↔
      e.scope check_de55a09ceed6_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de55a09ceed6_19 e, unused_iff check_de55a09ceed6_19 e⟩
example : tests check_de55a09ceed6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十四条（节选）　寄宿制民族学校的教职工编制在国家和省颁标准的基础上可以适当增加。
可选行为记录
-/
def check_e0f5dbee46f3_14 : Rule :=
  ⟨"寄宿制民族学校的教职工编制在国家和省颁标准的基础上", "适当增加", .ordinary⟩
theorem rule_e0f5dbee46f3_14 (e : Evidence) :
    (review check_e0f5dbee46f3_14 e = success check_e0f5dbee46f3_14.mode ↔
      e.scope check_e0f5dbee46f3_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0f5dbee46f3_14 e = .yes ∧ e.actionRecord check_e0f5dbee46f3_14.action = .yes) ∧
    (review check_e0f5dbee46f3_14 e = .unused ↔
      e.scope check_e0f5dbee46f3_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0f5dbee46f3_14 e, unused_iff check_e0f5dbee46f3_14 e⟩
example : tests check_e0f5dbee46f3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十一条（节选）　当事人签订有关林地流转的协议，可以按照约定向原发证机关申请预告登记。
可选行为记录
-/
def check_728fa0ad8392_21 : Rule :=
  ⟨"当事人签订有关林地流转的协议，", "按照约定向原发证机关申请预告登记", .ordinary⟩
theorem rule_728fa0ad8392_21 (e : Evidence) :
    (review check_728fa0ad8392_21 e = success check_728fa0ad8392_21.mode ↔
      e.scope check_728fa0ad8392_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_728fa0ad8392_21 e = .yes ∧ e.actionRecord check_728fa0ad8392_21.action = .yes) ∧
    (review check_728fa0ad8392_21 e = .unused ↔
      e.scope check_728fa0ad8392_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_728fa0ad8392_21 e, unused_iff check_728fa0ad8392_21 e⟩
example : tests check_728fa0ad8392_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十条（节选）　专用水文测站由设立单位建设和管理，设立单位也可以委托水文机构管理。
可选委托记录
-/
def check_233b9ca539c8_10 : Rule :=
  ⟨"专用水文测站由设立单位建设和管理，设立单位也", "委托水文机构管理", .delegate⟩
theorem rule_233b9ca539c8_10 (e : Evidence) :
    (review check_233b9ca539c8_10 e = success check_233b9ca539c8_10.mode ↔
      e.scope check_233b9ca539c8_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_233b9ca539c8_10 e = .yes ∧ e.actionRecord check_233b9ca539c8_10.action = .yes) ∧
    (review check_233b9ca539c8_10 e = .unused ↔
      e.scope check_233b9ca539c8_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_233b9ca539c8_10 e, unused_iff check_233b9ca539c8_10 e⟩
example : tests check_233b9ca539c8_10 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十九条（节选）　经行政机关、人民调解组织、行业性专业性调解组织、商事调解组织或者其他具有调解职能的组织调解达成的具有民事合同性质的协议，以及在登记立案前由人民法院委派给特邀调解组织、特邀调解员调解达成的协议，当事人可以依法向有管辖权的人民法院申请司法确认。
可选行为记录
-/
def check_107e7062defb_39 : Rule :=
  ⟨"经行政机关、人民调解组织、行业性专业性调解组织、商事调解组织或者其他具有调解职能的组织调解达成的具有民事合同性质的协议，以及在登记立案前由人民法院委派给特邀调解组织、特邀调解员调解达成的协议，当事人", "依法向有管辖权的人民法院申请司法确认", .ordinary⟩
theorem rule_107e7062defb_39 (e : Evidence) :
    (review check_107e7062defb_39 e = success check_107e7062defb_39.mode ↔
      e.scope check_107e7062defb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_107e7062defb_39 e = .yes ∧ e.actionRecord check_107e7062defb_39.action = .yes) ∧
    (review check_107e7062defb_39 e = .unused ↔
      e.scope check_107e7062defb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_107e7062defb_39 e, unused_iff check_107e7062defb_39 e⟩
example : tests check_107e7062defb_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第二十一条（节选）　其他人员的科普著作、论文、直接参与指导的科普竞赛成绩，可以作为评定专业技术职称的依据。
可选行为记录
-/
def check_38bcbcf0f3e8_21 : Rule :=
  ⟨"其他人员的科普著作、论文、直接参与指导的科普竞赛成绩，", "作为评定专业技术职称的依据", .ordinary⟩
theorem rule_38bcbcf0f3e8_21 (e : Evidence) :
    (review check_38bcbcf0f3e8_21 e = success check_38bcbcf0f3e8_21.mode ↔
      e.scope check_38bcbcf0f3e8_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38bcbcf0f3e8_21 e = .yes ∧ e.actionRecord check_38bcbcf0f3e8_21.action = .yes) ∧
    (review check_38bcbcf0f3e8_21 e = .unused ↔
      e.scope check_38bcbcf0f3e8_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38bcbcf0f3e8_21 e, unused_iff check_38bcbcf0f3e8_21 e⟩
example : tests check_38bcbcf0f3e8_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十六条（节选）　县级以上红十字会可以按照国家规定的程序和条件，向财政部门、税务机关申请，取得公益性捐赠税前扣除资格和非营利组织免税资格。
可选行为记录
-/
def check_73c3d006b287_36 : Rule :=
  ⟨"县级以上红十字会", "按照国家规定的程序和条件，向财政部门、税务机关申请，取得公益性捐赠税前扣除资格和非营利组织免税资格", .ordinary⟩
theorem rule_73c3d006b287_36 (e : Evidence) :
    (review check_73c3d006b287_36 e = success check_73c3d006b287_36.mode ↔
      e.scope check_73c3d006b287_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73c3d006b287_36 e = .yes ∧ e.actionRecord check_73c3d006b287_36.action = .yes) ∧
    (review check_73c3d006b287_36 e = .unused ↔
      e.scope check_73c3d006b287_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73c3d006b287_36 e, unused_iff check_73c3d006b287_36 e⟩
example : tests check_73c3d006b287_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十三条（节选）　各地、州、市可以根据当地的气候条件提前或者推迟植树月时间。
可选行为记录
-/
def check_7b28f62dd237_13 : Rule :=
  ⟨"各地、州、市", "根据当地的气候条件提前或者推迟植树月时间", .ordinary⟩
theorem rule_7b28f62dd237_13 (e : Evidence) :
    (review check_7b28f62dd237_13 e = success check_7b28f62dd237_13.mode ↔
      e.scope check_7b28f62dd237_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7b28f62dd237_13 e = .yes ∧ e.actionRecord check_7b28f62dd237_13.action = .yes) ∧
    (review check_7b28f62dd237_13 e = .unused ↔
      e.scope check_7b28f62dd237_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7b28f62dd237_13 e, unused_iff check_7b28f62dd237_13 e⟩
example : tests check_7b28f62dd237_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第三十五条（节选）　发展适合农村特点的养老模式，村民委员会、农村集体经济组织可以将闲置庭院、农村综合服务设施改造为互助性养老服务设施，为本村和周边村寨散居的老年人提供服务。
可选行为记录
-/
def check_7f478852bd49_35 : Rule :=
  ⟨"发展适合农村特点的养老模式，村民委员会、农村集体经济组织", "将闲置庭院、农村综合服务设施改造为互助性养老服务设施，为本村和周边村寨散居的老年人提供服务", .ordinary⟩
theorem rule_7f478852bd49_35 (e : Evidence) :
    (review check_7f478852bd49_35 e = success check_7f478852bd49_35.mode ↔
      e.scope check_7f478852bd49_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f478852bd49_35 e = .yes ∧ e.actionRecord check_7f478852bd49_35.action = .yes) ∧
    (review check_7f478852bd49_35 e = .unused ↔
      e.scope check_7f478852bd49_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f478852bd49_35 e, unused_iff check_7f478852bd49_35 e⟩
example : tests check_7f478852bd49_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第十八条（节选）　县级以上人民政府文化行政主管部门可以将已认定的本级代表性传承人，向上一级文化行政主管部门推荐为上一级代表性传承人。
可选行为记录
-/
def check_f5ea3bef7e3b_18 : Rule :=
  ⟨"县级以上人民政府文化行政主管部门", "将已认定的本级代表性传承人，向上一级文化行政主管部门推荐为上一级代表性传承人", .ordinary⟩
theorem rule_f5ea3bef7e3b_18 (e : Evidence) :
    (review check_f5ea3bef7e3b_18 e = success check_f5ea3bef7e3b_18.mode ↔
      e.scope check_f5ea3bef7e3b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f5ea3bef7e3b_18 e = .yes ∧ e.actionRecord check_f5ea3bef7e3b_18.action = .yes) ∧
    (review check_f5ea3bef7e3b_18 e = .unused ↔
      e.scope check_f5ea3bef7e3b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f5ea3bef7e3b_18 e, unused_iff check_f5ea3bef7e3b_18 e⟩
example : tests check_f5ea3bef7e3b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
