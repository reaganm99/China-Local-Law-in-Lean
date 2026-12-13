import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十六条（节选）　本市地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_5d22049e413e_76 : Rule :=
  ⟨"本市地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_5d22049e413e_76 (e : Evidence) :
    applyRule check_5d22049e413e_76 e = result check_5d22049e413e_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d22049e413e_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d22049e413e_76.response = .yes :=
  triggered_iff check_5d22049e413e_76 e
example : tests check_5d22049e413e_76 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第三十六条（节选）　在道路上停车，在道路停车泊位、公共停车泊位、非经营性停车场停放车辆，违反本条例第三十条，第三十一条，第三十二条第一项至第四项，第三十三条第五项、第七项规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
分句明示条件·完整前件与可选分支
-/
def check_5ddcb8b48d9d_36 : Rule :=
  ⟨"在道路上停车，在道路停车泊位、公共停车泊位、非经营性停车场停放车辆，违反本条例第三十条，第三十一条，第三十二条第一项至第四项，第三十三条第五项、第七项规定的", "公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离", .option⟩
theorem rule_5ddcb8b48d9d_36 (e : Evidence) :
    applyRule check_5ddcb8b48d9d_36 e = result check_5ddcb8b48d9d_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ddcb8b48d9d_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ddcb8b48d9d_36.response = .yes :=
  triggered_iff check_5ddcb8b48d9d_36 e
example : tests check_5ddcb8b48d9d_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
