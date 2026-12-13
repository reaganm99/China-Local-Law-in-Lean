import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十五条（节选）　垃圾收集站（点）和转运站周边应当保持整洁、卫生，
正向行为及其限定核对
-/
def check_97d3876da6a5_45 : Rule :=
  ⟨"垃圾收集站（点）和转运站周边", .duty, none, "保持", "整洁、卫生"⟩
theorem rule_97d3876da6a5_45 (e : Evidence) :
    review check_97d3876da6a5_45 e = .fulfilled ∨ review check_97d3876da6a5_45 e = .exercised ∨
      review check_97d3876da6a5_45 e = .prohibited ↔ occurred check_97d3876da6a5_45 e :=
  event_iff check_97d3876da6a5_45 e
example : tests check_97d3876da6a5_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
