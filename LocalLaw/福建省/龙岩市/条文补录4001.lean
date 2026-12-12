import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第九条（节选）　任何单位和个人都有义务维护农村人居环境治理成果，并有权对损害、破坏农村人居环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_3599a8bb4526_9 : Rule := ⟨.unit, "任何单位和个人都有义务维护农村人居环境治理成果，并", "对损害、破坏农村人居环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_3599a8bb4526_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_3599a8bb4526_9 e h a = .listed ↔ covered check_3599a8bb4526_9 e h a :=
  covered_iff check_3599a8bb4526_9 e h a
example : tests check_3599a8bb4526_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二十二条（节选）　任何单位和个人都有依法保护奇和洞遗址的义务，有权对危及、损害遗址的行为进行劝阻、检举或者控告。
单位及个人监督权核对
-/
def check_dc40a8f26159_22 : Rule := ⟨.unit, "任何单位和个人都有依法保护奇和洞遗址的义务，", "对危及、损害遗址的行为进行劝阻、检举或者控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_dc40a8f26159_22 (e : Evidence) (h : Holder) (a : Act) :
    review check_dc40a8f26159_22 e h a = .listed ↔ covered check_dc40a8f26159_22 e h a :=
  covered_iff check_dc40a8f26159_22 e h a
example : tests check_dc40a8f26159_22 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第二十条（节选）　任何单位和个人都有权投诉、举报各类破坏森林资源的违法行为。
单位及个人监督权核对
-/
def check_76674ea6bbe2_20 : Rule := ⟨.unit, "任何单位和个人都", "投诉、举报各类破坏森林资源的违法行为",
    .complain, [.report], none⟩
theorem rule_76674ea6bbe2_20 (e : Evidence) (h : Holder) (a : Act) :
    review check_76674ea6bbe2_20 e h a = .listed ↔ covered check_76674ea6bbe2_20 e h a :=
  covered_iff check_76674ea6bbe2_20 e h a
example : tests check_76674ea6bbe2_20 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第七条（节选）　任何单位和个人都有依法保护海绵城市设施的义务，并有权对破坏海绵城市设施和违反海绵城市建设管理规定的行为进行劝阻、制止、投诉或者举报。
单位及个人监督权核对
-/
def check_3b8c7ecd69cf_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护海绵城市设施的义务，并", "对破坏海绵城市设施和违反海绵城市建设管理规定的行为进行劝阻、制止、投诉或者举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_3b8c7ecd69cf_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3b8c7ecd69cf_7 e h a = .listed ↔ covered check_3b8c7ecd69cf_7 e h a :=
  covered_iff check_3b8c7ecd69cf_7 e h a
example : tests check_3b8c7ecd69cf_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第九条（节选）　任何单位和个人都有依法保护红色文化遗存的义务，有权对破坏、损毁红色文化遗存的行为进行劝阻、检举或者控告。
单位及个人监督权核对
-/
def check_099bab24fe28_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护红色文化遗存的义务，", "对破坏、损毁红色文化遗存的行为进行劝阻、检举或者控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_099bab24fe28_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_099bab24fe28_9 e h a = .listed ↔ covered check_099bab24fe28_9 e h a :=
  covered_iff check_099bab24fe28_9 e h a
example : tests check_099bab24fe28_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第九条（节选）　任何单位和个人都有保护饮用水水源的义务，有权对污染和破坏饮用水水源的行为进行劝阻、投诉或者举报。
单位及个人监督权核对
-/
def check_c2062644816b_9 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源的义务，", "对污染和破坏饮用水水源的行为进行劝阻、投诉或者举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_c2062644816b_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_c2062644816b_9 e h a = .listed ↔ covered check_c2062644816b_9 e h a :=
  covered_iff check_c2062644816b_9 e h a
example : tests check_c2062644816b_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
