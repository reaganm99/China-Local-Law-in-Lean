import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十七条（节选）　从事《中华人民共和国母婴保健法》规定的母婴保健技术服务人员，应当参加专业知识培训，
正向行为及其限定核对
-/
def check_930992925cd6_27 : Rule :=
  ⟨"从事《中华人民共和国母婴保健法》规定的母婴保健技术服务人员，", .duty, none, "参加", "专业知识培训"⟩
theorem rule_930992925cd6_27 (e : Evidence) :
    review check_930992925cd6_27 e = .fulfilled ∨ review check_930992925cd6_27 e = .exercised ∨
      review check_930992925cd6_27 e = .prohibited ↔ occurred check_930992925cd6_27 e :=
  event_iff check_930992925cd6_27 e
example : tests check_930992925cd6_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
