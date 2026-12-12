import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第九条（节选）　任何单位和个人都有维护农村人居环境的义务，并有权对损害村容村貌和污染环境卫生等行为进行劝阻或者举报。
单位及个人监督权核对
-/
def check_9ba7285563b9_9 : Rule := ⟨.unit, "任何单位和个人都有维护农村人居环境的义务，并", "对损害村容村貌和污染环境卫生等行为进行劝阻或者举报",
    .dissuade, [.report], none⟩
theorem rule_9ba7285563b9_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9ba7285563b9_9 e h a = .listed ↔ covered check_9ba7285563b9_9 e h a :=
  covered_iff check_9ba7285563b9_9 e h a
example : tests check_9ba7285563b9_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第七条（节选）　任何单位和个人都有享受良好城市市容和环境卫生的权利,有维护城市市容和环境卫生的义务,对损害、破坏城市市容和环境卫生的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_aa906319a45d_7 : Rule := ⟨.unit, "任何单位和个人都有享受良好城市市容和环境卫生的权利,有维护城市市容和环境卫生的义务,对损害、破坏城市市容和环境卫生的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_aa906319a45d_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_aa906319a45d_7 e h a = .listed ↔ covered check_aa906319a45d_7 e h a :=
  covered_iff check_aa906319a45d_7 e h a
example : tests check_aa906319a45d_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第九条（节选）　任何单位和个人均有保护饮用水水源的义务，并有权检举污染、占用和破坏饮用水水源的行为。
单位及个人监督权核对
-/
def check_b01c60b5529a_9 : Rule := ⟨.unit, "任何单位和个人均有保护饮用水水源的义务，并", "检举污染、占用和破坏饮用水水源的行为",
    .denounce, [], none⟩
theorem rule_b01c60b5529a_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b01c60b5529a_9 e h a = .listed ↔ covered check_b01c60b5529a_9 e h a :=
  covered_iff check_b01c60b5529a_9 e h a
example : tests check_b01c60b5529a_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
