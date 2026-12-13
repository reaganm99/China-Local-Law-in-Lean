import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十三条（节选）　水体保护区内不得新建排污口，
禁止行为与对象同案核对
-/
def check_13c7196527c7_53 : Rule :=
  ⟨"水体保护区内", .ban, none, "新建", "排污口"⟩
theorem rule_13c7196527c7_53 (e : Evidence) :
    review check_13c7196527c7_53 e = .fulfilled ∨ review check_13c7196527c7_53 e = .exercised ∨
      review check_13c7196527c7_53 e = .prohibited ↔ occurred check_13c7196527c7_53 e :=
  event_iff check_13c7196527c7_53 e
example : tests check_13c7196527c7_53 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
