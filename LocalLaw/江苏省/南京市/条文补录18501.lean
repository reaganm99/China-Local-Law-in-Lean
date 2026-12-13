import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十一条（节选）　国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作出部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_7790d977aa8b_41 : Rule :=
  ⟨"国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作出部分调整的", "市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_7790d977aa8b_41 (e : Evidence) :
    applyRule check_7790d977aa8b_41 e = result check_7790d977aa8b_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7790d977aa8b_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7790d977aa8b_41.response = .yes :=
  triggered_iff check_7790d977aa8b_41 e
example : tests check_7790d977aa8b_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第五十六条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_6b6011b9f5ed_56 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的", "从其规定", .referral⟩
theorem rule_6b6011b9f5ed_56 (e : Evidence) :
    applyRule check_6b6011b9f5ed_56 e = result check_6b6011b9f5ed_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b6011b9f5ed_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b6011b9f5ed_56.response = .yes :=
  triggered_iff check_6b6011b9f5ed_56 e
example : tests check_6b6011b9f5ed_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十六条（节选）　有下列行为之一的，由市、县（区）档案行政管理部门责令限期改正。
按条内指引核对完整前件与指定办理分支
-/
def check_9e9aaedc9ae2_26 : Rule :=
  ⟨"有下列行为之一的", "由市、县（区）档案行政管理部门责令限期改正", .assignment⟩
theorem rule_9e9aaedc9ae2_26 (e : Evidence) :
    applyRule check_9e9aaedc9ae2_26 e = result check_9e9aaedc9ae2_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e9aaedc9ae2_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e9aaedc9ae2_26.response = .yes :=
  triggered_iff check_9e9aaedc9ae2_26 e
example : tests check_9e9aaedc9ae2_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十七条（节选）　违反本条例规定，法律、法规规定应当予以处罚的，按其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_70f6535ed6b5_27 : Rule :=
  ⟨"违反本条例规定，法律、法规规定应当予以处罚的", "按其规定执行", .referral⟩
theorem rule_70f6535ed6b5_27 (e : Evidence) :
    applyRule check_70f6535ed6b5_27 e = result check_70f6535ed6b5_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70f6535ed6b5_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70f6535ed6b5_27.response = .yes :=
  triggered_iff check_70f6535ed6b5_27 e
example : tests check_70f6535ed6b5_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五十七条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_6713cf1183f8_57 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理行政执法部门行使的", "从其规定", .referral⟩
theorem rule_6713cf1183f8_57 (e : Evidence) :
    applyRule check_6713cf1183f8_57 e = result check_6713cf1183f8_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6713cf1183f8_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6713cf1183f8_57.response = .yes :=
  triggered_iff check_6713cf1183f8_57 e
example : tests check_6713cf1183f8_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十七条（节选）　其他车辆和行人有条件让行而拒不让行的，市急救中心、急救网络医院可以将阻碍救护车通行的情形通过视频记录固定证据，交由公安机关依法处理；
按条内指引核对完整前件与可选分支
-/
def check_fffddb5d76b9_37 : Rule :=
  ⟨"其他车辆和行人有条件让行而拒不让行的", "市急救中心、急救网络医院可以将阻碍救护车通行的情形通过视频记录固定证据，交由公安机关依法处理", .option⟩
theorem rule_fffddb5d76b9_37 (e : Evidence) :
    applyRule check_fffddb5d76b9_37 e = result check_fffddb5d76b9_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fffddb5d76b9_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fffddb5d76b9_37.response = .yes :=
  triggered_iff check_fffddb5d76b9_37 e
example : tests check_fffddb5d76b9_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
