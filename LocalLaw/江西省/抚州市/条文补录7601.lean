import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十五条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_69034bfeb53f_15 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_69034bfeb53f_15 (e : Evidence) :
    review check_69034bfeb53f_15 e = .fulfilled ∨ review check_69034bfeb53f_15 e = .exercised ∨
      review check_69034bfeb53f_15 e = .prohibited ↔ occurred check_69034bfeb53f_15 e :=
  event_iff check_69034bfeb53f_15 e
example : tests check_69034bfeb53f_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
