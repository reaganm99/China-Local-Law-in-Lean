import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十三条（节选）　父母或者其他监护人应当保证未成年女性接受规定年限的义务教育，
正向行为及其限定核对
-/
def check_ccfc7a60feb6_13 : Rule :=
  ⟨"父母或者其他监护人", .duty, none, "保证", "未成年女性接受规定年限的义务教育"⟩
theorem rule_ccfc7a60feb6_13 (e : Evidence) :
    review check_ccfc7a60feb6_13 e = .fulfilled ∨ review check_ccfc7a60feb6_13 e = .exercised ∨
      review check_ccfc7a60feb6_13 e = .prohibited ↔ occurred check_ccfc7a60feb6_13 e :=
  event_iff check_ccfc7a60feb6_13 e
example : tests check_ccfc7a60feb6_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
