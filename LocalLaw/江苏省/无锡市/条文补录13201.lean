import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十四条（节选）　行业性、区域性工资协议范围内的企业与本企业职工方单独进行工资协商的，其确定的工资标准不得低于行业性、区域性工资协议的规定。
完整前件与禁止分支
-/
def check_6678eb062d16_34 : Rule :=
  ⟨"行业性、区域性工资协议范围内的企业与本企业职工方单独进行工资协商的", "其确定的工资标准不得低于行业性、区域性工资协议的规定", .ban⟩
theorem rule_6678eb062d16_34 (e : Evidence) :
    applyRule check_6678eb062d16_34 e = result check_6678eb062d16_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6678eb062d16_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6678eb062d16_34.response = .yes :=
  triggered_iff check_6678eb062d16_34 e
example : tests check_6678eb062d16_34 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第二十二条（节选）　法律、法规或者国务院部门规章对行业协会另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_67a330f6da48_22 : Rule :=
  ⟨"法律、法规或者国务院部门规章对行业协会另有规定的", "从其规定", .referral⟩
theorem rule_67a330f6da48_22 (e : Evidence) :
    applyRule check_67a330f6da48_22 e = result check_67a330f6da48_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67a330f6da48_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67a330f6da48_22.response = .yes :=
  triggered_iff check_67a330f6da48_22 e
example : tests check_67a330f6da48_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第六十三条（节选）　《无锡市轨道交通条例》和有关法律、法规对公共交通另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_2d1b19d5a5cd_63 : Rule :=
  ⟨"《无锡市轨道交通条例》和有关法律、法规对公共交通另有规定的", "从其规定", .referral⟩
theorem rule_2d1b19d5a5cd_63 (e : Evidence) :
    applyRule check_2d1b19d5a5cd_63 e = result check_2d1b19d5a5cd_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d1b19d5a5cd_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d1b19d5a5cd_63.response = .yes :=
  triggered_iff check_2d1b19d5a5cd_63 e
example : tests check_2d1b19d5a5cd_63 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第六十六条（节选）　法律、法规对高速公路、农村公路、收费公路有特别规定的，从其规定。
完整前件与适用依据分支
-/
def check_583625fa1c80_66 : Rule :=
  ⟨"法律、法规对高速公路、农村公路、收费公路有特别规定的", "从其规定", .referral⟩
theorem rule_583625fa1c80_66 (e : Evidence) :
    applyRule check_583625fa1c80_66 e = result check_583625fa1c80_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_583625fa1c80_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_583625fa1c80_66.response = .yes :=
  triggered_iff check_583625fa1c80_66 e
example : tests check_583625fa1c80_66 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二条（节选）　法律、法规对宜兴紫砂保护另有规定的，还应当依照其规定执行。
完整前件与应办分支
-/
def check_922c826c40d6_2 : Rule :=
  ⟨"法律、法规对宜兴紫砂保护另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_922c826c40d6_2 (e : Evidence) :
    applyRule check_922c826c40d6_2 e = result check_922c826c40d6_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_922c826c40d6_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_922c826c40d6_2.response = .yes :=
  triggered_iff check_922c826c40d6_2 e
example : tests check_922c826c40d6_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
