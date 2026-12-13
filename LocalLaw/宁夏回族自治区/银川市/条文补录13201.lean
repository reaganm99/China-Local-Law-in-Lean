import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五十三条（节选）　噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的，由监察机关或者任免机关、单位依法给予处分。
完整前件与指定办理分支
-/
def check_7ce56fcc2d7c_53 : Rule :=
  ⟨"噪声污染防治监督管理人员滥用职权、玩忽职守、徇私舞弊的", "由监察机关或者任免机关、单位依法给予处分", .assignment⟩
theorem rule_7ce56fcc2d7c_53 (e : Evidence) :
    applyRule check_7ce56fcc2d7c_53 e = result check_7ce56fcc2d7c_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ce56fcc2d7c_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ce56fcc2d7c_53.response = .yes :=
  triggered_iff check_7ce56fcc2d7c_53 e
example : tests check_7ce56fcc2d7c_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四十八条（节选）　对违反本条例规定的其他行为，法律、法规已有规定的，依照相关规定处理。
完整前件与适用依据分支
-/
def check_1b8f1ea5abd0_48 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规已有规定的", "依照相关规定处理", .referral⟩
theorem rule_1b8f1ea5abd0_48 (e : Evidence) :
    applyRule check_1b8f1ea5abd0_48 e = result check_1b8f1ea5abd0_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b8f1ea5abd0_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b8f1ea5abd0_48.response = .yes :=
  triggered_iff check_1b8f1ea5abd0_48 e
example : tests check_1b8f1ea5abd0_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十四条（节选）　向城市排水设施排放污水的，应当依法办理污水排入排水管网许可证后，方可排放。
完整前件与应办分支
-/
def check_bf4c1a855f11_24 : Rule :=
  ⟨"向城市排水设施排放污水的", "应当依法办理污水排入排水管网许可证后，方可排放", .duty⟩
theorem rule_bf4c1a855f11_24 (e : Evidence) :
    applyRule check_bf4c1a855f11_24 e = result check_bf4c1a855f11_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf4c1a855f11_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf4c1a855f11_24.response = .yes :=
  triggered_iff check_bf4c1a855f11_24 e
example : tests check_bf4c1a855f11_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十二条（节选）　建筑保温工程的最低保修期限为五年，当事人约定期限多于五年的，从其约定。
完整前件与适用依据分支
-/
def check_7a9044e63150_22 : Rule :=
  ⟨"建筑保温工程的最低保修期限为五年，当事人约定期限多于五年的", "从其约定", .referral⟩
theorem rule_7a9044e63150_22 (e : Evidence) :
    applyRule check_7a9044e63150_22 e = result check_7a9044e63150_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a9044e63150_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a9044e63150_22.response = .yes :=
  triggered_iff check_7a9044e63150_22 e
example : tests check_7a9044e63150_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
