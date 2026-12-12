import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第七条（节选）　任何单位和个人都有依法保护历史文化名城的义务，有权对违反本条例规定的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_9db674fea313_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护历史文化名城的义务，", "对违反本条例规定的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_9db674fea313_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9db674fea313_7 e h a = .listed ↔ covered check_9db674fea313_7 e h a :=
  covered_iff check_9db674fea313_7 e h a
example : tests check_9db674fea313_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第八条（节选）　任何单位和个人都有依法保护革命旧址的义务，有权劝阻和举报破坏、损毁革命旧址的行为。
单位及个人监督权核对
-/
def check_d39b0398f916_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护革命旧址的义务，", "劝阻和举报破坏、损毁革命旧址的行为",
    .dissuade, [.report], none⟩
theorem rule_d39b0398f916_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_d39b0398f916_8 e h a = .listed ↔ covered check_d39b0398f916_8 e h a :=
  covered_iff check_d39b0398f916_8 e h a
example : tests check_d39b0398f916_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
