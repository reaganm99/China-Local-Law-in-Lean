import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十条（节选）　在城市集中供热管网覆盖的区域内，不得新建分散燃煤供热锅炉，
禁止行为与对象同案核对
-/
def check_8bd86154a2e1_10 : Rule :=
  ⟨"在城市集中供热管网覆盖的区域内，", .ban, none, "新建", "分散燃煤供热锅炉"⟩
theorem rule_8bd86154a2e1_10 (e : Evidence) :
    review check_8bd86154a2e1_10 e = .fulfilled ∨ review check_8bd86154a2e1_10 e = .exercised ∨
      review check_8bd86154a2e1_10 e = .prohibited ↔ occurred check_8bd86154a2e1_10 e :=
  event_iff check_8bd86154a2e1_10 e
example : tests check_8bd86154a2e1_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第二十条（节选）　在用机动车应当达到规定的排放标准，
正向行为及其限定核对
-/
def check_6aecc2db863b_20 : Rule :=
  ⟨"在用机动车", .duty, none, "达到", "规定的排放标准"⟩
theorem rule_6aecc2db863b_20 (e : Evidence) :
    review check_6aecc2db863b_20 e = .fulfilled ∨ review check_6aecc2db863b_20 e = .exercised ∨
      review check_6aecc2db863b_20 e = .prohibited ↔ occurred check_6aecc2db863b_20 e :=
  event_iff check_6aecc2db863b_20 e
example : tests check_6aecc2db863b_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
