import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十二条（节选）　重点管理区内居民养犬的，每户限养一只犬，不得饲养烈性犬、大型犬；
禁止行为与对象同案核对
-/
def check_f0827efcffa1_12 : Rule :=
  ⟨"重点管理区内居民养犬的，每户限养一只犬，", .ban, none, "饲养", "烈性犬、大型犬"⟩
theorem rule_f0827efcffa1_12 (e : Evidence) :
    review check_f0827efcffa1_12 e = .fulfilled ∨ review check_f0827efcffa1_12 e = .exercised ∨
      review check_f0827efcffa1_12 e = .prohibited ↔ occurred check_f0827efcffa1_12 e :=
  event_iff check_f0827efcffa1_12 e
example : tests check_f0827efcffa1_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
