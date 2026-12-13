import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第二十七条（节选）　调整绿线不得减少规划绿地的总量，
禁止行为与对象同案核对
-/
def check_64ed5c446ae3_27 : Rule :=
  ⟨"调整绿线", .ban, none, "减少", "规划绿地的总量"⟩
theorem rule_64ed5c446ae3_27 (e : Evidence) :
    review check_64ed5c446ae3_27 e = .fulfilled ∨ review check_64ed5c446ae3_27 e = .exercised ∨
      review check_64ed5c446ae3_27 e = .prohibited ↔ occurred check_64ed5c446ae3_27 e :=
  event_iff check_64ed5c446ae3_27 e
example : tests check_64ed5c446ae3_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
