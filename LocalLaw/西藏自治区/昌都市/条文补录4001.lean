import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第六条（节选）　任何组织和个人都有享受良好绿化环境的权利，有履行保护绿化成果和绿化设施的义务，对破坏、损害绿化和绿化设施的行为，有权进行劝阻、投诉和举报。
组织及个人监督权核对
-/
def check_31bf17b1427c_6 : Rule := ⟨.organization, "任何组织和个人都有享受良好绿化环境的权利，有履行保护绿化成果和绿化设施的义务，对破坏、损害绿化和绿化设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_31bf17b1427c_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_31bf17b1427c_6 e h a = .listed ↔ covered check_31bf17b1427c_6 e h a :=
  covered_iff check_31bf17b1427c_6 e h a
example : tests check_31bf17b1427c_6 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十三条（节选）　对于违反爱国卫生工作的行为，任何单位和个人有权予以制止和举报。
单位及个人监督权核对
-/
def check_3f81fb051c07_23 : Rule := ⟨.unit, "对于违反爱国卫生工作的行为，任何单位和个人", "予以制止和举报",
    .stop, [.report], none⟩
theorem rule_3f81fb051c07_23 (e : Evidence) (h : Holder) (a : Act) :
    review check_3f81fb051c07_23 e h a = .listed ↔ covered check_3f81fb051c07_23 e h a :=
  covered_iff check_3f81fb051c07_23 e h a
example : tests check_3f81fb051c07_23 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十三条（节选）　任何单位和个人都有依法保护红色资源的义务，有权对破坏、损坏、侵占或者歪曲、丑化、亵渎、虚构、否定红色资源的行为进行劝阻、投诉、举报。
单位及个人监督权核对
-/
def check_4524668c2df9_23 : Rule := ⟨.unit, "任何单位和个人都有依法保护红色资源的义务，", "对破坏、损坏、侵占或者歪曲、丑化、亵渎、虚构、否定红色资源的行为进行劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_4524668c2df9_23 (e : Evidence) (h : Holder) (a : Act) :
    review check_4524668c2df9_23 e h a = .listed ↔ covered check_4524668c2df9_23 e h a :=
  covered_iff check_4524668c2df9_23 e h a
example : tests check_4524668c2df9_23 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十条（节选）　任何单位和个人都有保护饮用水水源地安全的义务，有权对污染和破坏饮用水水源地生态环境以及保护设施的行为进行制止和检举。
单位及个人监督权核对
-/
def check_a12d7e6b2700_10 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源地安全的义务，", "对污染和破坏饮用水水源地生态环境以及保护设施的行为进行制止和检举",
    .stop, [.denounce], none⟩
theorem rule_a12d7e6b2700_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a12d7e6b2700_10 e h a = .listed ↔ covered check_a12d7e6b2700_10 e h a :=
  covered_iff check_a12d7e6b2700_10 e h a
example : tests check_a12d7e6b2700_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
