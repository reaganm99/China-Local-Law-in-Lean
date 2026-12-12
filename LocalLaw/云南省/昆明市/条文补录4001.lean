import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第九条（节选）　任何单位和个人对破坏城市市容和环境卫生、损坏环境卫生设施的行为有权劝阻、制止和举报。
单位及个人监督权核对
-/
def check_b2c1eed80d09_9 : Rule := ⟨.unit, "任何单位和个人对破坏城市市容和环境卫生、损坏环境卫生设施的行为", "劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_b2c1eed80d09_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b2c1eed80d09_9 e h a = .listed ↔ covered check_b2c1eed80d09_9 e h a :=
  covered_iff check_b2c1eed80d09_9 e h a
example : tests check_b2c1eed80d09_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第八条（节选）　任何单位和个人对违反本条例的行为，都有权予以劝阻、制止和举报。
单位及个人监督权核对
-/
def check_07a174633bef_8 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，都", "予以劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_07a174633bef_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_07a174633bef_8 e h a = .listed ↔ covered check_07a174633bef_8 e h a :=
  covered_iff check_07a174633bef_8 e h a
example : tests check_07a174633bef_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第五条（节选）　任何单位和个人对违反有关旅游法律、法规、规章的行为，均有权举报和投诉。
单位及个人监督权核对
-/
def check_16951e37d460_5 : Rule := ⟨.unit, "任何单位和个人对违反有关旅游法律、法规、规章的行为，均", "举报和投诉",
    .report, [.complain], none⟩
theorem rule_16951e37d460_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_16951e37d460_5 e h a = .listed ↔ covered check_16951e37d460_5 e h a :=
  covered_iff check_16951e37d460_5 e h a
example : tests check_16951e37d460_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十七条（节选）　任何单位和个人对违反本条例的行为，有权向有关行政管理部门举报、投诉。
单位及个人监督权核对
-/
def check_9134a8b2eaa8_27 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，", "向有关行政管理部门举报、投诉",
    .report, [.complain], some "有关行政管理部门"⟩
theorem rule_9134a8b2eaa8_27 (e : Evidence) (h : Holder) (a : Act) :
    review check_9134a8b2eaa8_27 e h a = .listed ↔ covered check_9134a8b2eaa8_27 e h a :=
  covered_iff check_9134a8b2eaa8_27 e h a
example : tests check_9134a8b2eaa8_27 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第五条（节选）　任何单位和个人都有保护石林风景名胜区资源和环境的义务，并有权对损害石林风景名胜区资源和环境的行为进行制止、检举。
单位及个人监督权核对
-/
def check_55771e4f3040_5 : Rule := ⟨.unit, "任何单位和个人都有保护石林风景名胜区资源和环境的义务，并", "对损害石林风景名胜区资源和环境的行为进行制止、检举",
    .stop, [.denounce], none⟩
theorem rule_55771e4f3040_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_55771e4f3040_5 e h a = .listed ↔ covered check_55771e4f3040_5 e h a :=
  covered_iff check_55771e4f3040_5 e h a
example : tests check_55771e4f3040_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
