import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第五十三条（节选）　拒不改正的，由市建设行政管理部门记入不良信用记录，在企业信用信息系统中予以公示。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1d3b17c1168b_53 : Rule :=
  ⟨"拒不改正的", "由市建设行政管理部门记入不良信用记录，在企业信用信息系统中予以公示", .assignment⟩
theorem rule_1d3b17c1168b_53 (e : Evidence) :
    applyRule check_1d3b17c1168b_53 e = result check_1d3b17c1168b_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3b17c1168b_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3b17c1168b_53.response = .yes :=
  triggered_iff check_1d3b17c1168b_53 e
example : tests check_1d3b17c1168b_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十六条（节选）　触犯刑律，构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6a80de6dc6a8_26 : Rule :=
  ⟨"触犯刑律，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_6a80de6dc6a8_26 (e : Evidence) :
    applyRule check_6a80de6dc6a8_26 e = result check_6a80de6dc6a8_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a80de6dc6a8_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a80de6dc6a8_26.response = .yes :=
  triggered_iff check_6a80de6dc6a8_26 e
example : tests check_6a80de6dc6a8_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第四十条（节选）　拒不改正的，由动物卫生监督机构代行处理，处理费用由违法行为人承担，处一千元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ec363f4c69fb_40 : Rule :=
  ⟨"拒不改正的", "由动物卫生监督机构代行处理，处理费用由违法行为人承担，处一千元罚款", .assignment⟩
theorem rule_ec363f4c69fb_40 (e : Evidence) :
    applyRule check_ec363f4c69fb_40 e = result check_ec363f4c69fb_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec363f4c69fb_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec363f4c69fb_40.response = .yes :=
  triggered_iff check_ec363f4c69fb_40 e
example : tests check_ec363f4c69fb_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第三十九条（节选）　影响市容环境卫生的，由城市管理和综合执法部门依法处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7017398b2769_39 : Rule :=
  ⟨"影响市容环境卫生的", "由城市管理和综合执法部门依法处罚", .assignment⟩
theorem rule_7017398b2769_39 (e : Evidence) :
    applyRule check_7017398b2769_39 e = result check_7017398b2769_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7017398b2769_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7017398b2769_39.response = .yes :=
  triggered_iff check_7017398b2769_39 e
example : tests check_7017398b2769_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十三条（节选）　用户与燃气经营企业另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_a17f0c8551a5_23 : Rule :=
  ⟨"用户与燃气经营企业另有约定的", "从其约定", .referral⟩
theorem rule_a17f0c8551a5_23 (e : Evidence) :
    applyRule check_a17f0c8551a5_23 e = result check_a17f0c8551a5_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a17f0c8551a5_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a17f0c8551a5_23.response = .yes :=
  triggered_iff check_a17f0c8551a5_23 e
example : tests check_a17f0c8551a5_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二十九条（节选）　对因让行执行院前医疗急救任务的120救护车而发生道路交通违法行为的车辆与行人，经核实确认后，公安机关交通管理部门应当依法消除交通违法行为信息。
条件或办理时点对应的完整前件与应办分支
-/
def check_83b81b3316f7_29 : Rule :=
  ⟨"对因让行执行院前医疗急救任务的120救护车而发生道路交通违法行为的车辆与行人，经核实确认后", "公安机关交通管理部门应当依法消除交通违法行为信息", .duty⟩
theorem rule_83b81b3316f7_29 (e : Evidence) :
    applyRule check_83b81b3316f7_29 e = result check_83b81b3316f7_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83b81b3316f7_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83b81b3316f7_29.response = .yes :=
  triggered_iff check_83b81b3316f7_29 e
example : tests check_83b81b3316f7_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
