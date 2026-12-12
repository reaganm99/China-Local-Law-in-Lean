import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第七条（节选）　任何组织和个人都有依法保护传承红色文化资源的义务，有权对破坏、污损、损毁、侵占和以歪曲、贬损、丑化等方式利用红色文化资源的行为进行劝阻、举报。
组织及个人监督权核对
-/
def check_91d93685b12e_7 : Rule := ⟨.organization, "任何组织和个人都有依法保护传承红色文化资源的义务，", "对破坏、污损、损毁、侵占和以歪曲、贬损、丑化等方式利用红色文化资源的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_91d93685b12e_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_91d93685b12e_7 e h a = .listed ↔ covered check_91d93685b12e_7 e h a :=
  covered_iff check_91d93685b12e_7 e h a
example : tests check_91d93685b12e_7 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第八条（节选）　任何单位和个人均有权制止和举报污染饮用水水源、损害饮用水水源保护设施的行为。
单位及个人监督权核对
-/
def check_95c4083e6d74_8 : Rule := ⟨.unit, "任何单位和个人均", "制止和举报污染饮用水水源、损害饮用水水源保护设施的行为",
    .stop, [.report], none⟩
theorem rule_95c4083e6d74_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_95c4083e6d74_8 e h a = .listed ↔ covered check_95c4083e6d74_8 e h a :=
  covered_iff check_95c4083e6d74_8 e h a
example : tests check_95c4083e6d74_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
