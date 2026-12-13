import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十一条（节选）　香港、澳门特别行政区居民、台湾同胞和华侨、外籍华人及外国人遗体在本市火化的，按国家有关规定办理。
完整前件与适用依据分支
-/
def check_f739e30f605d_11 : Rule :=
  ⟨"香港、澳门特别行政区居民、台湾同胞和华侨、外籍华人及外国人遗体在本市火化的", "按国家有关规定办理", .referral⟩
theorem rule_f739e30f605d_11 (e : Evidence) :
    applyRule check_f739e30f605d_11 e = result check_f739e30f605d_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f739e30f605d_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f739e30f605d_11.response = .yes :=
  triggered_iff check_f739e30f605d_11 e
example : tests check_f739e30f605d_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十二条（节选）　架空电力线路穿越林区的，应当留有必要的通道。
完整前件与应办分支
-/
def check_efe8b96558f0_22 : Rule :=
  ⟨"架空电力线路穿越林区的", "应当留有必要的通道", .duty⟩
theorem rule_efe8b96558f0_22 (e : Evidence) :
    applyRule check_efe8b96558f0_22 e = result check_efe8b96558f0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efe8b96558f0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efe8b96558f0_22.response = .yes :=
  triggered_iff check_efe8b96558f0_22 e
example : tests check_efe8b96558f0_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
