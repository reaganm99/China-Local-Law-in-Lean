import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第七条（节选）　电梯生产、经营、使用单位对其生产、经营、使用的电梯应当进行自行检测和维护保养，
正向行为及其限定核对
-/
def check_729e86370a9c_7 : Rule :=
  ⟨"电梯生产、经营、使用单位对其生产、经营、使用的电梯", .duty, none, "进行", "自行检测和维护保养"⟩
theorem rule_729e86370a9c_7 (e : Evidence) :
    review check_729e86370a9c_7 e = .fulfilled ∨ review check_729e86370a9c_7 e = .exercised ∨
      review check_729e86370a9c_7 e = .prohibited ↔ occurred check_729e86370a9c_7 e :=
  event_iff check_729e86370a9c_7 e
example : tests check_729e86370a9c_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
