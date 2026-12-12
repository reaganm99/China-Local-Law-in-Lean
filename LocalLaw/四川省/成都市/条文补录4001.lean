import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三条（节选）　任何单位和个人均有保护渔业资源的义务，对破坏渔业资源的行为有权制止、检举。
单位及个人监督权核对
-/
def check_10943c2a2fd2_3 : Rule := ⟨.unit, "任何单位和个人均有保护渔业资源的义务，对破坏渔业资源的行为", "制止、检举",
    .stop, [.denounce], none⟩
theorem rule_10943c2a2fd2_3 (e : Evidence) (h : Holder) (a : Act) :
    review check_10943c2a2fd2_3 e h a = .listed ↔ covered check_10943c2a2fd2_3 e h a :=
  covered_iff check_10943c2a2fd2_3 e h a
example : tests check_10943c2a2fd2_3 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第九条（节选）　任何单位和个人都有依法保护历史建筑和历史文化街区的义务，对损坏、破坏历史建筑和历史文化街区的行为有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_25e98c4a04dc_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护历史建筑和历史文化街区的义务，对损坏、破坏历史建筑和历史文化街区的行为", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_25e98c4a04dc_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_25e98c4a04dc_9 e h a = .listed ↔ covered check_25e98c4a04dc_9 e h a :=
  covered_iff check_25e98c4a04dc_9 e h a
example : tests check_25e98c4a04dc_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第九条（节选）　任何单位和个人都有权对破坏历史文化名镇、名村和传统村落的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_9df9ff1376d5_9 : Rule := ⟨.unit, "任何单位和个人都", "对破坏历史文化名镇、名村和传统村落的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_9df9ff1376d5_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9df9ff1376d5_9 e h a = .listed ↔ covered check_9df9ff1376d5_9 e h a :=
  covered_iff check_9df9ff1376d5_9 e h a
example : tests check_9df9ff1376d5_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第八条（节选）　对破坏城市景观风貌的行为，任何单位和个人都有权劝阻和举报。
单位及个人监督权核对
-/
def check_9bd4cf5abcf3_8 : Rule := ⟨.unit, "对破坏城市景观风貌的行为，任何单位和个人都", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_9bd4cf5abcf3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_9bd4cf5abcf3_8 e h a = .listed ↔ covered check_9bd4cf5abcf3_8 e h a :=
  covered_iff check_9bd4cf5abcf3_8 e h a
example : tests check_9bd4cf5abcf3_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第八条（节选）　任何单位和个人都有保护排水与污水处理设施的义务，有权对违反本条例的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_c61c57343173_8 : Rule := ⟨.unit, "任何单位和个人都有保护排水与污水处理设施的义务，", "对违反本条例的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_c61c57343173_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c61c57343173_8 e h a = .listed ↔ covered check_c61c57343173_8 e h a :=
  covered_iff check_c61c57343173_8 e h a
example : tests check_c61c57343173_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第六十四条（节选）　任何单位和个人都有权对违反生活垃圾管理规定的行为向城市管理部门或者镇人民政府、街道办事处投诉和举报。
单位及个人监督权核对
-/
def check_2a90d6335968_64 : Rule := ⟨.unit, "任何单位和个人都", "对违反生活垃圾管理规定的行为向城市管理部门或者镇人民政府、街道办事处投诉和举报",
    .complain, [.report], some "城市管理部门或者镇人民政府、街道办事处"⟩
theorem rule_2a90d6335968_64 (e : Evidence) (h : Holder) (a : Act) :
    review check_2a90d6335968_64 e h a = .listed ↔ covered check_2a90d6335968_64 e h a :=
  covered_iff check_2a90d6335968_64 e h a
example : tests check_2a90d6335968_64 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
