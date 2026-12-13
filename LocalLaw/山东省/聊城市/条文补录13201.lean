import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十二条（节选）　因搬迁、退租等原因不再需要招牌的，设置人应当及时拆除，恢复附着物原状。
完整前件与应办分支
-/
def check_6686af0e959d_32 : Rule :=
  ⟨"因搬迁、退租等原因不再需要招牌的", "设置人应当及时拆除，恢复附着物原状", .duty⟩
theorem rule_6686af0e959d_32 (e : Evidence) :
    applyRule check_6686af0e959d_32 e = result check_6686af0e959d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6686af0e959d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6686af0e959d_32.response = .yes :=
  triggered_iff check_6686af0e959d_32 e
example : tests check_6686af0e959d_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第三十六条（节选）　违反本条例规定的，依照本条例的规定承担法律责任。
完整前件与适用依据分支
-/
def check_6686af0e959d_36 : Rule :=
  ⟨"违反本条例规定的", "依照本条例的规定承担法律责任", .referral⟩
theorem rule_6686af0e959d_36 (e : Evidence) :
    applyRule check_6686af0e959d_36 e = result check_6686af0e959d_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6686af0e959d_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6686af0e959d_36.response = .yes :=
  triggered_iff check_6686af0e959d_36 e
example : tests check_6686af0e959d_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十七条（节选）　违反本条例第四十二条第六项规定，机动车长期持续占用城市道路停车泊位的，道路停车泊位的管理者可以告知机动车所有人限期将机动车移出道路停车泊位。
完整前件与可选分支
-/
def check_c558358b5288_77 : Rule :=
  ⟨"违反本条例第四十二条第六项规定，机动车长期持续占用城市道路停车泊位的", "道路停车泊位的管理者可以告知机动车所有人限期将机动车移出道路停车泊位", .option⟩
theorem rule_c558358b5288_77 (e : Evidence) :
    applyRule check_c558358b5288_77 e = result check_c558358b5288_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c558358b5288_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c558358b5288_77.response = .yes :=
  triggered_iff check_c558358b5288_77 e
example : tests check_c558358b5288_77 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
