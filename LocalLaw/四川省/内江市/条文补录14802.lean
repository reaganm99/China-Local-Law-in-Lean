import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第三十二条（节选）　采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
禁止行为与对象同案核对
-/
def check_8dd29563165c_32 : Rule :=
  ⟨"采用非强制性手段能够达到行政管理目的的，", .ban, none, "实施", "行政强制"⟩
theorem rule_8dd29563165c_32 (e : Evidence) :
    review check_8dd29563165c_32 e = .fulfilled ∨ review check_8dd29563165c_32 e = .exercised ∨
      review check_8dd29563165c_32 e = .prohibited ↔ occurred check_8dd29563165c_32 e :=
  event_iff check_8dd29563165c_32 e
example : tests check_8dd29563165c_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
