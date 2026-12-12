import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第七条（节选）　任何单位和个人都有保护公园的义务，有权对破坏公园的违法行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_418d09fd4e43_7 : Rule := ⟨.unit, "任何单位和个人都有保护公园的义务，", "对破坏公园的违法行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_418d09fd4e43_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_418d09fd4e43_7 e h a = .listed ↔ covered check_418d09fd4e43_7 e h a :=
  covered_iff check_418d09fd4e43_7 e h a
example : tests check_418d09fd4e43_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第六条（节选）　任何单位和个人有权举报违反本条例规定的行为。
单位及个人监督权核对
-/
def check_9e2aeb89dcff_6 : Rule := ⟨.unit, "任何单位和个人", "举报违反本条例规定的行为",
    .report, [], none⟩
theorem rule_9e2aeb89dcff_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_9e2aeb89dcff_6 e h a = .listed ↔ covered check_9e2aeb89dcff_6 e h a :=
  covered_iff check_9e2aeb89dcff_6 e h a
example : tests check_9e2aeb89dcff_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第七条（节选）　任何单位和个人都有权制止、举报损害城市绿化的行为。
单位及个人监督权核对
-/
def check_108a9d5d5014_7 : Rule := ⟨.unit, "任何单位和个人都", "制止、举报损害城市绿化的行为",
    .stop, [.report], none⟩
theorem rule_108a9d5d5014_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_108a9d5d5014_7 e h a = .listed ↔ covered check_108a9d5d5014_7 e h a :=
  covered_iff check_108a9d5d5014_7 e h a
example : tests check_108a9d5d5014_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第七条（节选）　任何单位和个人都有依法保护寿州古城的义务，有权对破坏寿州古城的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_946d9b13395d_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护寿州古城的义务，", "对破坏寿州古城的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_946d9b13395d_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_946d9b13395d_7 e h a = .listed ↔ covered check_946d9b13395d_7 e h a :=
  covered_iff check_946d9b13395d_7 e h a
example : tests check_946d9b13395d_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
