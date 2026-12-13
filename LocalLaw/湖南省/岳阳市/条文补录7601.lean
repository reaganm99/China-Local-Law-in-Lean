import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十六条（节选）　机械式或者自走式等立体停车场建设，应当符合相关规定，
正向行为及其限定核对
-/
def check_32942594e3c1_16 : Rule :=
  ⟨"机械式或者自走式等立体停车场建设，", .duty, none, "符合", "相关规定"⟩
theorem rule_32942594e3c1_16 (e : Evidence) :
    review check_32942594e3c1_16 e = .fulfilled ∨ review check_32942594e3c1_16 e = .exercised ∨
      review check_32942594e3c1_16 e = .prohibited ↔ occurred check_32942594e3c1_16 e :=
  event_iff check_32942594e3c1_16 e
example : tests check_32942594e3c1_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
