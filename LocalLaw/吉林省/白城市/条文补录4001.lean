import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十条（节选）　任何单位和个人都有依法保护城址的义务，对破坏城址的行为有权进行劝阻、举报。
单位及个人监督权核对
-/
def check_ad708deb756c_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护城址的义务，对破坏城址的行为", "进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_ad708deb756c_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_ad708deb756c_10 e h a = .listed ↔ covered check_ad708deb756c_10 e h a :=
  covered_iff check_ad708deb756c_10 e h a
example : tests check_ad708deb756c_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第八条（节选）　对于破坏绿化及其设施的行为，任何单位和个人都有权劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_4759872cec30_8 : Rule := ⟨.unit, "对于破坏绿化及其设施的行为，任何单位和个人都", "劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_4759872cec30_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_4759872cec30_8 e h a = .listed ↔ covered check_4759872cec30_8 e h a :=
  covered_iff check_4759872cec30_8 e h a
example : tests check_4759872cec30_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第七条（节选）　任何单位和个人都有享受良好市容和环境卫生的权利，有维护市容整洁、保持卫生清洁、爱护环境卫生设施的义务，对损害、破坏市容和环境卫生的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_0a0afbdea6a5_7 : Rule := ⟨.unit, "任何单位和个人都有享受良好市容和环境卫生的权利，有维护市容整洁、保持卫生清洁、爱护环境卫生设施的义务，对损害、破坏市容和环境卫生的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_0a0afbdea6a5_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_0a0afbdea6a5_7 e h a = .listed ↔ covered check_0a0afbdea6a5_7 e h a :=
  covered_iff check_0a0afbdea6a5_7 e h a
example : tests check_0a0afbdea6a5_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第八条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_6e6f0c4a01d3_8 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6e6f0c4a01d3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_6e6f0c4a01d3_8 e h a = .listed ↔ covered check_6e6f0c4a01d3_8 e h a :=
  covered_iff check_6e6f0c4a01d3_8 e h a
example : tests check_6e6f0c4a01d3_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
