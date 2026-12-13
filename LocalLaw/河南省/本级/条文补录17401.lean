import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十二条（节选）　游行在行进中遇有发生重大事故、交通阻塞、重大治安、刑事案件或者其他不可预料的情况，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线，并及时通知游行的负责人。
条件或办理时点对应的完整前件与行权分支
-/
def check_8fdd60fcc0de_22 : Rule :=
  ⟨"游行在行进中遇有发生重大事故、交通阻塞、重大治安、刑事案件或者其他不可预料的情况，不能按照许可的路线行进时", "人民警察现场负责人有权改变游行队伍的行进路线，并及时通知游行的负责人", .right⟩
theorem rule_8fdd60fcc0de_22 (e : Evidence) :
    applyRule check_8fdd60fcc0de_22 e = result check_8fdd60fcc0de_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fdd60fcc0de_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fdd60fcc0de_22.response = .yes :=
  triggered_iff check_8fdd60fcc0de_22 e
example : tests check_8fdd60fcc0de_22 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第十七条（节选）　违反治安管理的，按照《中华人民共和国治安管理处罚法》处罚；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3cac3d42e318_17 : Rule :=
  ⟨"违反治安管理的", "按照《中华人民共和国治安管理处罚法》处罚", .referral⟩
theorem rule_3cac3d42e318_17 (e : Evidence) :
    applyRule check_3cac3d42e318_17 e = result check_3cac3d42e318_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cac3d42e318_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cac3d42e318_17.response = .yes :=
  triggered_iff check_3cac3d42e318_17 e
example : tests check_3cac3d42e318_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第五十八条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b66457cdcfc8_58 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_b66457cdcfc8_58 (e : Evidence) :
    applyRule check_b66457cdcfc8_58 e = result check_b66457cdcfc8_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b66457cdcfc8_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b66457cdcfc8_58.response = .yes :=
  triggered_iff check_b66457cdcfc8_58 e
example : tests check_b66457cdcfc8_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第二十二条（节选）　研究院所人员依托医院管理的，由所在医院保障其享受医院同层次人员的工资和绩效薪酬待遇；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_724feb0f9d73_22 : Rule :=
  ⟨"研究院所人员依托医院管理的", "由所在医院保障其享受医院同层次人员的工资和绩效薪酬待遇", .assignment⟩
theorem rule_724feb0f9d73_22 (e : Evidence) :
    applyRule check_724feb0f9d73_22 e = result check_724feb0f9d73_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_724feb0f9d73_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_724feb0f9d73_22.response = .yes :=
  triggered_iff check_724feb0f9d73_22 e
example : tests check_724feb0f9d73_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十八条（节选）　设区的市的地方性法规与省人民代表大会及其常务委员会新制定的地方性法规不一致时，适用省人民代表大会及其常务委员会新制定的地方性法规。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_8f72b9c1c125_88 : Rule :=
  ⟨"设区的市的地方性法规与省人民代表大会及其常务委员会新制定的地方性法规不一致时", "适用省人民代表大会及其常务委员会新制定的地方性法规", .referral⟩
theorem rule_8f72b9c1c125_88 (e : Evidence) :
    applyRule check_8f72b9c1c125_88 e = result check_8f72b9c1c125_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f72b9c1c125_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f72b9c1c125_88.response = .yes :=
  triggered_iff check_8f72b9c1c125_88 e
example : tests check_8f72b9c1c125_88 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第六十二条（节选）　构成犯罪的，依照刑法有关规定追究刑事责任。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7112b0c8b543_62 : Rule :=
  ⟨"构成犯罪的", "依照刑法有关规定追究刑事责任", .referral⟩
theorem rule_7112b0c8b543_62 (e : Evidence) :
    applyRule check_7112b0c8b543_62 e = result check_7112b0c8b543_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7112b0c8b543_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7112b0c8b543_62.response = .yes :=
  triggered_iff check_7112b0c8b543_62 e
example : tests check_7112b0c8b543_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十六条（节选）　情节严重的，可以并处违法所得5倍以下的罚款或者同类等量合格动物、动物产品货值等值的罚款。
条件或办理时点对应的完整前件与可选分支
-/
def check_7cfaf9c5b680_36 : Rule :=
  ⟨"情节严重的", "可以并处违法所得5倍以下的罚款或者同类等量合格动物、动物产品货值等值的罚款", .option⟩
theorem rule_7cfaf9c5b680_36 (e : Evidence) :
    applyRule check_7cfaf9c5b680_36 e = result check_7cfaf9c5b680_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfaf9c5b680_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfaf9c5b680_36.response = .yes :=
  triggered_iff check_7cfaf9c5b680_36 e
example : tests check_7cfaf9c5b680_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第五条（节选）　合同另有约定的，按合同约定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e22dfacb51db_5 : Rule :=
  ⟨"合同另有约定的", "按合同约定执行", .referral⟩
theorem rule_e22dfacb51db_5 (e : Evidence) :
    applyRule check_e22dfacb51db_5 e = result check_e22dfacb51db_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e22dfacb51db_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e22dfacb51db_5.response = .yes :=
  triggered_iff check_e22dfacb51db_5 e
example : tests check_e22dfacb51db_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第六十一条（节选）　拒不改正的，由有关机关对负有责任的领导人员和直接责任人员依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_072672fd3846_61 : Rule :=
  ⟨"拒不改正的", "由有关机关对负有责任的领导人员和直接责任人员依法给予处分", .assignment⟩
theorem rule_072672fd3846_61 (e : Evidence) :
    applyRule check_072672fd3846_61 e = result check_072672fd3846_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_072672fd3846_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_072672fd3846_61.response = .yes :=
  triggered_iff check_072672fd3846_61 e
example : tests check_072672fd3846_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十条（节选）　没有约定或者约定不明的，由各产权人按照其所有的产权建筑面积占建筑总面积的比例承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c61207ddad50_30 : Rule :=
  ⟨"没有约定或者约定不明的", "由各产权人按照其所有的产权建筑面积占建筑总面积的比例承担", .assignment⟩
theorem rule_c61207ddad50_30 (e : Evidence) :
    applyRule check_c61207ddad50_30 e = result check_c61207ddad50_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c61207ddad50_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c61207ddad50_30.response = .yes :=
  triggered_iff check_c61207ddad50_30 e
example : tests check_c61207ddad50_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十八条（节选）　因抢救生命垂危的患者需要紧急输血，且不能取得患者或者其近亲属意见的，经医疗机构负责人或者授权的负责人批准后，可以立即实施输血治疗；
条件或办理时点对应的完整前件与可选分支
-/
def check_0b11df94ac09_28 : Rule :=
  ⟨"因抢救生命垂危的患者需要紧急输血，且不能取得患者或者其近亲属意见的，经医疗机构负责人或者授权的负责人批准后", "可以立即实施输血治疗", .option⟩
theorem rule_0b11df94ac09_28 (e : Evidence) :
    applyRule check_0b11df94ac09_28 e = result check_0b11df94ac09_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b11df94ac09_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b11df94ac09_28.response = .yes :=
  triggered_iff check_0b11df94ac09_28 e
example : tests check_0b11df94ac09_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十七条（节选）　未按规定登记、存档的，由上级主管部门责令改正，并对直接负责的主管人员和其他直接责任人员给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_009fc2d4fca4_17 : Rule :=
  ⟨"未按规定登记、存档的", "由上级主管部门责令改正，并对直接负责的主管人员和其他直接责任人员给予处分", .assignment⟩
theorem rule_009fc2d4fca4_17 (e : Evidence) :
    applyRule check_009fc2d4fca4_17 e = result check_009fc2d4fca4_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_009fc2d4fca4_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_009fc2d4fca4_17.response = .yes :=
  triggered_iff check_009fc2d4fca4_17 e
example : tests check_009fc2d4fca4_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十五条（节选）　因见义勇为受伤的人员，在紧急救治期间的医疗费用，无人承担的，由医疗机构垫付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2ddc3bb664dd_15 : Rule :=
  ⟨"因见义勇为受伤的人员，在紧急救治期间的医疗费用，无人承担的", "由医疗机构垫付", .assignment⟩
theorem rule_2ddc3bb664dd_15 (e : Evidence) :
    applyRule check_2ddc3bb664dd_15 e = result check_2ddc3bb664dd_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddc3bb664dd_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddc3bb664dd_15.response = .yes :=
  triggered_iff check_2ddc3bb664dd_15 e
example : tests check_2ddc3bb664dd_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
