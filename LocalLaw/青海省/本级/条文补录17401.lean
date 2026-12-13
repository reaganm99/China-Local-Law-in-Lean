import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二十条（节选）　年老体弱不便于参加代表小组活动的，可以不参加，每组推选1至2名召集人，负责组织代表小组活动。
条件或办理时点对应的完整前件与可选分支
-/
def check_aab7dead4818_20 : Rule :=
  ⟨"年老体弱不便于参加代表小组活动的", "可以不参加，每组推选1至2名召集人，负责组织代表小组活动", .option⟩
theorem rule_aab7dead4818_20 (e : Evidence) :
    applyRule check_aab7dead4818_20 e = result check_aab7dead4818_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aab7dead4818_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aab7dead4818_20.response = .yes :=
  triggered_iff check_aab7dead4818_20 e
example : tests check_aab7dead4818_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十五条（节选）　主席团第一次会议由省人民代表大会常务委员会主任或者受委托的副主任召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b84ce2eb02a2_15 : Rule :=
  ⟨"主席团第一次会议由省人民代表大会常务委员会主任或者受委托的副主任召集并主持，会议推选主席团常务主席后", "由主席团常务主席主持", .assignment⟩
theorem rule_b84ce2eb02a2_15 (e : Evidence) :
    applyRule check_b84ce2eb02a2_15 e = result check_b84ce2eb02a2_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b84ce2eb02a2_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b84ce2eb02a2_15.response = .yes :=
  triggered_iff check_b84ce2eb02a2_15 e
example : tests check_b84ce2eb02a2_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b889432c816e_26 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_b889432c816e_26 (e : Evidence) :
    applyRule check_b889432c816e_26 e = result check_b889432c816e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b889432c816e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b889432c816e_26.response = .yes :=
  triggered_iff check_b889432c816e_26 e
example : tests check_b889432c816e_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b889432c816e_28 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_b889432c816e_28 (e : Evidence) :
    applyRule check_b889432c816e_28 e = result check_b889432c816e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b889432c816e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b889432c816e_28.response = .yes :=
  triggered_iff check_b889432c816e_28 e
example : tests check_b889432c816e_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四十一条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8259e09b21f0_41 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_8259e09b21f0_41 (e : Evidence) :
    applyRule check_8259e09b21f0_41 e = result check_8259e09b21f0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8259e09b21f0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8259e09b21f0_41.response = .yes :=
  triggered_iff check_8259e09b21f0_41 e
example : tests check_8259e09b21f0_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第二十九条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_b29b9a103b77_29 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_b29b9a103b77_29 (e : Evidence) :
    applyRule check_b29b9a103b77_29 e = result check_b29b9a103b77_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b29b9a103b77_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b29b9a103b77_29.response = .yes :=
  triggered_iff check_b29b9a103b77_29 e
example : tests check_b29b9a103b77_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第二十条（节选）　违反本条例规定，未按照地震安全性评价报告确定的抗震设防要求进行抗震设计的，或者未按照抗震设计进行施工的，由县级以上人民政府负责管理地震工作的部门或者机构责令限期改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7fb85d647a08_20 : Rule :=
  ⟨"违反本条例规定，未按照地震安全性评价报告确定的抗震设防要求进行抗震设计的，或者未按照抗震设计进行施工的", "由县级以上人民政府负责管理地震工作的部门或者机构责令限期改正", .assignment⟩
theorem rule_7fb85d647a08_20 (e : Evidence) :
    applyRule check_7fb85d647a08_20 e = result check_7fb85d647a08_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fb85d647a08_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fb85d647a08_20.response = .yes :=
  triggered_iff check_7fb85d647a08_20 e
example : tests check_7fb85d647a08_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第二十九条（节选）　情节严重的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员给予处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cb302f924219_29 : Rule :=
  ⟨"情节严重的", "由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员给予处分", .assignment⟩
theorem rule_cb302f924219_29 (e : Evidence) :
    applyRule check_cb302f924219_29 e = result check_cb302f924219_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb302f924219_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb302f924219_29.response = .yes :=
  triggered_iff check_cb302f924219_29 e
example : tests check_cb302f924219_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十五条（节选）　情节严重的，由安全生产监督管理部门提请县级以上人民政府责令停产整顿；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_92ee84967417_35 : Rule :=
  ⟨"情节严重的", "由安全生产监督管理部门提请县级以上人民政府责令停产整顿", .assignment⟩
theorem rule_92ee84967417_35 (e : Evidence) :
    applyRule check_92ee84967417_35 e = result check_92ee84967417_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92ee84967417_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92ee84967417_35.response = .yes :=
  triggered_iff check_92ee84967417_35 e
example : tests check_92ee84967417_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第五条（节选）　经过两个以上州（市）的，由省公安厅主管。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_50a0708a700a_5 : Rule :=
  ⟨"经过两个以上州（市）的", "由省公安厅主管", .assignment⟩
theorem rule_50a0708a700a_5 (e : Evidence) :
    applyRule check_50a0708a700a_5 e = result check_50a0708a700a_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50a0708a700a_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50a0708a700a_5.response = .yes :=
  triggered_iff check_50a0708a700a_5 e
example : tests check_50a0708a700a_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十九条（节选）　违反本条例规定，在高速公路隔离栅以内行走和逗留的，由公安机关交通管理部门处以警告或者五十元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_32250ed8d37c_49 : Rule :=
  ⟨"违反本条例规定，在高速公路隔离栅以内行走和逗留的", "由公安机关交通管理部门处以警告或者五十元罚款", .assignment⟩
theorem rule_32250ed8d37c_49 (e : Evidence) :
    applyRule check_32250ed8d37c_49 e = result check_32250ed8d37c_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32250ed8d37c_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32250ed8d37c_49.response = .yes :=
  triggered_iff check_32250ed8d37c_49 e
example : tests check_32250ed8d37c_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
