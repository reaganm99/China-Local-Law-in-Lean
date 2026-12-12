import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第六条（节选）　任何单位和个人都有遵守纪念地以及纪念设施保护规定的义务，对破坏、损害纪念地以及纪念设施的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_82a6b1e7246f_6 : Rule := ⟨.unit, "任何单位和个人都有遵守纪念地以及纪念设施保护规定的义务，对破坏、损害纪念地以及纪念设施的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_82a6b1e7246f_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_82a6b1e7246f_6 e h a = .listed ↔ covered check_82a6b1e7246f_6 e h a :=
  covered_iff check_82a6b1e7246f_6 e h a
example : tests check_82a6b1e7246f_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第八条（节选）　任何单位和个人对侵占、损毁、破坏、偷盗地下管线等行为有权劝阻、举报。
单位及个人监督权核对
-/
def check_519bd1f33e7f_8 : Rule := ⟨.unit, "任何单位和个人对侵占、损毁、破坏、偷盗地下管线等行为", "劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_519bd1f33e7f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_519bd1f33e7f_8 e h a = .listed ↔ covered check_519bd1f33e7f_8 e h a :=
  covered_iff check_519bd1f33e7f_8 e h a
example : tests check_519bd1f33e7f_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第七条（节选）　任何单位和个人都有依法保护大运河文化遗产的义务，对破坏大运河文化遗产的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_6d9eb4f7537e_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护大运河文化遗产的义务，对破坏大运河文化遗产的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6d9eb4f7537e_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_6d9eb4f7537e_7 e h a = .listed ↔ covered check_6d9eb4f7537e_7 e h a :=
  covered_iff check_6d9eb4f7537e_7 e h a
example : tests check_6d9eb4f7537e_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第九条（节选）　任何单位和个人都有依法保护文物的义务，并有权制止、检举和控告破坏文物的行为。
单位及个人监督权核对
-/
def check_0cf3cf18efbb_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护文物的义务，并", "制止、检举和控告破坏文物的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_0cf3cf18efbb_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_0cf3cf18efbb_9 e h a = .listed ↔ covered check_0cf3cf18efbb_9 e h a :=
  covered_iff check_0cf3cf18efbb_9 e h a
example : tests check_0cf3cf18efbb_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
