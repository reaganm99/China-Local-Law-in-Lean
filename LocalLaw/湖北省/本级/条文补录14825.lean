import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十五条（节选）　作为办理行政审批条件的中介服务事项应当具有法律、法规或者国务院决定依据，
正向行为及其限定核对
-/
def check_fccf89162cd6_35 : Rule :=
  ⟨"作为办理行政审批条件的中介服务事项", .duty, none, "具有", "法律、法规或者国务院决定依据"⟩
theorem rule_fccf89162cd6_35 (e : Evidence) :
    review check_fccf89162cd6_35 e = .fulfilled ∨ review check_fccf89162cd6_35 e = .exercised ∨
      review check_fccf89162cd6_35 e = .prohibited ↔ occurred check_fccf89162cd6_35 e :=
  event_iff check_fccf89162cd6_35 e
example : tests check_fccf89162cd6_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第二十三条（节选）　市（州）、县（市、区）人大常委会根据本规定，结合本地实际，可以制定讨论、决定重大事项的具体办法。
可选行为及其限定核对
-/
def check_0944aa481ec4_23 : Rule :=
  ⟨"市（州）、县（市、区）人大常委会根据本规定，结合本地实际，", .option, none, "制定", "讨论、决定重大事项的具体办法"⟩
theorem rule_0944aa481ec4_23 (e : Evidence) :
    review check_0944aa481ec4_23 e = .fulfilled ∨ review check_0944aa481ec4_23 e = .exercised ∨
      review check_0944aa481ec4_23 e = .prohibited ↔ occurred check_0944aa481ec4_23 e :=
  event_iff check_0944aa481ec4_23 e
example : tests check_0944aa481ec4_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
