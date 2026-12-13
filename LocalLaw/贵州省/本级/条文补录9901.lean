import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第六十二条（节选）　农村集体经济组织在农民自愿前提下，可以依法将有偿收回的闲置宅基地、废弃的集体公益性建设用地转变为集体经营性建设用地入市。
可选行为记录
-/
def check_3d4c7a530326_62 : Rule :=
  ⟨"农村集体经济组织在农民自愿前提下，", "依法将有偿收回的闲置宅基地、废弃的集体公益性建设用地转变为集体经营性建设用地入市", .ordinary⟩
theorem rule_3d4c7a530326_62 (e : Evidence) :
    (review check_3d4c7a530326_62 e = success check_3d4c7a530326_62.mode ↔
      e.scope check_3d4c7a530326_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d4c7a530326_62 e = .yes ∧ e.actionRecord check_3d4c7a530326_62.action = .yes) ∧
    (review check_3d4c7a530326_62 e = .unused ↔
      e.scope check_3d4c7a530326_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d4c7a530326_62 e, unused_iff check_3d4c7a530326_62 e⟩
example : tests check_3d4c7a530326_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十二条（节选）　年度内主席团成员因故出缺，可以在下一次人民代表大会会议预备会议上补选。
可选行为记录
-/
def check_4e7888ee4e7a_12 : Rule :=
  ⟨"年度内主席团成员因故出缺，", "在下一次人民代表大会会议预备会议上补选", .ordinary⟩
theorem rule_4e7888ee4e7a_12 (e : Evidence) :
    (review check_4e7888ee4e7a_12 e = success check_4e7888ee4e7a_12.mode ↔
      e.scope check_4e7888ee4e7a_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4e7888ee4e7a_12 e = .yes ∧ e.actionRecord check_4e7888ee4e7a_12.action = .yes) ∧
    (review check_4e7888ee4e7a_12 e = .unused ↔
      e.scope check_4e7888ee4e7a_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4e7888ee4e7a_12 e, unused_iff check_4e7888ee4e7a_12 e⟩
example : tests check_4e7888ee4e7a_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十二条（节选）　副主席协助主席工作，受主席委托或者在主席出缺的时候，可以召集和主持主席团会议。
可选行为记录
-/
def check_4e7888ee4e7a_22 : Rule :=
  ⟨"副主席协助主席工作，受主席委托或者在主席出缺的时候，", "召集和主持主席团会议", .ordinary⟩
theorem rule_4e7888ee4e7a_22 (e : Evidence) :
    (review check_4e7888ee4e7a_22 e = success check_4e7888ee4e7a_22.mode ↔
      e.scope check_4e7888ee4e7a_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4e7888ee4e7a_22 e = .yes ∧ e.actionRecord check_4e7888ee4e7a_22.action = .yes) ∧
    (review check_4e7888ee4e7a_22 e = .unused ↔
      e.scope check_4e7888ee4e7a_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4e7888ee4e7a_22 e, unused_iff check_4e7888ee4e7a_22 e⟩
example : tests check_4e7888ee4e7a_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十八条（节选）　列入会议议程的议案,在审议中有重大问题需要进一步研究的,经主席团提出,由大会全体会议决定,可以授权省人大常委会审议决定,并报下一次省人民代表大会会议备案或者提请下一次省人民代表大会会议审议。
可选行为记录
-/
def check_50fde4d989b9_28 : Rule :=
  ⟨"列入会议议程的议案,在审议中有重大问题需要进一步研究的,经主席团提出,由大会全体会议决定,", "授权省人大常委会审议决定,并报下一次省人民代表大会会议备案或者提请下一次省人民代表大会会议审议", .ordinary⟩
theorem rule_50fde4d989b9_28 (e : Evidence) :
    (review check_50fde4d989b9_28 e = success check_50fde4d989b9_28.mode ↔
      e.scope check_50fde4d989b9_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50fde4d989b9_28 e = .yes ∧ e.actionRecord check_50fde4d989b9_28.action = .yes) ∧
    (review check_50fde4d989b9_28 e = .unused ↔
      e.scope check_50fde4d989b9_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50fde4d989b9_28 e, unused_iff check_50fde4d989b9_28 e⟩
example : tests check_50fde4d989b9_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十九条（节选）　省以下地方各级人民代表大会代表议案和建议办理工作,可以参照本条例执行。
可选行为记录
-/
def check_50fde4d989b9_49 : Rule :=
  ⟨"省以下地方各级人民代表大会代表议案和建议办理工作,", "参照本条例执行", .ordinary⟩
theorem rule_50fde4d989b9_49 (e : Evidence) :
    (review check_50fde4d989b9_49 e = success check_50fde4d989b9_49.mode ↔
      e.scope check_50fde4d989b9_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50fde4d989b9_49 e = .yes ∧ e.actionRecord check_50fde4d989b9_49.action = .yes) ∧
    (review check_50fde4d989b9_49 e = .unused ↔
      e.scope check_50fde4d989b9_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50fde4d989b9_49 e, unused_iff check_50fde4d989b9_49 e⟩
example : tests check_50fde4d989b9_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十四条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院向省人大常委会报告的重大事项，确有特殊情况的，经省人大常委会主任会议确定，可以采取书面报告的形式。
可选行为记录
-/
def check_a4ac14d3c07d_14 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院向省人大常委会报告的重大事项，确有特殊情况的，经省人大常委会主任会议确定，", "采取书面报告的形式", .ordinary⟩
theorem rule_a4ac14d3c07d_14 (e : Evidence) :
    (review check_a4ac14d3c07d_14 e = success check_a4ac14d3c07d_14.mode ↔
      e.scope check_a4ac14d3c07d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a4ac14d3c07d_14 e = .yes ∧ e.actionRecord check_a4ac14d3c07d_14.action = .yes) ∧
    (review check_a4ac14d3c07d_14 e = .unused ↔
      e.scope check_a4ac14d3c07d_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a4ac14d3c07d_14 e, unused_iff check_a4ac14d3c07d_14 e⟩
example : tests check_a4ac14d3c07d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十三条（节选）　提议案单位的负责人和联名提案人中的领衔人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_8e9648ee3ad4_23 : Rule :=
  ⟨"提议案单位的负责人和联名提案人中的领衔人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_8e9648ee3ad4_23 (e : Evidence) :
    (review check_8e9648ee3ad4_23 e = success check_8e9648ee3ad4_23.mode ↔
      e.scope check_8e9648ee3ad4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8e9648ee3ad4_23 e = .yes ∧ e.actionRecord check_8e9648ee3ad4_23.action = .yes) ∧
    (review check_8e9648ee3ad4_23 e = .unused ↔
      e.scope check_8e9648ee3ad4_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8e9648ee3ad4_23 e, unused_iff check_8e9648ee3ad4_23 e⟩
example : tests check_8e9648ee3ad4_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十六条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议、决定。
可选行为记录
-/
def check_8e9648ee3ad4_26 : Rule :=
  ⟨"常务委员会认为必要时，", "组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议、决定", .ordinary⟩
theorem rule_8e9648ee3ad4_26 (e : Evidence) :
    (review check_8e9648ee3ad4_26 e = success check_8e9648ee3ad4_26.mode ↔
      e.scope check_8e9648ee3ad4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8e9648ee3ad4_26 e = .yes ∧ e.actionRecord check_8e9648ee3ad4_26.action = .yes) ∧
    (review check_8e9648ee3ad4_26 e = .unused ↔
      e.scope check_8e9648ee3ad4_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8e9648ee3ad4_26 e, unused_iff check_8e9648ee3ad4_26 e⟩
example : tests check_8e9648ee3ad4_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十五条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_8e9648ee3ad4_35 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_8e9648ee3ad4_35 (e : Evidence) :
    (review check_8e9648ee3ad4_35 e = success check_8e9648ee3ad4_35.mode ↔
      e.scope check_8e9648ee3ad4_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8e9648ee3ad4_35 e = .yes ∧ e.actionRecord check_8e9648ee3ad4_35.action = .yes) ∧
    (review check_8e9648ee3ad4_35 e = .unused ↔
      e.scope check_8e9648ee3ad4_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8e9648ee3ad4_35 e, unused_iff check_8e9648ee3ad4_35 e⟩
example : tests check_8e9648ee3ad4_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十三条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议和表决。
可选行为记录
-/
def check_98c09cfc92aa_13 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议和表决", .ordinary⟩
theorem rule_98c09cfc92aa_13 (e : Evidence) :
    (review check_98c09cfc92aa_13 e = success check_98c09cfc92aa_13.mode ↔
      e.scope check_98c09cfc92aa_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98c09cfc92aa_13 e = .yes ∧ e.actionRecord check_98c09cfc92aa_13.action = .yes) ∧
    (review check_98c09cfc92aa_13 e = .unused ↔
      e.scope check_98c09cfc92aa_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98c09cfc92aa_13 e, unused_iff check_98c09cfc92aa_13 e⟩
example : tests check_98c09cfc92aa_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十九条（节选）　当大会全体会议进行中出现重大问题时，主持会议的大会执行主席可以宣布暂时休会。
可选行为记录
-/
def check_98c09cfc92aa_19 : Rule :=
  ⟨"当大会全体会议进行中出现重大问题时，主持会议的大会执行主席", "宣布暂时休会", .ordinary⟩
theorem rule_98c09cfc92aa_19 (e : Evidence) :
    (review check_98c09cfc92aa_19 e = success check_98c09cfc92aa_19.mode ↔
      e.scope check_98c09cfc92aa_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98c09cfc92aa_19 e = .yes ∧ e.actionRecord check_98c09cfc92aa_19.action = .yes) ∧
    (review check_98c09cfc92aa_19 e = .unused ↔
      e.scope check_98c09cfc92aa_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98c09cfc92aa_19 e, unused_iff check_98c09cfc92aa_19 e⟩
example : tests check_98c09cfc92aa_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十六条（节选）　人民调解委员会受理发生在公民之间、公民与法人、其他社会组织之间涉及民事权利义务争议的各种纠纷，以及其他依法可以调解的民间纠纷。
可选行为记录
-/
def check_b073536c1d8f_26 : Rule :=
  ⟨"人民调解委员会受理发生在公民之间、公民与法人、其他社会组织之间涉及民事权利义务争议的各种纠纷，以及其他依法", "调解的民间纠纷", .ordinary⟩
theorem rule_b073536c1d8f_26 (e : Evidence) :
    (review check_b073536c1d8f_26 e = success check_b073536c1d8f_26.mode ↔
      e.scope check_b073536c1d8f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b073536c1d8f_26 e = .yes ∧ e.actionRecord check_b073536c1d8f_26.action = .yes) ∧
    (review check_b073536c1d8f_26 e = .unused ↔
      e.scope check_b073536c1d8f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b073536c1d8f_26 e, unused_iff check_b073536c1d8f_26 e⟩
example : tests check_b073536c1d8f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十四条（节选）　人民调解委员会调解纠纷，一般在专门设置的调解场所进行，根据需要也可以在便利当事人或者有利于调解的其他场所进行。
可选行为记录
-/
def check_b073536c1d8f_34 : Rule :=
  ⟨"人民调解委员会调解纠纷，一般在专门设置的调解场所进行，根据需要也", "在便利当事人或者有利于调解的其他场所进行", .ordinary⟩
theorem rule_b073536c1d8f_34 (e : Evidence) :
    (review check_b073536c1d8f_34 e = success check_b073536c1d8f_34.mode ↔
      e.scope check_b073536c1d8f_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b073536c1d8f_34 e = .yes ∧ e.actionRecord check_b073536c1d8f_34.action = .yes) ∧
    (review check_b073536c1d8f_34 e = .unused ↔
      e.scope check_b073536c1d8f_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b073536c1d8f_34 e, unused_iff check_b073536c1d8f_34 e⟩
example : tests check_b073536c1d8f_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十八条（节选）　县级以下区域内建筑业、采矿业、餐饮服务业等行业，可以由工会与企业方代表进行区域性、行业性工资集体协商，签订区域性、行业性工资集体合同。
可选行为记录
-/
def check_4b1ba96c0783_28 : Rule :=
  ⟨"县级以下区域内建筑业、采矿业、餐饮服务业等行业，", "由工会与企业方代表进行区域性、行业性工资集体协商，签订区域性、行业性工资集体合同", .ordinary⟩
theorem rule_4b1ba96c0783_28 (e : Evidence) :
    (review check_4b1ba96c0783_28 e = success check_4b1ba96c0783_28.mode ↔
      e.scope check_4b1ba96c0783_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4b1ba96c0783_28 e = .yes ∧ e.actionRecord check_4b1ba96c0783_28.action = .yes) ∧
    (review check_4b1ba96c0783_28 e = .unused ↔
      e.scope check_4b1ba96c0783_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4b1ba96c0783_28 e, unused_iff check_4b1ba96c0783_28 e⟩
example : tests check_4b1ba96c0783_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十六条（节选）　职工代表大会代表由职工民主选举产生，可以连选连任。
可选行为记录
-/
def check_4217b32fbe9f_16 : Rule :=
  ⟨"职工代表大会代表由职工民主选举产生，", "连选连任", .ordinary⟩
theorem rule_4217b32fbe9f_16 (e : Evidence) :
    (review check_4217b32fbe9f_16 e = success check_4217b32fbe9f_16.mode ↔
      e.scope check_4217b32fbe9f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4217b32fbe9f_16 e = .yes ∧ e.actionRecord check_4217b32fbe9f_16.action = .yes) ∧
    (review check_4217b32fbe9f_16 e = .unused ↔
      e.scope check_4217b32fbe9f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4217b32fbe9f_16 e, unused_iff check_4217b32fbe9f_16 e⟩
example : tests check_4217b32fbe9f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十三条（节选）　中央在黔企业和省属企业的集体合同由省人民政府劳动和社会保障行政部门管理，省属企业的集体合同也可以委托所在地的人民政府劳动和社会保障行政部门管理。
可选委托记录
-/
def check_6b718a41a3f5_23 : Rule :=
  ⟨"中央在黔企业和省属企业的集体合同由省人民政府劳动和社会保障行政部门管理，省属企业的集体合同也", "委托所在地的人民政府劳动和社会保障行政部门管理", .delegate⟩
theorem rule_6b718a41a3f5_23 (e : Evidence) :
    (review check_6b718a41a3f5_23 e = success check_6b718a41a3f5_23.mode ↔
      e.scope check_6b718a41a3f5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b718a41a3f5_23 e = .yes ∧ e.actionRecord check_6b718a41a3f5_23.action = .yes) ∧
    (review check_6b718a41a3f5_23 e = .unused ↔
      e.scope check_6b718a41a3f5_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b718a41a3f5_23 e, unused_iff check_6b718a41a3f5_23 e⟩
example : tests check_6b718a41a3f5_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十七条（节选）　各级农业技术推广机构根据农业技术推广的需要，可以兴办或者附设经营性服务实体，并依法向市场监管部门办理营业登记。
可选行为记录
-/
def check_84fb2e1917f4_27 : Rule :=
  ⟨"各级农业技术推广机构根据农业技术推广的需要，", "兴办或者附设经营性服务实体，并依法向市场监管部门办理营业登记", .ordinary⟩
theorem rule_84fb2e1917f4_27 (e : Evidence) :
    (review check_84fb2e1917f4_27 e = success check_84fb2e1917f4_27.mode ↔
      e.scope check_84fb2e1917f4_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84fb2e1917f4_27 e = .yes ∧ e.actionRecord check_84fb2e1917f4_27.action = .yes) ∧
    (review check_84fb2e1917f4_27 e = .unused ↔
      e.scope check_84fb2e1917f4_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84fb2e1917f4_27 e, unused_iff check_84fb2e1917f4_27 e⟩
example : tests check_84fb2e1917f4_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十二条（节选）　经受益人同意，捐赠人对其捐赠建设的工程项目可以留名纪念，设立纪念标志。
可选行为记录
-/
def check_003ff34e21d9_12 : Rule :=
  ⟨"经受益人同意，捐赠人对其捐赠建设的工程项目", "留名纪念，设立纪念标志", .ordinary⟩
theorem rule_003ff34e21d9_12 (e : Evidence) :
    (review check_003ff34e21d9_12 e = success check_003ff34e21d9_12.mode ↔
      e.scope check_003ff34e21d9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_003ff34e21d9_12 e = .yes ∧ e.actionRecord check_003ff34e21d9_12.action = .yes) ∧
    (review check_003ff34e21d9_12 e = .unused ↔
      e.scope check_003ff34e21d9_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_003ff34e21d9_12 e, unused_iff check_003ff34e21d9_12 e⟩
example : tests check_003ff34e21d9_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十四条（节选）　执法检查可以采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见。
可选行为记录
-/
def check_dd21c7ed0347_34 : Rule :=
  ⟨"执法检查", "采取座谈会、实地检查、第三方评估、问卷调查或者抽查等形式，深入了解情况，广泛听取意见", .ordinary⟩
theorem rule_dd21c7ed0347_34 (e : Evidence) :
    (review check_dd21c7ed0347_34 e = success check_dd21c7ed0347_34.mode ↔
      e.scope check_dd21c7ed0347_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dd21c7ed0347_34 e = .yes ∧ e.actionRecord check_dd21c7ed0347_34.action = .yes) ∧
    (review check_dd21c7ed0347_34 e = .unused ↔
      e.scope check_dd21c7ed0347_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dd21c7ed0347_34 e, unused_iff check_dd21c7ed0347_34 e⟩
example : tests check_dd21c7ed0347_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十九条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_dd21c7ed0347_39 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_dd21c7ed0347_39 (e : Evidence) :
    (review check_dd21c7ed0347_39 e = success check_dd21c7ed0347_39.mode ↔
      e.scope check_dd21c7ed0347_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dd21c7ed0347_39 e = .yes ∧ e.actionRecord check_dd21c7ed0347_39.action = .yes) ∧
    (review check_dd21c7ed0347_39 e = .unused ↔
      e.scope check_dd21c7ed0347_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dd21c7ed0347_39 e, unused_iff check_dd21c7ed0347_39 e⟩
example : tests check_dd21c7ed0347_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十条（节选）　对规范性文件进行审查，可以通过召开座谈会、论证会、听证会、书面征求意见或者委托第三方研究等形式，充分听取有关国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及利益相关方的意见。
可选行为记录
-/
def check_934a29169caa_30 : Rule :=
  ⟨"对规范性文件进行审查，", "通过召开座谈会、论证会、听证会、书面征求意见或者委托第三方研究等形式，充分听取有关国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及利益相关方的意见", .ordinary⟩
theorem rule_934a29169caa_30 (e : Evidence) :
    (review check_934a29169caa_30 e = success check_934a29169caa_30.mode ↔
      e.scope check_934a29169caa_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_934a29169caa_30 e = .yes ∧ e.actionRecord check_934a29169caa_30.action = .yes) ∧
    (review check_934a29169caa_30 e = .unused ↔
      e.scope check_934a29169caa_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_934a29169caa_30 e, unused_iff check_934a29169caa_30 e⟩
example : tests check_934a29169caa_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二十四条（节选）　根据贫困村、贫困户意愿，可以依法采取土地经营权、林权、房屋资产入股或者将财政专项扶贫资金量化为贫困村、贫困户的股金等方式入股参与乡村旅游开发，享受景区门票、停车场等经营收益分红。
可选行为记录
-/
def check_fbfe4831ebdb_24 : Rule :=
  ⟨"根据贫困村、贫困户意愿，", "依法采取土地经营权、林权、房屋资产入股或者将财政专项扶贫资金量化为贫困村、贫困户的股金等方式入股参与乡村旅游开发，享受景区门票、停车场等经营收益分红", .ordinary⟩
theorem rule_fbfe4831ebdb_24 (e : Evidence) :
    (review check_fbfe4831ebdb_24 e = success check_fbfe4831ebdb_24.mode ↔
      e.scope check_fbfe4831ebdb_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fbfe4831ebdb_24 e = .yes ∧ e.actionRecord check_fbfe4831ebdb_24.action = .yes) ∧
    (review check_fbfe4831ebdb_24 e = .unused ↔
      e.scope check_fbfe4831ebdb_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fbfe4831ebdb_24 e, unused_iff check_fbfe4831ebdb_24 e⟩
example : tests check_fbfe4831ebdb_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十四条（节选）　住宅小区、机动车停车场等场所或者部位，可以自愿装置技防产品或者技防系统。
可选行为记录
-/
def check_5f40d56fd4fe_14 : Rule :=
  ⟨"住宅小区、机动车停车场等场所或者部位，", "自愿装置技防产品或者技防系统", .ordinary⟩
theorem rule_5f40d56fd4fe_14 (e : Evidence) :
    (review check_5f40d56fd4fe_14 e = success check_5f40d56fd4fe_14.mode ↔
      e.scope check_5f40d56fd4fe_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f40d56fd4fe_14 e = .yes ∧ e.actionRecord check_5f40d56fd4fe_14.action = .yes) ∧
    (review check_5f40d56fd4fe_14 e = .unused ↔
      e.scope check_5f40d56fd4fe_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f40d56fd4fe_14 e, unused_iff check_5f40d56fd4fe_14 e⟩
example : tests check_5f40d56fd4fe_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十三条（节选）　外国人可以在依法登记的寺观教堂参加宗教活动。
可选行为记录
-/
def check_5ca8e990f689_53 : Rule :=
  ⟨"外国人", "在依法登记的寺观教堂参加宗教活动", .ordinary⟩
theorem rule_5ca8e990f689_53 (e : Evidence) :
    (review check_5ca8e990f689_53 e = success check_5ca8e990f689_53.mode ↔
      e.scope check_5ca8e990f689_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5ca8e990f689_53 e = .yes ∧ e.actionRecord check_5ca8e990f689_53.action = .yes) ∧
    (review check_5ca8e990f689_53 e = .unused ↔
      e.scope check_5ca8e990f689_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5ca8e990f689_53 e, unused_iff check_5ca8e990f689_53 e⟩
example : tests check_5ca8e990f689_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七条（节选）　县级以上人民政府住房城乡建设主管部门和有关部门依法可以将建设工程的质量监督、安全监督、招标投标、工程抗震、工程造价等事项委托给相应的机构具体实施。
可选行为记录
-/
def check_314e16b7b217_7 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门和有关部门依法", "将建设工程的质量监督、安全监督、招标投标、工程抗震、工程造价等事项委托给相应的机构具体实施", .ordinary⟩
theorem rule_314e16b7b217_7 (e : Evidence) :
    (review check_314e16b7b217_7 e = success check_314e16b7b217_7.mode ↔
      e.scope check_314e16b7b217_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_314e16b7b217_7 e = .yes ∧ e.actionRecord check_314e16b7b217_7.action = .yes) ∧
    (review check_314e16b7b217_7 e = .unused ↔
      e.scope check_314e16b7b217_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_314e16b7b217_7 e, unused_iff check_314e16b7b217_7 e⟩
example : tests check_314e16b7b217_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十六条（节选）　政务服务机构认为委托关系真实性需要核实的,可以使用在线确认、电话了解等方式向被代理人核实。
可选行为记录
-/
def check_8c04426c8c57_26 : Rule :=
  ⟨"政务服务机构认为委托关系真实性需要核实的,", "使用在线确认、电话了解等方式向被代理人核实", .ordinary⟩
theorem rule_8c04426c8c57_26 (e : Evidence) :
    (review check_8c04426c8c57_26 e = success check_8c04426c8c57_26.mode ↔
      e.scope check_8c04426c8c57_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8c04426c8c57_26 e = .yes ∧ e.actionRecord check_8c04426c8c57_26.action = .yes) ∧
    (review check_8c04426c8c57_26 e = .unused ↔
      e.scope check_8c04426c8c57_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8c04426c8c57_26 e, unused_iff check_8c04426c8c57_26 e⟩
example : tests check_8c04426c8c57_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十六条（节选）　暂不具备转运条件的偏远乡村，可以因地制宜就近就地利用或者妥善处理。
可选行为记录
-/
def check_11dd5901e280_16 : Rule :=
  ⟨"暂不具备转运条件的偏远乡村，", "因地制宜就近就地利用或者妥善处理", .ordinary⟩
theorem rule_11dd5901e280_16 (e : Evidence) :
    (review check_11dd5901e280_16 e = success check_11dd5901e280_16.mode ↔
      e.scope check_11dd5901e280_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_11dd5901e280_16 e = .yes ∧ e.actionRecord check_11dd5901e280_16.action = .yes) ∧
    (review check_11dd5901e280_16 e = .unused ↔
      e.scope check_11dd5901e280_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_11dd5901e280_16 e, unused_iff check_11dd5901e280_16 e⟩
example : tests check_11dd5901e280_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十三条（节选）　在森林景观优美，自然景观和人文景物集中，具有一定规模，能够供人们游览、休息或者进行科学、文化、教育活动的地方，可以规划建立森林公园。
可选行为记录
-/
def check_b2061f3dfb25_23 : Rule :=
  ⟨"在森林景观优美，自然景观和人文景物集中，具有一定规模，能够供人们游览、休息或者进行科学、文化、教育活动的地方，", "规划建立森林公园", .ordinary⟩
theorem rule_b2061f3dfb25_23 (e : Evidence) :
    (review check_b2061f3dfb25_23 e = success check_b2061f3dfb25_23.mode ↔
      e.scope check_b2061f3dfb25_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b2061f3dfb25_23 e = .yes ∧ e.actionRecord check_b2061f3dfb25_23.action = .yes) ∧
    (review check_b2061f3dfb25_23 e = .unused ↔
      e.scope check_b2061f3dfb25_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b2061f3dfb25_23 e, unused_iff check_b2061f3dfb25_23 e⟩
example : tests check_b2061f3dfb25_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十一条（节选）　县级以上人民政府批准公布的生态公益林，在不破坏生态功能、不改变生态公益林性质的前提下，可以采取承包、合资合作、出租的方式，发展林下种养业和森林旅游业。
可选行为记录
-/
def check_99079c04de67_11 : Rule :=
  ⟨"县级以上人民政府批准公布的生态公益林，在不破坏生态功能、不改变生态公益林性质的前提下，", "采取承包、合资合作、出租的方式，发展林下种养业和森林旅游业", .ordinary⟩
theorem rule_99079c04de67_11 (e : Evidence) :
    (review check_99079c04de67_11 e = success check_99079c04de67_11.mode ↔
      e.scope check_99079c04de67_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_99079c04de67_11 e = .yes ∧ e.actionRecord check_99079c04de67_11.action = .yes) ∧
    (review check_99079c04de67_11 e = .unused ↔
      e.scope check_99079c04de67_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_99079c04de67_11 e, unused_iff check_99079c04de67_11 e⟩
example : tests check_99079c04de67_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十二条（节选）　企业开发民用建筑节能与绿色建筑新技术、新产品、新工艺发生的研究开发费用，可以依法在计算应纳税所得额时加计扣除。
可选行为记录
-/
def check_0149c14be79d_42 : Rule :=
  ⟨"企业开发民用建筑节能与绿色建筑新技术、新产品、新工艺发生的研究开发费用，", "依法在计算应纳税所得额时加计扣除", .ordinary⟩
theorem rule_0149c14be79d_42 (e : Evidence) :
    (review check_0149c14be79d_42 e = success check_0149c14be79d_42.mode ↔
      e.scope check_0149c14be79d_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0149c14be79d_42 e = .yes ∧ e.actionRecord check_0149c14be79d_42.action = .yes) ∧
    (review check_0149c14be79d_42 e = .unused ↔
      e.scope check_0149c14be79d_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0149c14be79d_42 e, unused_iff check_0149c14be79d_42 e⟩
example : tests check_0149c14be79d_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十四条（节选）　经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意，既有建筑的房屋专项维修资金可以用于建筑节能与绿色建筑改造。
可选行为记录
-/
def check_0149c14be79d_44 : Rule :=
  ⟨"经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意，既有建筑的房屋专项维修资金", "用于建筑节能与绿色建筑改造", .ordinary⟩
theorem rule_0149c14be79d_44 (e : Evidence) :
    (review check_0149c14be79d_44 e = success check_0149c14be79d_44.mode ↔
      e.scope check_0149c14be79d_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0149c14be79d_44 e = .yes ∧ e.actionRecord check_0149c14be79d_44.action = .yes) ∧
    (review check_0149c14be79d_44 e = .unused ↔
      e.scope check_0149c14be79d_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0149c14be79d_44 e, unused_iff check_0149c14be79d_44 e⟩
example : tests check_0149c14be79d_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十九条（节选）　跨行政区域的河道监督管理由其共同的上一级人民政府水行政主管部门负责，也可以委托下级人民政府水行政主管部门负责。
可选委托记录
-/
def check_e26f067e61cc_19 : Rule :=
  ⟨"跨行政区域的河道监督管理由其共同的上一级人民政府水行政主管部门负责，也", "委托下级人民政府水行政主管部门负责", .delegate⟩
theorem rule_e26f067e61cc_19 (e : Evidence) :
    (review check_e26f067e61cc_19 e = success check_e26f067e61cc_19.mode ↔
      e.scope check_e26f067e61cc_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e26f067e61cc_19 e = .yes ∧ e.actionRecord check_e26f067e61cc_19.action = .yes) ∧
    (review check_e26f067e61cc_19 e = .unused ↔
      e.scope check_e26f067e61cc_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e26f067e61cc_19 e, unused_iff check_e26f067e61cc_19 e⟩
example : tests check_e26f067e61cc_19 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第八条（节选）　民族自治地方的自治机关根据法律规定和国家的统一规划，对可以由本地方开发的矿产资源，优先合理开发利用。
可选行为记录
-/
def check_7d8b127ab40a_8 : Rule :=
  ⟨"民族自治地方的自治机关根据法律规定和国家的统一规划，对", "由本地方开发的矿产资源，优先合理开发利用", .ordinary⟩
theorem rule_7d8b127ab40a_8 (e : Evidence) :
    (review check_7d8b127ab40a_8 e = success check_7d8b127ab40a_8.mode ↔
      e.scope check_7d8b127ab40a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7d8b127ab40a_8 e = .yes ∧ e.actionRecord check_7d8b127ab40a_8.action = .yes) ∧
    (review check_7d8b127ab40a_8 e = .unused ↔
      e.scope check_7d8b127ab40a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7d8b127ab40a_8 e, unused_iff check_7d8b127ab40a_8 e⟩
example : tests check_7d8b127ab40a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十八条（节选）　县级以上人民政府科学技术行政部门会同金融管理、发展改革、财政等部门，可以运用财政资助、贷款贴息、奖励等方式，引导银行、证券、保险等金融机构以及天使投资、风险投资、私募股权投资机构为创新主体提供融资支持和金融服务。
可选行为记录
-/
def check_48c96caf5639_38 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门会同金融管理、发展改革、财政等部门，", "运用财政资助、贷款贴息、奖励等方式，引导银行、证券、保险等金融机构以及天使投资、风险投资、私募股权投资机构为创新主体提供融资支持和金融服务", .ordinary⟩
theorem rule_48c96caf5639_38 (e : Evidence) :
    (review check_48c96caf5639_38 e = success check_48c96caf5639_38.mode ↔
      e.scope check_48c96caf5639_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_48c96caf5639_38 e = .yes ∧ e.actionRecord check_48c96caf5639_38.action = .yes) ∧
    (review check_48c96caf5639_38 e = .unused ↔
      e.scope check_48c96caf5639_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_48c96caf5639_38 e, unused_iff check_48c96caf5639_38 e⟩
example : tests check_48c96caf5639_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十五条（节选）　红十字会接受捐赠物资，捐赠人可以与其就捐赠物资的种类、质量、数量和用途等内容签订捐赠协议，红十字会按照捐赠协议约定的期限和方式，接受捐赠物资。
可选行为记录
-/
def check_3f23b75b7416_15 : Rule :=
  ⟨"红十字会接受捐赠物资，捐赠人", "与其就捐赠物资的种类、质量、数量和用途等内容签订捐赠协议，红十字会按照捐赠协议约定的期限和方式，接受捐赠物资", .ordinary⟩
theorem rule_3f23b75b7416_15 (e : Evidence) :
    (review check_3f23b75b7416_15 e = success check_3f23b75b7416_15.mode ↔
      e.scope check_3f23b75b7416_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3f23b75b7416_15 e = .yes ∧ e.actionRecord check_3f23b75b7416_15.action = .yes) ∧
    (review check_3f23b75b7416_15 e = .unused ↔
      e.scope check_3f23b75b7416_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3f23b75b7416_15 e, unused_iff check_3f23b75b7416_15 e⟩
example : tests check_3f23b75b7416_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十六条（节选）　红十字会可以按照法律、法规和其他有关规定筹集红十字救助资金，全部用于发展红十字事业。
可选行为记录
-/
def check_3f23b75b7416_16 : Rule :=
  ⟨"红十字会", "按照法律、法规和其他有关规定筹集红十字救助资金，全部用于发展红十字事业", .ordinary⟩
theorem rule_3f23b75b7416_16 (e : Evidence) :
    (review check_3f23b75b7416_16 e = success check_3f23b75b7416_16.mode ↔
      e.scope check_3f23b75b7416_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3f23b75b7416_16 e = .yes ∧ e.actionRecord check_3f23b75b7416_16.action = .yes) ∧
    (review check_3f23b75b7416_16 e = .unused ↔
      e.scope check_3f23b75b7416_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3f23b75b7416_16 e, unused_iff check_3f23b75b7416_16 e⟩
example : tests check_3f23b75b7416_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第十六条（节选）　具有地方特色的茶树种质资源特定地区，可以划定为茶树生态种植保护区。
可选行为记录
-/
def check_4d625032bfb3_16 : Rule :=
  ⟨"具有地方特色的茶树种质资源特定地区，", "划定为茶树生态种植保护区", .ordinary⟩
theorem rule_4d625032bfb3_16 (e : Evidence) :
    (review check_4d625032bfb3_16 e = success check_4d625032bfb3_16.mode ↔
      e.scope check_4d625032bfb3_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4d625032bfb3_16 e = .yes ∧ e.actionRecord check_4d625032bfb3_16.action = .yes) ∧
    (review check_4d625032bfb3_16 e = .unused ↔
      e.scope check_4d625032bfb3_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4d625032bfb3_16 e, unused_iff check_4d625032bfb3_16 e⟩
example : tests check_4d625032bfb3_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第八条（节选）　街道人大工委会议一般每季度召开一次，根据需要可以临时召开。
可选行为记录
-/
def check_50b3d0a9dc2a_8 : Rule :=
  ⟨"街道人大工委会议一般每季度召开一次，根据需要", "临时召开", .ordinary⟩
theorem rule_50b3d0a9dc2a_8 (e : Evidence) :
    (review check_50b3d0a9dc2a_8 e = success check_50b3d0a9dc2a_8.mode ↔
      e.scope check_50b3d0a9dc2a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50b3d0a9dc2a_8 e = .yes ∧ e.actionRecord check_50b3d0a9dc2a_8.action = .yes) ∧
    (review check_50b3d0a9dc2a_8 e = .unused ↔
      e.scope check_50b3d0a9dc2a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50b3d0a9dc2a_8 e, unused_iff check_50b3d0a9dc2a_8 e⟩
example : tests check_50b3d0a9dc2a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十三条（节选）　鼓励发展农村客运，农村客运可以采取区域经营、循环运行等方式运营。
可选行为记录
-/
def check_af7c70afe5e8_13 : Rule :=
  ⟨"鼓励发展农村客运，农村客运", "采取区域经营、循环运行等方式运营", .ordinary⟩
theorem rule_af7c70afe5e8_13 (e : Evidence) :
    (review check_af7c70afe5e8_13 e = success check_af7c70afe5e8_13.mode ↔
      e.scope check_af7c70afe5e8_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_af7c70afe5e8_13 e = .yes ∧ e.actionRecord check_af7c70afe5e8_13.action = .yes) ∧
    (review check_af7c70afe5e8_13 e = .unused ↔
      e.scope check_af7c70afe5e8_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_af7c70afe5e8_13 e, unused_iff check_af7c70afe5e8_13 e⟩
example : tests check_af7c70afe5e8_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
