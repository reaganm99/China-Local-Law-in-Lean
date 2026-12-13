import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三十九条（节选）　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体、植被和景观，
禁止行为明示修饰语核对
-/
def check_0e413a032353_39 : Rule :=
  ⟨"任何单位和个人", .ban, (some "擅自"), "改变", "城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体、植被和景观"⟩
theorem rule_0e413a032353_39 (e : Evidence) :
    review check_0e413a032353_39 e = .fulfilled ∨ review check_0e413a032353_39 e = .exercised ∨
      review check_0e413a032353_39 e = .prohibited ↔ occurred check_0e413a032353_39 e :=
  event_iff check_0e413a032353_39 e
example : tests check_0e413a032353_39 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第九条（节选）　公民、法人和其他组织应当积极参与城市管理，
正向行为及其限定核对
-/
def check_9a37abb5fb9a_9 : Rule :=
  ⟨"公民、法人和其他组织", .duty, (some "积极"), "参与", "城市管理"⟩
theorem rule_9a37abb5fb9a_9 (e : Evidence) :
    review check_9a37abb5fb9a_9 e = .fulfilled ∨ review check_9a37abb5fb9a_9 e = .exercised ∨
      review check_9a37abb5fb9a_9 e = .prohibited ↔ occurred check_9a37abb5fb9a_9 e :=
  event_iff check_9a37abb5fb9a_9 e
example : tests check_9a37abb5fb9a_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十四条（节选）　轨道交通用地控制规划应当纳入城市详细规划，
正向行为及其限定核对
-/
def check_a4c2352d23d0_14 : Rule :=
  ⟨"轨道交通用地控制规划", .duty, none, "纳入", "城市详细规划"⟩
theorem rule_a4c2352d23d0_14 (e : Evidence) :
    review check_a4c2352d23d0_14 e = .fulfilled ∨ review check_a4c2352d23d0_14 e = .exercised ∨
      review check_a4c2352d23d0_14 e = .prohibited ↔ occurred check_a4c2352d23d0_14 e :=
  event_iff check_a4c2352d23d0_14 e
example : tests check_a4c2352d23d0_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
