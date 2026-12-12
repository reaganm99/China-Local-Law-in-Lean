import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第七条（节选）　任何单位和个人都有依法使用城镇排水设施的权利和保护城镇排水设施的义务，有权对违反本条例规定的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_fad214dbd945_7 : Rule := ⟨.unit, "任何单位和个人都有依法使用城镇排水设施的权利和保护城镇排水设施的义务，", "对违反本条例规定的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_fad214dbd945_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_fad214dbd945_7 e h a = .listed ↔ covered check_fad214dbd945_7 e h a :=
  covered_iff check_fad214dbd945_7 e h a
example : tests check_fad214dbd945_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第七条（节选）　任何单位和个人都有享受整洁优美市容环境的权利，负有维护市容环境的义务，对破坏市容环境的行为有权劝阻、制止和举报。
单位及个人监督权核对
-/
def check_8187ee855d7d_7 : Rule := ⟨.unit, "任何单位和个人都有享受整洁优美市容环境的权利，负有维护市容环境的义务，对破坏市容环境的行为", "劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_8187ee855d7d_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8187ee855d7d_7 e h a = .listed ↔ covered check_8187ee855d7d_7 e h a :=
  covered_iff check_8187ee855d7d_7 e h a
example : tests check_8187ee855d7d_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第八条（节选）　任何单位和个人都有保护沿海防护林的义务，对破坏沿海防护林的违法行为，有权制止和检举。
单位及个人监督权核对
-/
def check_ca4279ab4aa8_8 : Rule := ⟨.unit, "任何单位和个人都有保护沿海防护林的义务，对破坏沿海防护林的违法行为，", "制止和检举",
    .stop, [.denounce], none⟩
theorem rule_ca4279ab4aa8_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ca4279ab4aa8_8 e h a = .listed ↔ covered check_ca4279ab4aa8_8 e h a :=
  covered_iff check_ca4279ab4aa8_8 e h a
example : tests check_ca4279ab4aa8_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第三十三条（节选）　任何单位和个人都有权对违反本条例规定的行为进行制止、举报和投诉。
单位及个人监督权核对
-/
def check_56ab34e53f30_33 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例规定的行为进行制止、举报和投诉",
    .stop, [.report, .complain], none⟩
theorem rule_56ab34e53f30_33 (e : Evidence) (h : Holder) (a : Act) :
    review check_56ab34e53f30_33 e h a = .listed ↔ covered check_56ab34e53f30_33 e h a :=
  covered_iff check_56ab34e53f30_33 e h a
example : tests check_56ab34e53f30_33 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
