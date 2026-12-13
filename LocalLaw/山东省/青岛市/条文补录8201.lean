import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第六条（节选）　单位饲养护卫犬的，应当有专门场所和安全防护设施，
条件与行为同案核对
-/
def check_6c7afb5ef876_6 : Rule :=
  ⟨"单位饲养护卫犬", .condition, .duty, "有专门场所和安全防护设施"⟩
theorem rule_6c7afb5ef876_6 (e : Evidence) :
    review check_6c7afb5ef876_6 e = present check_6c7afb5ef876_6.mode ↔ matched check_6c7afb5ef876_6 e :=
  present_iff check_6c7afb5ef876_6 e
example : tests check_6c7afb5ef876_6 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二十九条（节选）　查处机关实施强制拆除的，应当事先制定强制拆除预案，
条件与行为同案核对
-/
def check_c24146af72c0_29 : Rule :=
  ⟨"查处机关实施强制拆除", .condition, .duty, "事先制定强制拆除预案"⟩
theorem rule_c24146af72c0_29 (e : Evidence) :
    review check_c24146af72c0_29 e = present check_c24146af72c0_29.mode ↔ matched check_c24146af72c0_29 e :=
  present_iff check_c24146af72c0_29 e
example : tests check_c24146af72c0_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
