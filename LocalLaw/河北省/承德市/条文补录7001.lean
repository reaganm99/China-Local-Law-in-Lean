import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十一条（节选）　列入常务委员会会议的法规案，涉及本市重大事项或者存在较大意见分歧的，可以经三次常务委员会会议审议后再交付表决。
条件与规范方向核对
-/
def check_76f97ed2bf2d_31 : Rule :=
  ⟨"列入常务委员会会议的法规案，涉及本市重大事项或者存在较大意见分歧", .condition, "", .option, "经三次常务委员会会议审议后再交付表决"⟩
theorem rule_76f97ed2bf2d_31 (e : Evidence) :
    (review check_76f97ed2bf2d_31 e = .missing ∨ review check_76f97ed2bf2d_31 e = .prohibited) ↔
    conflict check_76f97ed2bf2d_31 e := conflict_iff check_76f97ed2bf2d_31 e
example : tests check_76f97ed2bf2d_31 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十七条（节选）　改变建（构）筑物使用性质，导致原有配建的停车位达不到规定标准的，应当就近补建或者以其他方式达到配建标准。
条件与规范方向核对
-/
def check_7715a93d7ca0_17 : Rule :=
  ⟨"改变建（构）筑物使用性质，导致原有配建的停车位达不到规定标准", .condition, "", .duty, "就近补建或者以其他方式达到配建标准"⟩
theorem rule_7715a93d7ca0_17 (e : Evidence) :
    (review check_7715a93d7ca0_17 e = .missing ∨ review check_7715a93d7ca0_17 e = .prohibited) ↔
    conflict check_7715a93d7ca0_17 e := conflict_iff check_7715a93d7ca0_17 e
example : tests check_7715a93d7ca0_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
