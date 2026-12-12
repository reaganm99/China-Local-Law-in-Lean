import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第七条（节选）　任何单位和个人都有权制止、投诉和举报损害南北两山绿化、破坏生态环境的行为。
单位及个人监督权核对
-/
def check_c7b9dc5af577_7 : Rule := ⟨.unit, "任何单位和个人都", "制止、投诉和举报损害南北两山绿化、破坏生态环境的行为",
    .stop, [.complain, .report], none⟩
theorem rule_c7b9dc5af577_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_c7b9dc5af577_7 e h a = .listed ↔ covered check_c7b9dc5af577_7 e h a :=
  covered_iff check_c7b9dc5af577_7 e h a
example : tests check_c7b9dc5af577_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第八条（节选）　任何单位和个人都有义务保护大景区自然资源、生态环境和公共设施，有权劝阻、制止和举报破坏大景区自然资源、生态环境和公共设施的行为。
单位及个人监督权核对
-/
def check_02bf2fd9aeaf_8 : Rule := ⟨.unit, "任何单位和个人都有义务保护大景区自然资源、生态环境和公共设施，", "劝阻、制止和举报破坏大景区自然资源、生态环境和公共设施的行为",
    .dissuade, [.stop, .report], none⟩
theorem rule_02bf2fd9aeaf_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_02bf2fd9aeaf_8 e h a = .listed ↔ covered check_02bf2fd9aeaf_8 e h a :=
  covered_iff check_02bf2fd9aeaf_8 e h a
example : tests check_02bf2fd9aeaf_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
