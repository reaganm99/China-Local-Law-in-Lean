import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十条（节选）　城镇建设和发展不得占用河道滩地，
禁止行为与对象同案核对
-/
def check_83843349cb10_40 : Rule :=
  ⟨"城镇建设和发展", .ban, none, "占用", "河道滩地"⟩
theorem rule_83843349cb10_40 (e : Evidence) :
    review check_83843349cb10_40 e = .fulfilled ∨ review check_83843349cb10_40 e = .exercised ∨
      review check_83843349cb10_40 e = .prohibited ↔ occurred check_83843349cb10_40 e :=
  event_iff check_83843349cb10_40 e
example : tests check_83843349cb10_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十一条（节选）　公共厕所应当设置明显标志，
正向行为及其限定核对
-/
def check_c7acdcf67786_31 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "明显标志"⟩
theorem rule_c7acdcf67786_31 (e : Evidence) :
    review check_c7acdcf67786_31 e = .fulfilled ∨ review check_c7acdcf67786_31 e = .exercised ∨
      review check_c7acdcf67786_31 e = .prohibited ↔ occurred check_c7acdcf67786_31 e :=
  event_iff check_c7acdcf67786_31 e
example : tests check_c7acdcf67786_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
