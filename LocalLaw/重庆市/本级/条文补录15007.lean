import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第四十一条（节选）　市、区县（自治县）人民政府应当建立健全就业困难人员就业援助制度，
正向行为及其限定核对
-/
def check_e3ea40d64a96_41 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, none, "建立健全", "就业困难人员就业援助制度"⟩
theorem rule_e3ea40d64a96_41 (e : Evidence) :
    review check_e3ea40d64a96_41 e = .fulfilled ∨ review check_e3ea40d64a96_41 e = .exercised ∨
      review check_e3ea40d64a96_41 e = .prohibited ↔ occurred check_e3ea40d64a96_41 e :=
  event_iff check_e3ea40d64a96_41 e
example : tests check_e3ea40d64a96_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
