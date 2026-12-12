import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第九条（节选）　任何单位和个人都有权对违反本条例的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_89b2e074d9b3_9 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_89b2e074d9b3_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_89b2e074d9b3_9 e h a = .listed ↔ covered check_89b2e074d9b3_9 e h a :=
  covered_iff check_89b2e074d9b3_9 e h a
example : tests check_89b2e074d9b3_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第八条（节选）　任何单位和个人都有履行城市园林绿化的义务，对破坏城市园林绿化的行为，有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_0e413a032353_8 : Rule := ⟨.unit, "任何单位和个人都有履行城市园林绿化的义务，对破坏城市园林绿化的行为，", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_0e413a032353_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0e413a032353_8 e h a = .listed ↔ covered check_0e413a032353_8 e h a :=
  covered_iff check_0e413a032353_8 e h a
example : tests check_0e413a032353_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十二条（节选）　任何单位或者个人都有依法使用、保护市政工程设施的权利和义务，对违反本条例的行为，有权劝阻和举报。
单位及个人监督权核对
-/
def check_58a254635a00_12 : Rule := ⟨.unit, "任何单位或者个人都有依法使用、保护市政工程设施的权利和义务，对违反本条例的行为，", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_58a254635a00_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_58a254635a00_12 e h a = .listed ↔ covered check_58a254635a00_12 e h a :=
  covered_iff check_58a254635a00_12 e h a
example : tests check_58a254635a00_12 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第七条（节选）　任何单位和个人都有依法使用和保护城市公共排水设施的权利与义务，有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_8af34adee6d2_7 : Rule := ⟨.unit, "任何单位和个人都有依法使用和保护城市公共排水设施的权利与义务，", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_8af34adee6d2_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8af34adee6d2_7 e h a = .listed ↔ covered check_8af34adee6d2_7 e h a :=
  covered_iff check_8af34adee6d2_7 e h a
example : tests check_8af34adee6d2_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第四十条（节选）　对于违反城市更新相关规定的行为，任何单位和个人有权向市、县（市、区）人民政府及其有关部门投诉、举报；
单位及个人监督权核对
-/
def check_f15c3b689913_40 : Rule := ⟨.unit, "对于违反城市更新相关规定的行为，任何单位和个人", "向市、县（市、区）人民政府及其有关部门投诉、举报",
    .complain, [.report], some "市、县（市、区）人民政府及其有关部门"⟩
theorem rule_f15c3b689913_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_f15c3b689913_40 e h a = .listed ↔ covered check_f15c3b689913_40 e h a :=
  covered_iff check_f15c3b689913_40 e h a
example : tests check_f15c3b689913_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第十一条（节选）　任何单位和个人都有保护市花的义务，对损害市花的行为，有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_c1e68a807069_11 : Rule := ⟨.unit, "任何单位和个人都有保护市花的义务，对损害市花的行为，", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_c1e68a807069_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_c1e68a807069_11 e h a = .listed ↔ covered check_c1e68a807069_11 e h a :=
  covered_iff check_c1e68a807069_11 e h a
example : tests check_c1e68a807069_11 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第九条（节选）　任何单位和个人都有保护河道和堤防安全、维护河道生态环境的义务，有权对破坏河道和堤防安全、破坏河道生态环境等违反河道管理法律、法规的行为进行劝阻、制止和举报。
单位及个人监督权核对
-/
def check_9f9076951686_9 : Rule := ⟨.unit, "任何单位和个人都有保护河道和堤防安全、维护河道生态环境的义务，", "对破坏河道和堤防安全、破坏河道生态环境等违反河道管理法律、法规的行为进行劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_9f9076951686_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9f9076951686_9 e h a = .listed ↔ covered check_9f9076951686_9 e h a :=
  covered_iff check_9f9076951686_9 e h a
example : tests check_9f9076951686_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第六条（节选）　对违反本条例的行为，任何单位、个人均有权举报。
单位及个人监督权核对
-/
def check_05399d7e0318_6 : Rule := ⟨.unit, "对违反本条例的行为，任何单位、个人均", "举报",
    .report, [], none⟩
theorem rule_05399d7e0318_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_05399d7e0318_6 e h a = .listed ↔ covered check_05399d7e0318_6 e h a :=
  covered_iff check_05399d7e0318_6 e h a
example : tests check_05399d7e0318_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
