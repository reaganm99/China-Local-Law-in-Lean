import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十条（节选）　新建、改建城镇道路，应当推进建设地下综合管廊或者公共管沟。
正向行为及其限定核对
-/
def check_751fefcb07a5_30 : Rule :=
  ⟨"新建、改建城镇道路，", .duty, none, "推进", "建设地下综合管廊或者公共管沟"⟩
theorem rule_751fefcb07a5_30 (e : Evidence) :
    review check_751fefcb07a5_30 e = .fulfilled ∨ review check_751fefcb07a5_30 e = .exercised ∨
      review check_751fefcb07a5_30 e = .prohibited ↔ occurred check_751fefcb07a5_30 e :=
  event_iff check_751fefcb07a5_30 e
example : tests check_751fefcb07a5_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第六条（节选）　任何单位和个人应当自觉维护城市市容和环境卫生，
正向行为及其限定核对
-/
def check_9835f3a0e0aa_6 : Rule :=
  ⟨"任何单位和个人", .duty, (some "自觉"), "维护", "城市市容和环境卫生"⟩
theorem rule_9835f3a0e0aa_6 (e : Evidence) :
    review check_9835f3a0e0aa_6 e = .fulfilled ∨ review check_9835f3a0e0aa_6 e = .exercised ∨
      review check_9835f3a0e0aa_6 e = .prohibited ↔ occurred check_9835f3a0e0aa_6 e :=
  event_iff check_9835f3a0e0aa_6 e
example : tests check_9835f3a0e0aa_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第四条（节选）　钧瓷文化保护利用和传承发展应当贯彻习近平文化思想，
正向行为及其限定核对
-/
def check_947351cf4aa2_4 : Rule :=
  ⟨"钧瓷文化保护利用和传承发展", .duty, none, "贯彻", "习近平文化思想"⟩
theorem rule_947351cf4aa2_4 (e : Evidence) :
    review check_947351cf4aa2_4 e = .fulfilled ∨ review check_947351cf4aa2_4 e = .exercised ∨
      review check_947351cf4aa2_4 e = .prohibited ↔ occurred check_947351cf4aa2_4 e :=
  event_iff check_947351cf4aa2_4 e
example : tests check_947351cf4aa2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
