import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十七条（节选）　禁止违法占用耕地等建设人工湿地。
禁止行为明示修饰语核对
-/
def check_917950f65257_37 : Rule :=
  ⟨"", .ban, (some "违法"), "占用", "耕地等建设人工湿地"⟩
theorem rule_917950f65257_37 (e : Evidence) :
    review check_917950f65257_37 e = .fulfilled ∨ review check_917950f65257_37 e = .exercised ∨
      review check_917950f65257_37 e = .prohibited ↔ occurred check_917950f65257_37 e :=
  event_iff check_917950f65257_37 e
example : tests check_917950f65257_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
