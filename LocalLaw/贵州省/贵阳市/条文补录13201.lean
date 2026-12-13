import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第十七条（节选）　自然人转租他人住房开展住房租赁经营业务，经营规模达到国家有关部门规定标准的，适用有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_ced654bb83db_17 : Rule :=
  ⟨"自然人转租他人住房开展住房租赁经营业务，经营规模达到国家有关部门规定标准的", "适用有关法律、法规的规定", .referral⟩
theorem rule_ced654bb83db_17 (e : Evidence) :
    applyRule check_ced654bb83db_17 e = result check_ced654bb83db_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ced654bb83db_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ced654bb83db_17.response = .yes :=
  triggered_iff check_ced654bb83db_17 e
example : tests check_ced654bb83db_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第二十条（节选）　旅游宾馆、饭店、景区使用城市供水（不含桑拿、洗浴等特等用水）的，按照价格主管部门规定的一般工业企业用水价格执行。
完整前件与适用依据分支
-/
def check_22bbf3183a68_20 : Rule :=
  ⟨"旅游宾馆、饭店、景区使用城市供水（不含桑拿、洗浴等特等用水）的", "按照价格主管部门规定的一般工业企业用水价格执行", .referral⟩
theorem rule_22bbf3183a68_20 (e : Evidence) :
    applyRule check_22bbf3183a68_20 e = result check_22bbf3183a68_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22bbf3183a68_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22bbf3183a68_20.response = .yes :=
  triggered_iff check_22bbf3183a68_20 e
example : tests check_22bbf3183a68_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第四十四条（节选）　违反本条例第二十四条第一款规定造成水土流失，逾期未按照水务主管部门限期治理要求履行治理责任，或者不按照本条例第二十四条第二款规定履行生态修复责任的，生态环境主管部门可以依法确定有治理能力的单位代为原地修复或者异地修复，所需费用由违法行为人承担。
完整前件与可选分支
-/
def check_870b444ca203_44 : Rule :=
  ⟨"违反本条例第二十四条第一款规定造成水土流失，逾期未按照水务主管部门限期治理要求履行治理责任，或者不按照本条例第二十四条第二款规定履行生态修复责任的", "生态环境主管部门可以依法确定有治理能力的单位代为原地修复或者异地修复，所需费用由违法行为人承担", .option⟩
theorem rule_870b444ca203_44 (e : Evidence) :
    applyRule check_870b444ca203_44 e = result check_870b444ca203_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_870b444ca203_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_870b444ca203_44.response = .yes :=
  triggered_iff check_870b444ca203_44 e
example : tests check_870b444ca203_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二十四条（节选）　电梯发生紧急情况需要使用维修资金的，按照《贵州省电梯条例》规定的程序处理。
完整前件与适用依据分支
-/
def check_cc57744a5e67_24 : Rule :=
  ⟨"电梯发生紧急情况需要使用维修资金的", "按照《贵州省电梯条例》规定的程序处理", .referral⟩
theorem rule_cc57744a5e67_24 (e : Evidence) :
    applyRule check_cc57744a5e67_24 e = result check_cc57744a5e67_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc57744a5e67_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc57744a5e67_24.response = .yes :=
  triggered_iff check_cc57744a5e67_24 e
example : tests check_cc57744a5e67_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
