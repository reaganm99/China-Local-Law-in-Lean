import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第三十五条（节选）　任何单位和个人对交通工程建设中违反国家法律、法规的行为、工程质量安全事故和质量缺陷、安全事故隐患，有权投诉、检举、控告。
单位及个人监督权核对
-/
def check_80fadcb6927e_35 : Rule := ⟨.unit, "任何单位和个人对交通工程建设中违反国家法律、法规的行为、工程质量安全事故和质量缺陷、安全事故隐患，", "投诉、检举、控告",
    .complain, [.denounce, .accuse], none⟩
theorem rule_80fadcb6927e_35 (e : Evidence) (h : Holder) (a : Act) :
    review check_80fadcb6927e_35 e h a = .listed ↔ covered check_80fadcb6927e_35 e h a :=
  covered_iff check_80fadcb6927e_35 e h a
example : tests check_80fadcb6927e_35 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第九条（节选）　任何单位和个人都有权对破坏历史文化名城保护对象的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_f480ea87c881_9 : Rule := ⟨.unit, "任何单位和个人都", "对破坏历史文化名城保护对象的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_f480ea87c881_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f480ea87c881_9 e h a = .listed ↔ covered check_f480ea87c881_9 e h a :=
  covered_iff check_f480ea87c881_9 e h a
example : tests check_f480ea87c881_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第六条（节选）　对破坏城市绿化和绿化设施的行为，任何单位和个人有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_1b4dd39acc1e_6 : Rule := ⟨.unit, "对破坏城市绿化和绿化设施的行为，任何单位和个人", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_1b4dd39acc1e_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_1b4dd39acc1e_6 e h a = .listed ↔ covered check_1b4dd39acc1e_6 e h a :=
  covered_iff check_1b4dd39acc1e_6 e h a
example : tests check_1b4dd39acc1e_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第九条（节选）　任何单位和个人都有保护古城墙的义务，有权举报损害或者破坏古城墙的行为。
单位及个人监督权核对
-/
def check_310a62bb0129_9 : Rule := ⟨.unit, "任何单位和个人都有保护古城墙的义务，", "举报损害或者破坏古城墙的行为",
    .report, [], none⟩
theorem rule_310a62bb0129_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_310a62bb0129_9 e h a = .listed ↔ covered check_310a62bb0129_9 e h a :=
  covered_iff check_310a62bb0129_9 e h a
example : tests check_310a62bb0129_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第七条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例、损害市政设施的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_8afb9d0ad596_7 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例、损害市政设施的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_8afb9d0ad596_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8afb9d0ad596_7 e h a = .listed ↔ covered check_8afb9d0ad596_7 e h a :=
  covered_iff check_8afb9d0ad596_7 e h a
example : tests check_8afb9d0ad596_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，并有权劝阻、举报、控告破坏湿地的行为。
单位及个人监督权核对
-/
def check_c2bb5514f5c1_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，并", "劝阻、举报、控告破坏湿地的行为",
    .dissuade, [.report, .accuse], none⟩
theorem rule_c2bb5514f5c1_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_c2bb5514f5c1_9 e h a = .listed ↔ covered check_c2bb5514f5c1_9 e h a :=
  covered_iff check_c2bb5514f5c1_9 e h a
example : tests check_c2bb5514f5c1_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第四条（节选）　任何单位和个人都有保护声环境的义务，并有权对造成噪声污染者进行举报。
单位及个人监督权核对
-/
def check_3c3f403e91cb_4 : Rule := ⟨.unit, "任何单位和个人都有保护声环境的义务，并", "对造成噪声污染者进行举报",
    .report, [], none⟩
theorem rule_3c3f403e91cb_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_3c3f403e91cb_4 e h a = .listed ↔ covered check_3c3f403e91cb_4 e h a :=
  covered_iff check_3c3f403e91cb_4 e h a
example : tests check_3c3f403e91cb_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十条（节选）　任何单位和个人都有依法保护良渚古城遗址的义务，有权举报破坏良渚古城遗址的行为。
单位及个人监督权核对
-/
def check_89cebb83f849_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护良渚古城遗址的义务，", "举报破坏良渚古城遗址的行为",
    .report, [], none⟩
theorem rule_89cebb83f849_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_89cebb83f849_10 e h a = .listed ↔ covered check_89cebb83f849_10 e h a :=
  covered_iff check_89cebb83f849_10 e h a
example : tests check_89cebb83f849_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二十一条（节选）　任何单位和个人都有保护西湖文化景观的义务，有权制止、举报破坏西湖文化景观的行为。
单位及个人监督权核对
-/
def check_e0a9b96423fb_21 : Rule := ⟨.unit, "任何单位和个人都有保护西湖文化景观的义务，", "制止、举报破坏西湖文化景观的行为",
    .stop, [.report], none⟩
theorem rule_e0a9b96423fb_21 (e : Evidence) (h : Holder) (a : Act) :
    review check_e0a9b96423fb_21 e h a = .listed ↔ covered check_e0a9b96423fb_21 e h a :=
  covered_iff check_e0a9b96423fb_21 e h a
example : tests check_e0a9b96423fb_21 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第九条（节选）　任何单位和个人都有保护风景名胜资源、自然生态环境和风景区设施的义务，并有权举报、制止破坏风景名胜资源、自然生态环境和风景区设施的行为。
单位及个人监督权核对
-/
def check_c7039608f55f_9 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源、自然生态环境和风景区设施的义务，并", "举报、制止破坏风景名胜资源、自然生态环境和风景区设施的行为",
    .report, [.stop], none⟩
theorem rule_c7039608f55f_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_c7039608f55f_9 e h a = .listed ↔ covered check_c7039608f55f_9 e h a :=
  covered_iff check_c7039608f55f_9 e h a
example : tests check_c7039608f55f_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第九条（节选）　任何单位和个人都有保护湿地公园的湿地资源、生态环境和人文历史风貌资源的义务，并有权举报破坏行为。
单位及个人监督权核对
-/
def check_4a4ad3f009f2_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地公园的湿地资源、生态环境和人文历史风貌资源的义务，并", "举报破坏行为",
    .report, [], none⟩
theorem rule_4a4ad3f009f2_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_4a4ad3f009f2_9 e h a = .listed ↔ covered check_4a4ad3f009f2_9 e h a :=
  covered_iff check_4a4ad3f009f2_9 e h a
example : tests check_4a4ad3f009f2_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
