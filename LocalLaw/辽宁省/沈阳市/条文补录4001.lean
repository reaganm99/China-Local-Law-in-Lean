import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第七条（节选）　任何单位和个人都有保护历史文化名城的义务，并有权劝阻、检举和控告破坏历史文化名城的行为。
单位及个人监督权核对
-/
def check_cdd50cb917f6_7 : Rule := ⟨.unit, "任何单位和个人都有保护历史文化名城的义务，并", "劝阻、检举和控告破坏历史文化名城的行为",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_cdd50cb917f6_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_cdd50cb917f6_7 e h a = .listed ↔ covered check_cdd50cb917f6_7 e h a :=
  covered_iff check_cdd50cb917f6_7 e h a
example : tests check_cdd50cb917f6_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第八条（节选）　任何单位和个人都有依法使用城市排水设施的权利和保护城市排水设施的义务，并有权对违反本条例的行为进行制止、举报。
单位及个人监督权核对
-/
def check_e391dbe112de_8 : Rule := ⟨.unit, "任何单位和个人都有依法使用城市排水设施的权利和保护城市排水设施的义务，并", "对违反本条例的行为进行制止、举报",
    .stop, [.report], none⟩
theorem rule_e391dbe112de_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_e391dbe112de_8 e h a = .listed ↔ covered check_e391dbe112de_8 e h a :=
  covered_iff check_e391dbe112de_8 e h a
example : tests check_e391dbe112de_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第七条（节选）　任何单位和个人均有依法使用、保护城市道路的权利和义务，并有权对违反本条例的行为予以制止、举报。
单位及个人监督权核对
-/
def check_986a460e49dd_7 : Rule := ⟨.unit, "任何单位和个人均有依法使用、保护城市道路的权利和义务，并", "对违反本条例的行为予以制止、举报",
    .stop, [.report], none⟩
theorem rule_986a460e49dd_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_986a460e49dd_7 e h a = .listed ↔ covered check_986a460e49dd_7 e h a :=
  covered_iff check_986a460e49dd_7 e h a
example : tests check_986a460e49dd_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十三条（节选）　任何单位和个人对市政工程的质量事故、质量缺陷都有权向市或者区、县（市）建设主管部门或者其他有关部门进行检举、控告、投诉。
单位及个人监督权核对
-/
def check_62c7126ac2c4_23 : Rule := ⟨.unit, "任何单位和个人对市政工程的质量事故、质量缺陷都", "向市或者区、县（市）建设主管部门或者其他有关部门进行检举、控告、投诉",
    .denounce, [.accuse, .complain], some "市或者区、县（市）建设主管部门或者其他有关部门"⟩
theorem rule_62c7126ac2c4_23 (e : Evidence) (h : Holder) (a : Act) :
    review check_62c7126ac2c4_23 e h a = .listed ↔ covered check_62c7126ac2c4_23 e h a :=
  covered_iff check_62c7126ac2c4_23 e h a
example : tests check_62c7126ac2c4_23 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十条（节选）　任何单位和个人都有保护水环境的义务，并有权对污染损害水环境的行为进行检举。
单位及个人监督权核对
-/
def check_f52b376657da_10 : Rule := ⟨.unit, "任何单位和个人都有保护水环境的义务，并", "对污染损害水环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_f52b376657da_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_f52b376657da_10 e h a = .listed ↔ covered check_f52b376657da_10 e h a :=
  covered_iff check_f52b376657da_10 e h a
example : tests check_f52b376657da_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
