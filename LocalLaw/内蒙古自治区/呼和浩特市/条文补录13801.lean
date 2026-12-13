import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十四条（节选）　代表专题调研应当突出问题导向和目标导向，深入实际、深入基层、深入群众调查了解情况，认真研究，提出对策建议，推动问题解决。
适用语境与履行义务
-/
def check_271db2382d6f_14 : Rule :=
  ⟨"代表专题调研", "代表专题调研", "", "突出问题导向和目标导向，深入实际、深入基层、深入群众调查了解情况，认真研究，提出对策建议，推动问题解决", .duty⟩
theorem rule_271db2382d6f_14 (e : Evidence) :
    review check_271db2382d6f_14 e = outcome check_271db2382d6f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_271db2382d6f_14.context = .yes ∧ e.party check_271db2382d6f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_271db2382d6f_14.action = .yes ∧ qualification check_271db2382d6f_14 e = .yes :=
  review_iff check_271db2382d6f_14 e
example : tests check_271db2382d6f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十八条（节选）　常务委员会表决任免案，采取无记名方式逐人表决，根据情况也可以合并表决。
适用语境与选择办理
-/
def check_225dcff0277c_38 : Rule :=
  ⟨"常务委员会表决任免案，采取无记名方式逐人表决", "根据情况也", "", "合并表决", .choice⟩
theorem rule_225dcff0277c_38 (e : Evidence) :
    review check_225dcff0277c_38 e = outcome check_225dcff0277c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_225dcff0277c_38.context = .yes ∧ e.party check_225dcff0277c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_225dcff0277c_38.action = .yes ∧ qualification check_225dcff0277c_38 e = .yes :=
  review_iff check_225dcff0277c_38 e
example : tests check_225dcff0277c_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第三条（节选）　任何单位和个人都有权对污染供水水源、损害供水设施和违法用水的行为进行制止和举报。
适用语境与行使权利
-/
def check_b3d531296679_3 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "对污染供水水源、损害供水设施和违法用水的行为进行制止和举报", .right⟩
theorem rule_b3d531296679_3 (e : Evidence) :
    review check_b3d531296679_3 e = outcome check_b3d531296679_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3d531296679_3.context = .yes ∧ e.party check_b3d531296679_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3d531296679_3.action = .yes ∧ qualification check_b3d531296679_3 e = .yes :=
  review_iff check_b3d531296679_3 e
example : tests check_b3d531296679_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二十条（节选）　供热单位对供热行政主管部门要求其供热的范围内的热用户必须提供供热服务。
适用语境与履行义务
-/
def check_56ef24c27cfe_20 : Rule :=
  ⟨"供热单位对供热行政主管部门要求其供热的范围内的热用户", "供热单位对供热行政主管部门要求其供热的范围内的热用户", "", "提供供热服务", .duty⟩
theorem rule_56ef24c27cfe_20 (e : Evidence) :
    review check_56ef24c27cfe_20 e = outcome check_56ef24c27cfe_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ef24c27cfe_20.context = .yes ∧ e.party check_56ef24c27cfe_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ef24c27cfe_20.action = .yes ∧ qualification check_56ef24c27cfe_20 e = .yes :=
  review_iff check_56ef24c27cfe_20 e
example : tests check_56ef24c27cfe_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第五条（节选）　住房城乡建设主管部门及其工作人员要依法履行职责，接受社会监督，保护当事人的合法权益，任何单位和个人有权对其违法行为进行举报。
适用语境与行使权利
-/
def check_fc7e751185bc_5 : Rule :=
  ⟨"住房城乡建设主管部门及其工作人员要依法履行职责，接受社会监督，保护当事人的合法权益", "任何单位和个人", "", "对其违法行为进行举报", .right⟩
theorem rule_fc7e751185bc_5 (e : Evidence) :
    review check_fc7e751185bc_5 e = outcome check_fc7e751185bc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc7e751185bc_5.context = .yes ∧ e.party check_fc7e751185bc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc7e751185bc_5.action = .yes ∧ qualification check_fc7e751185bc_5 e = .yes :=
  review_iff check_fc7e751185bc_5 e
example : tests check_fc7e751185bc_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十五条（节选）　列入文物保护的非国有建筑物不得抵押给外国人。
适用语境与禁止行为
-/
def check_fc7e751185bc_15 : Rule :=
  ⟨"列入文物保护的非国有建筑物", "列入文物保护的非国有建筑物", "", "抵押给外国人", .ban⟩
theorem rule_fc7e751185bc_15 (e : Evidence) :
    review check_fc7e751185bc_15 e = outcome check_fc7e751185bc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc7e751185bc_15.context = .yes ∧ e.party check_fc7e751185bc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc7e751185bc_15.action = .yes ∧ qualification check_fc7e751185bc_15 e = .yes :=
  review_iff check_fc7e751185bc_15 e
example : tests check_fc7e751185bc_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十九条（节选）　城市道路与铁路、公路平交道口的衔接应当平顺。
适用语境与履行义务
-/
def check_096d2dc21377_19 : Rule :=
  ⟨"城市道路与铁路、公路平交道口的衔接", "城市道路与铁路、公路平交道口的衔接", "", "平顺", .duty⟩
theorem rule_096d2dc21377_19 (e : Evidence) :
    review check_096d2dc21377_19 e = outcome check_096d2dc21377_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_096d2dc21377_19.context = .yes ∧ e.party check_096d2dc21377_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_096d2dc21377_19.action = .yes ∧ qualification check_096d2dc21377_19 e = .yes :=
  review_iff check_096d2dc21377_19 e
example : tests check_096d2dc21377_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十一条（节选）　对工会提出的意见，应当及时研究，给予答复。
适用语境与履行义务
-/
def check_267bdf562330_21 : Rule :=
  ⟨"对工会提出的意见", "对工会提出的意见", "", "及时研究，给予答复", .duty⟩
theorem rule_267bdf562330_21 (e : Evidence) :
    review check_267bdf562330_21 e = outcome check_267bdf562330_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_267bdf562330_21.context = .yes ∧ e.party check_267bdf562330_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_267bdf562330_21.action = .yes ∧ qualification check_267bdf562330_21 e = .yes :=
  review_iff check_267bdf562330_21 e
example : tests check_267bdf562330_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第十八条（节选）　交通运输主管部门应当派工作人员驻站对出租汽车经营秩序进行监督管理。
适用语境与履行义务
-/
def check_36f1bc958b6e_18 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "", "派工作人员驻站对出租汽车经营秩序进行监督管理", .duty⟩
theorem rule_36f1bc958b6e_18 (e : Evidence) :
    review check_36f1bc958b6e_18 e = outcome check_36f1bc958b6e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_36f1bc958b6e_18.context = .yes ∧ e.party check_36f1bc958b6e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36f1bc958b6e_18.action = .yes ∧ qualification check_36f1bc958b6e_18 e = .yes :=
  review_iff check_36f1bc958b6e_18 e
example : tests check_36f1bc958b6e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十一条（节选）　招标投标交易平台应当采取有效措施，验证初始录入信息的真实性，并确保招标投标全过程的数据电文不被篡改、不遗漏和可追溯。
适用语境与履行义务
-/
def check_ec59706402f5_31 : Rule :=
  ⟨"招标投标交易平台", "招标投标交易平台", "", "采取有效措施，验证初始录入信息的真实性，并确保招标投标全过程的数据电文不被篡改、不遗漏和可追溯", .duty⟩
theorem rule_ec59706402f5_31 (e : Evidence) :
    review check_ec59706402f5_31 e = outcome check_ec59706402f5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec59706402f5_31.context = .yes ∧ e.party check_ec59706402f5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec59706402f5_31.action = .yes ∧ qualification check_ec59706402f5_31 e = .yes :=
  review_iff check_ec59706402f5_31 e
example : tests check_ec59706402f5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第十条（节选）　零售经营者主要负责人经过安全培训合格，销售人员应当经过安全知识教育。
适用语境与履行义务
-/
def check_f589ed6a6f43_10 : Rule :=
  ⟨"零售经营者主要负责人经过安全培训合格", "销售人员", "", "经过安全知识教育", .duty⟩
theorem rule_f589ed6a6f43_10 (e : Evidence) :
    review check_f589ed6a6f43_10 e = outcome check_f589ed6a6f43_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f589ed6a6f43_10.context = .yes ∧ e.party check_f589ed6a6f43_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f589ed6a6f43_10.action = .yes ∧ qualification check_f589ed6a6f43_10 e = .yes :=
  review_iff check_f589ed6a6f43_10 e
example : tests check_f589ed6a6f43_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二条（节选）　本市行政区域内的任何单位和个人,均应当遵守本条例。
适用语境与履行义务
-/
def check_0efe65f382f1_2 : Rule :=
  ⟨"本市行政区域内的任何单位和个人,均", "本市行政区域内的任何单位和个人,均", "", "遵守本条例", .duty⟩
theorem rule_0efe65f382f1_2 (e : Evidence) :
    review check_0efe65f382f1_2 e = outcome check_0efe65f382f1_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efe65f382f1_2.context = .yes ∧ e.party check_0efe65f382f1_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efe65f382f1_2.action = .yes ∧ qualification check_0efe65f382f1_2 e = .yes :=
  review_iff check_0efe65f382f1_2 e
example : tests check_0efe65f382f1_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第十二条（节选）　市和旗县区爱卫会应当创新丰富爱国卫生月活动内容和方式，每年确定一个主题，推动解决社会关注、群众关心的突出卫生问题。
适用语境与履行义务
-/
def check_0efe65f382f1_12 : Rule :=
  ⟨"市和旗县区爱卫会", "市和旗县区爱卫会", "", "创新丰富爱国卫生月活动内容和方式，每年确定一个主题，推动解决社会关注、群众关心的突出卫生问题", .duty⟩
theorem rule_0efe65f382f1_12 (e : Evidence) :
    review check_0efe65f382f1_12 e = outcome check_0efe65f382f1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efe65f382f1_12.context = .yes ∧ e.party check_0efe65f382f1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efe65f382f1_12.action = .yes ∧ qualification check_0efe65f382f1_12 e = .yes :=
  review_iff check_0efe65f382f1_12 e
example : tests check_0efe65f382f1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十三条（节选）　街道办事处不得将自身职责范围工作事项派交居民委员会承担。
适用语境与禁止行为
-/
def check_f0d140b1bfe4_13 : Rule :=
  ⟨"街道办事处", "街道办事处", "", "将自身职责范围工作事项派交居民委员会承担", .ban⟩
theorem rule_f0d140b1bfe4_13 (e : Evidence) :
    review check_f0d140b1bfe4_13 e = outcome check_f0d140b1bfe4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d140b1bfe4_13.context = .yes ∧ e.party check_f0d140b1bfe4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d140b1bfe4_13.action = .yes ∧ qualification check_f0d140b1bfe4_13 e = .yes :=
  review_iff check_f0d140b1bfe4_13 e
example : tests check_f0d140b1bfe4_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十九条（节选）　管委会应当创新留用地和闲置低效用地开发利用机制，通过改造旧厂房、旧村庄，空间置换，收购储备，引资二次开发等方式，拓展产业发展空间。
适用语境与履行义务
-/
def check_0cf026b22bab_19 : Rule :=
  ⟨"管委会", "管委会", "", "创新留用地和闲置低效用地开发利用机制，通过改造旧厂房、旧村庄，空间置换，收购储备，引资二次开发等方式，拓展产业发展空间", .duty⟩
theorem rule_0cf026b22bab_19 (e : Evidence) :
    review check_0cf026b22bab_19 e = outcome check_0cf026b22bab_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cf026b22bab_19.context = .yes ∧ e.party check_0cf026b22bab_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cf026b22bab_19.action = .yes ∧ qualification check_0cf026b22bab_19 e = .yes :=
  review_iff check_0cf026b22bab_19 e
example : tests check_0cf026b22bab_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
