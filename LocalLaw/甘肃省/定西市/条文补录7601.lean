import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十四条（节选）　市人民政府、临洮县人民政府及其有关部门应当加强马家窑遗址、辛店遗址和寺洼遗址及其文物的历史文化价值的挖掘、阐释和传播利用，
正向行为及其限定核对
-/
def check_d193f1f3c781_24 : Rule :=
  ⟨"市人民政府、临洮县人民政府及其有关部门", .duty, none, "加强", "马家窑遗址、辛店遗址和寺洼遗址及其文物的历史文化价值的挖掘、阐释和传播利用"⟩
theorem rule_d193f1f3c781_24 (e : Evidence) :
    review check_d193f1f3c781_24 e = .fulfilled ∨ review check_d193f1f3c781_24 e = .exercised ∨
      review check_d193f1f3c781_24 e = .prohibited ↔ occurred check_d193f1f3c781_24 e :=
  event_iff check_d193f1f3c781_24 e
example : tests check_d193f1f3c781_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
