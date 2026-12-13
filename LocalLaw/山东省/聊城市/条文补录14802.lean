import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十八条（节选）　犬只因病死亡或者死因不明的，养犬人应当及时送交有资质的场所进行无害化处理。
完整前件与应办分支
-/
def check_9ff6b7dfdd39_28 : Rule :=
  ⟨"犬只因病死亡或者死因不明的", "养犬人应当及时送交有资质的场所进行无害化处理", .duty⟩
theorem rule_9ff6b7dfdd39_28 (e : Evidence) :
    applyRule check_9ff6b7dfdd39_28 e = result check_9ff6b7dfdd39_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ff6b7dfdd39_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ff6b7dfdd39_28.response = .yes :=
  triggered_iff check_9ff6b7dfdd39_28 e
example : tests check_9ff6b7dfdd39_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第六十七条（节选）　违反本条例规定，业主委员会届满后或者业主委员会委员职务终止后不按时移交有关资料、财物和印章的，由街道办事处、乡镇人民政府督促其移交。
完整前件与指定办理分支
-/
def check_1d5ed61d42c6_67 : Rule :=
  ⟨"违反本条例规定，业主委员会届满后或者业主委员会委员职务终止后不按时移交有关资料、财物和印章的", "由街道办事处、乡镇人民政府督促其移交", .assignment⟩
theorem rule_1d5ed61d42c6_67 (e : Evidence) :
    applyRule check_1d5ed61d42c6_67 e = result check_1d5ed61d42c6_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d5ed61d42c6_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d5ed61d42c6_67.response = .yes :=
  triggered_iff check_1d5ed61d42c6_67 e
example : tests check_1d5ed61d42c6_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
