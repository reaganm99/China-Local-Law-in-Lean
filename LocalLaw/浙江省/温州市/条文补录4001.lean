import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第十三条（节选）　任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
单位及个人监督权核对
-/
def check_997e8192ec38_13 : Rule := ⟨.unit, "任何单位和个人对于违法养犬行为，", "进行劝阻、举报和投诉",
    .dissuade, [.report, .complain], none⟩
theorem rule_997e8192ec38_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_997e8192ec38_13 e h a = .listed ↔ covered check_997e8192ec38_13 e h a :=
  covered_iff check_997e8192ec38_13 e h a
example : tests check_997e8192ec38_13 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第八条（节选）　任何单位和个人都有依法保护泰顺廊桥的义务，有权劝阻、举报破坏泰顺廊桥的行为。
单位及个人监督权核对
-/
def check_b8aa228f2dde_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护泰顺廊桥的义务，", "劝阻、举报破坏泰顺廊桥的行为",
    .dissuade, [.report], none⟩
theorem rule_b8aa228f2dde_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b8aa228f2dde_8 e h a = .listed ↔ covered check_b8aa228f2dde_8 e h a :=
  covered_iff check_b8aa228f2dde_8 e h a
example : tests check_b8aa228f2dde_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
