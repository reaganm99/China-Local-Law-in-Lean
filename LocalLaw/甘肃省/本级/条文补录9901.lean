import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十条（节选）　听证机构根据需要也可以邀请法规案起草单位的代表、有利害关系的单位的代表或者有关专家、学者作为听证陈述人参加听证会。
可选行为记录
-/
def check_a407cbedce81_10 : Rule :=
  ⟨"听证机构根据需要也", "邀请法规案起草单位的代表、有利害关系的单位的代表或者有关专家、学者作为听证陈述人参加听证会", .ordinary⟩
theorem rule_a407cbedce81_10 (e : Evidence) :
    (review check_a407cbedce81_10 e = success check_a407cbedce81_10.mode ↔
      e.scope check_a407cbedce81_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a407cbedce81_10 e = .yes ∧ e.actionRecord check_a407cbedce81_10.action = .yes) ∧
    (review check_a407cbedce81_10 e = .unused ↔
      e.scope check_a407cbedce81_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a407cbedce81_10 e, unused_iff check_a407cbedce81_10 e⟩
example : tests check_a407cbedce81_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十八条（节选）　听证人对听证陈述人阐述的观点和依据有疑问的，经听证主持人同意，可以向其询问。
可选行为记录
-/
def check_a407cbedce81_18 : Rule :=
  ⟨"听证人对听证陈述人阐述的观点和依据有疑问的，经听证主持人同意，", "向其询问", .ordinary⟩
theorem rule_a407cbedce81_18 (e : Evidence) :
    (review check_a407cbedce81_18 e = success check_a407cbedce81_18.mode ↔
      e.scope check_a407cbedce81_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a407cbedce81_18 e = .yes ∧ e.actionRecord check_a407cbedce81_18.action = .yes) ∧
    (review check_a407cbedce81_18 e = .unused ↔
      e.scope check_a407cbedce81_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a407cbedce81_18 e, unused_iff check_a407cbedce81_18 e⟩
example : tests check_a407cbedce81_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十六条（节选）　提议案机关的负责人和联名提案人中的领衔人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_98e040e8498d_26 : Rule :=
  ⟨"提议案机关的负责人和联名提案人中的领衔人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_98e040e8498d_26 (e : Evidence) :
    (review check_98e040e8498d_26 e = success check_98e040e8498d_26.mode ↔
      e.scope check_98e040e8498d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_26 e = .yes ∧ e.actionRecord check_98e040e8498d_26.action = .yes) ∧
    (review check_98e040e8498d_26 e = .unused ↔
      e.scope check_98e040e8498d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_26 e, unused_iff check_98e040e8498d_26 e⟩
example : tests check_98e040e8498d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十八条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_98e040e8498d_28 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_98e040e8498d_28 (e : Evidence) :
    (review check_98e040e8498d_28 e = success check_98e040e8498d_28.mode ↔
      e.scope check_98e040e8498d_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_28 e = .yes ∧ e.actionRecord check_98e040e8498d_28.action = .yes) ∧
    (review check_98e040e8498d_28 e = .unused ↔
      e.scope check_98e040e8498d_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_28 e, unused_iff check_98e040e8498d_28 e⟩
example : tests check_98e040e8498d_28 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十九条（节选）　常务委员会认为必要的时候，可以组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_98e040e8498d_29 : Rule :=
  ⟨"常务委员会认为必要的时候，", "组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_98e040e8498d_29 (e : Evidence) :
    (review check_98e040e8498d_29 e = success check_98e040e8498d_29.mode ↔
      e.scope check_98e040e8498d_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_29 e = .yes ∧ e.actionRecord check_98e040e8498d_29.action = .yes) ∧
    (review check_98e040e8498d_29 e = .unused ↔
      e.scope check_98e040e8498d_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_29 e, unused_iff check_98e040e8498d_29 e⟩
example : tests check_98e040e8498d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十二条（节选）　主任会议可以决定将报告交有关专门委员会审议，提出意见。
可选行为记录
-/
def check_98e040e8498d_32 : Rule :=
  ⟨"主任会议", "决定将报告交有关专门委员会审议，提出意见", .ordinary⟩
theorem rule_98e040e8498d_32 (e : Evidence) :
    (review check_98e040e8498d_32 e = success check_98e040e8498d_32.mode ↔
      e.scope check_98e040e8498d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_32 e = .yes ∧ e.actionRecord check_98e040e8498d_32.action = .yes) ∧
    (review check_98e040e8498d_32 e = .unused ↔
      e.scope check_98e040e8498d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_32 e, unused_iff check_98e040e8498d_32 e⟩
example : tests check_98e040e8498d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十三条（节选）　省人民政府向常务委员会作专项工作报告，由其负责人到会报告，也可以委托有关部门或者单位主要负责人到会报告。
可选委托记录
-/
def check_98e040e8498d_33 : Rule :=
  ⟨"省人民政府向常务委员会作专项工作报告，由其负责人到会报告，也", "委托有关部门或者单位主要负责人到会报告", .delegate⟩
theorem rule_98e040e8498d_33 (e : Evidence) :
    (review check_98e040e8498d_33 e = success check_98e040e8498d_33.mode ↔
      e.scope check_98e040e8498d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_33 e = .yes ∧ e.actionRecord check_98e040e8498d_33.action = .yes) ∧
    (review check_98e040e8498d_33 e = .unused ↔
      e.scope check_98e040e8498d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_33 e, unused_iff check_98e040e8498d_33 e⟩
example : tests check_98e040e8498d_33 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十一条（节选）　根据常务委员会年度工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_98e040e8498d_41 : Rule :=
  ⟨"根据常务委员会年度工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_98e040e8498d_41 (e : Evidence) :
    (review check_98e040e8498d_41 e = success check_98e040e8498d_41.mode ↔
      e.scope check_98e040e8498d_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_41 e = .yes ∧ e.actionRecord check_98e040e8498d_41.action = .yes) ∧
    (review check_98e040e8498d_41 e = .unused ↔
      e.scope check_98e040e8498d_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_41 e, unused_iff check_98e040e8498d_41 e⟩
example : tests check_98e040e8498d_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十九条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_98e040e8498d_49 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_98e040e8498d_49 (e : Evidence) :
    (review check_98e040e8498d_49 e = success check_98e040e8498d_49.mode ↔
      e.scope check_98e040e8498d_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_98e040e8498d_49 e = .yes ∧ e.actionRecord check_98e040e8498d_49.action = .yes) ∧
    (review check_98e040e8498d_49 e = .unused ↔
      e.scope check_98e040e8498d_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_98e040e8498d_49 e, unused_iff check_98e040e8498d_49 e⟩
example : tests check_98e040e8498d_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第八条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，可以组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_12b985e4e692_8 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，", "组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_12b985e4e692_8 (e : Evidence) :
    (review check_12b985e4e692_8 e = success check_12b985e4e692_8.mode ↔
      e.scope check_12b985e4e692_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12b985e4e692_8 e = .yes ∧ e.actionRecord check_12b985e4e692_8.action = .yes) ∧
    (review check_12b985e4e692_8 e = .unused ↔
      e.scope check_12b985e4e692_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12b985e4e692_8 e, unused_iff check_12b985e4e692_8 e⟩
example : tests check_12b985e4e692_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十四条（节选）　秘书处由秘书长和副秘书长若干人组成，可以下设若干工作机构。
可选行为记录
-/
def check_12b985e4e692_14 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，", "下设若干工作机构", .ordinary⟩
theorem rule_12b985e4e692_14 (e : Evidence) :
    (review check_12b985e4e692_14 e = success check_12b985e4e692_14.mode ↔
      e.scope check_12b985e4e692_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12b985e4e692_14 e = .yes ∧ e.actionRecord check_12b985e4e692_14.action = .yes) ∧
    (review check_12b985e4e692_14 e = .unused ↔
      e.scope check_12b985e4e692_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12b985e4e692_14 e, unused_iff check_12b985e4e692_14 e⟩
example : tests check_12b985e4e692_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十三条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_12b985e4e692_53 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_12b985e4e692_53 (e : Evidence) :
    (review check_12b985e4e692_53 e = success check_12b985e4e692_53.mode ↔
      e.scope check_12b985e4e692_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12b985e4e692_53 e = .yes ∧ e.actionRecord check_12b985e4e692_53.action = .yes) ∧
    (review check_12b985e4e692_53 e = .unused ↔
      e.scope check_12b985e4e692_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12b985e4e692_53 e, unused_iff check_12b985e4e692_53 e⟩
example : tests check_12b985e4e692_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十条（节选）　政府设立的研究开发机构、高等院校科技人员经征得本单位同意，可以兼职到企业等从事科技成果转化活动，或者离岗创业。
可选行为记录
-/
def check_b231509666f4_20 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校科技人员经征得本单位同意，", "兼职到企业等从事科技成果转化活动，或者离岗创业", .ordinary⟩
theorem rule_b231509666f4_20 (e : Evidence) :
    (review check_b231509666f4_20 e = success check_b231509666f4_20.mode ↔
      e.scope check_b231509666f4_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b231509666f4_20 e = .yes ∧ e.actionRecord check_b231509666f4_20.action = .yes) ∧
    (review check_b231509666f4_20 e = .unused ↔
      e.scope check_b231509666f4_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b231509666f4_20 e, unused_iff check_b231509666f4_20 e⟩
example : tests check_b231509666f4_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十八条（节选）　地方性法规制定机关在立法后评估工作中，可以根据需要邀请人大代表、政府相关部门、高等院校、科研机构、社会团体等单位及专家学者参与。
可选行为记录
-/
def check_cd1a8c50214a_18 : Rule :=
  ⟨"地方性法规制定机关在立法后评估工作中，", "根据需要邀请人大代表、政府相关部门、高等院校、科研机构、社会团体等单位及专家学者参与", .ordinary⟩
theorem rule_cd1a8c50214a_18 (e : Evidence) :
    (review check_cd1a8c50214a_18 e = success check_cd1a8c50214a_18.mode ↔
      e.scope check_cd1a8c50214a_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cd1a8c50214a_18 e = .yes ∧ e.actionRecord check_cd1a8c50214a_18.action = .yes) ∧
    (review check_cd1a8c50214a_18 e = .unused ↔
      e.scope check_cd1a8c50214a_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cd1a8c50214a_18 e, unused_iff check_cd1a8c50214a_18 e⟩
example : tests check_cd1a8c50214a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十五条（节选）　本行政区域内的重要立法事项，可以由省人民代表大会有关专门委员会或者常务委员会有关工作机构起草或者组织起草。
可选行为记录
-/
def check_32091514bb1a_25 : Rule :=
  ⟨"本行政区域内的重要立法事项，", "由省人民代表大会有关专门委员会或者常务委员会有关工作机构起草或者组织起草", .ordinary⟩
theorem rule_32091514bb1a_25 (e : Evidence) :
    (review check_32091514bb1a_25 e = success check_32091514bb1a_25.mode ↔
      e.scope check_32091514bb1a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_32091514bb1a_25 e = .yes ∧ e.actionRecord check_32091514bb1a_25.action = .yes) ∧
    (review check_32091514bb1a_25 e = .unused ↔
      e.scope check_32091514bb1a_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_32091514bb1a_25 e, unused_iff check_32091514bb1a_25 e⟩
example : tests check_32091514bb1a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十六条（节选）　专业性较强、内容较复杂的立法事项，起草单位可以吸收相关领域的专家参与起草，或者委托专家、教学科研单位、社会组织起草。
可选行为记录
-/
def check_32091514bb1a_26 : Rule :=
  ⟨"专业性较强、内容较复杂的立法事项，起草单位", "吸收相关领域的专家参与起草，或者委托专家、教学科研单位、社会组织起草", .ordinary⟩
theorem rule_32091514bb1a_26 (e : Evidence) :
    (review check_32091514bb1a_26 e = success check_32091514bb1a_26.mode ↔
      e.scope check_32091514bb1a_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_32091514bb1a_26 e = .yes ∧ e.actionRecord check_32091514bb1a_26.action = .yes) ∧
    (review check_32091514bb1a_26 e = .unused ↔
      e.scope check_32091514bb1a_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_32091514bb1a_26 e, unused_iff check_32091514bb1a_26 e⟩
example : tests check_32091514bb1a_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十五条（节选）　省人民代表大会有关专门委员会可以根据省人民代表大会或者常务委员会每次会议审议情况和有关方面意见，对涉及本委员会有关的法规案提出意见，并印发代表大会或者常务委员会会议。
可选行为记录
-/
def check_32091514bb1a_45 : Rule :=
  ⟨"省人民代表大会有关专门委员会", "根据省人民代表大会或者常务委员会每次会议审议情况和有关方面意见，对涉及本委员会有关的法规案提出意见，并印发代表大会或者常务委员会会议", .ordinary⟩
theorem rule_32091514bb1a_45 (e : Evidence) :
    (review check_32091514bb1a_45 e = success check_32091514bb1a_45.mode ↔
      e.scope check_32091514bb1a_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_32091514bb1a_45 e = .yes ∧ e.actionRecord check_32091514bb1a_45.action = .yes) ∧
    (review check_32091514bb1a_45 e = .unused ↔
      e.scope check_32091514bb1a_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_32091514bb1a_45 e, unused_iff check_32091514bb1a_45 e⟩
example : tests check_32091514bb1a_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十二条（节选）　选举县级以下人民代表大会代表时，选举大会、投票站由选举委员会成员主持，也可以由选举委员会委托选区领导小组成员主持。
可选行为记录
-/
def check_c41837ddbaee_42 : Rule :=
  ⟨"选举县级以下人民代表大会代表时，选举大会、投票站由选举委员会成员主持，也", "由选举委员会委托选区领导小组成员主持", .ordinary⟩
theorem rule_c41837ddbaee_42 (e : Evidence) :
    (review check_c41837ddbaee_42 e = success check_c41837ddbaee_42.mode ↔
      e.scope check_c41837ddbaee_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c41837ddbaee_42 e = .yes ∧ e.actionRecord check_c41837ddbaee_42.action = .yes) ∧
    (review check_c41837ddbaee_42 e = .unused ↔
      e.scope check_c41837ddbaee_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c41837ddbaee_42 e, unused_iff check_c41837ddbaee_42 e⟩
example : tests check_c41837ddbaee_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十六条（节选）　特殊情况下，经省防汛指挥机构同意，县级以上人民政府防汛指挥机构根据汛情及气候异常变化情况，可以宣布提前或者延长本行政区域内的汛期时间。
可选行为记录
-/
def check_1f2c3ed51a00_26 : Rule :=
  ⟨"特殊情况下，经省防汛指挥机构同意，县级以上人民政府防汛指挥机构根据汛情及气候异常变化情况，", "宣布提前或者延长本行政区域内的汛期时间", .ordinary⟩
theorem rule_1f2c3ed51a00_26 (e : Evidence) :
    (review check_1f2c3ed51a00_26 e = success check_1f2c3ed51a00_26.mode ↔
      e.scope check_1f2c3ed51a00_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1f2c3ed51a00_26 e = .yes ∧ e.actionRecord check_1f2c3ed51a00_26.action = .yes) ∧
    (review check_1f2c3ed51a00_26 e = .unused ↔
      e.scope check_1f2c3ed51a00_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1f2c3ed51a00_26 e, unused_iff check_1f2c3ed51a00_26 e⟩
example : tests check_1f2c3ed51a00_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第十四条（节选）　各类创新主体可以依托重大科技基础设施，开展基础研究和科技交流合作。
可选行为记录
-/
def check_f2dfcc3c08bb_14 : Rule :=
  ⟨"各类创新主体", "依托重大科技基础设施，开展基础研究和科技交流合作", .ordinary⟩
theorem rule_f2dfcc3c08bb_14 (e : Evidence) :
    (review check_f2dfcc3c08bb_14 e = success check_f2dfcc3c08bb_14.mode ↔
      e.scope check_f2dfcc3c08bb_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f2dfcc3c08bb_14 e = .yes ∧ e.actionRecord check_f2dfcc3c08bb_14.action = .yes) ∧
    (review check_f2dfcc3c08bb_14 e = .unused ↔
      e.scope check_f2dfcc3c08bb_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f2dfcc3c08bb_14 e, unused_iff check_f2dfcc3c08bb_14 e⟩
example : tests check_f2dfcc3c08bb_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十九条（节选）　用人单位可以按照国家、本省有关规定和本单位实际，建立以创新能力、质量、实效、实际贡献等为导向的科学技术人才评价体系。
可选行为记录
-/
def check_f2dfcc3c08bb_39 : Rule :=
  ⟨"用人单位", "按照国家、本省有关规定和本单位实际，建立以创新能力、质量、实效、实际贡献等为导向的科学技术人才评价体系", .ordinary⟩
theorem rule_f2dfcc3c08bb_39 (e : Evidence) :
    (review check_f2dfcc3c08bb_39 e = success check_f2dfcc3c08bb_39.mode ↔
      e.scope check_f2dfcc3c08bb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f2dfcc3c08bb_39 e = .yes ∧ e.actionRecord check_f2dfcc3c08bb_39.action = .yes) ∧
    (review check_f2dfcc3c08bb_39 e = .unused ↔
      e.scope check_f2dfcc3c08bb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f2dfcc3c08bb_39 e, unused_iff check_f2dfcc3c08bb_39 e⟩
example : tests check_f2dfcc3c08bb_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第四十二条（节选）　县级以上人民政府依据本条例的规定，可以制定相关管理办法。
可选行为记录
-/
def check_49d6357abb60_42 : Rule :=
  ⟨"县级以上人民政府依据本条例的规定，", "制定相关管理办法", .ordinary⟩
theorem rule_49d6357abb60_42 (e : Evidence) :
    (review check_49d6357abb60_42 e = success check_49d6357abb60_42.mode ↔
      e.scope check_49d6357abb60_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_49d6357abb60_42 e = .yes ∧ e.actionRecord check_49d6357abb60_42.action = .yes) ∧
    (review check_49d6357abb60_42 e = .unused ↔
      e.scope check_49d6357abb60_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_49d6357abb60_42 e, unused_iff check_49d6357abb60_42 e⟩
example : tests check_49d6357abb60_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
