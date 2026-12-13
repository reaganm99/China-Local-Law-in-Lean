import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第十三条（节选）　地方立法经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_ff11cf0aafc1_13 : Rule :=
  ⟨"地方立法经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_ff11cf0aafc1_13 (e : Evidence) :
    review check_ff11cf0aafc1_13 e = .fulfilled ∨ review check_ff11cf0aafc1_13 e = .exercised ∨
      review check_ff11cf0aafc1_13 e = .prohibited ↔ occurred check_ff11cf0aafc1_13 e :=
  event_iff check_ff11cf0aafc1_13 e
example : tests check_ff11cf0aafc1_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
