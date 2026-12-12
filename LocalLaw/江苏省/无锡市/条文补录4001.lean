import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第九条（节选）　任何单位和个人都有节约用水的义务，并有权对浪费用水的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_6c0c2b241c1d_9 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，并", "对浪费用水的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6c0c2b241c1d_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_6c0c2b241c1d_9 e h a = .listed ↔ covered check_6c0c2b241c1d_9 e h a :=
  covered_iff check_6c0c2b241c1d_9 e h a
example : tests check_6c0c2b241c1d_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第八条（节选）　任何单位和个人都有权制止和举报损害城市照明设施的行为。
单位及个人监督权核对
-/
def check_40e31bcb6950_8 : Rule := ⟨.unit, "任何单位和个人都", "制止和举报损害城市照明设施的行为",
    .stop, [.report], none⟩
theorem rule_40e31bcb6950_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_40e31bcb6950_8 e h a = .listed ↔ covered check_40e31bcb6950_8 e h a :=
  covered_iff check_40e31bcb6950_8 e h a
example : tests check_40e31bcb6950_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六十三条（节选）　任何单位和个人对建设工程的质量事故、质量缺陷和违法违规行为，都有权举报、控告、投诉。
单位及个人监督权核对
-/
def check_baea46f1855e_63 : Rule := ⟨.unit, "任何单位和个人对建设工程的质量事故、质量缺陷和违法违规行为，都", "举报、控告、投诉",
    .report, [.accuse, .complain], none⟩
theorem rule_baea46f1855e_63 (e : Evidence) (h : Holder) (a : Act) :
    review check_baea46f1855e_63 e h a = .listed ↔ covered check_baea46f1855e_63 e h a :=
  covered_iff check_baea46f1855e_63 e h a
example : tests check_baea46f1855e_63 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第八条（节选）　任何单位和个人都有保护排水设施的义务，有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_949201351e5f_8 : Rule := ⟨.unit, "任何单位和个人都有保护排水设施的义务，", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_949201351e5f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_949201351e5f_8 e h a = .listed ↔ covered check_949201351e5f_8 e h a :=
  covered_iff check_949201351e5f_8 e h a
example : tests check_949201351e5f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第八条（节选）　任何单位和个人都有节约用水的义务，有权对违反本条例的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_27c77244cd8b_8 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，", "对违反本条例的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_27c77244cd8b_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_27c77244cd8b_8 e h a = .listed ↔ covered check_27c77244cd8b_8 e h a :=
  covered_iff check_27c77244cd8b_8 e h a
example : tests check_27c77244cd8b_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第八条（节选）　任何单位和个人对海绵城市建设工程质量事故、质量缺陷，都有权投诉、举报。
单位及个人监督权核对
-/
def check_7af869af640b_8 : Rule := ⟨.unit, "任何单位和个人对海绵城市建设工程质量事故、质量缺陷，都", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_7af869af640b_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_7af869af640b_8 e h a = .listed ↔ covered check_7af869af640b_8 e h a :=
  covered_iff check_7af869af640b_8 e h a
example : tests check_7af869af640b_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第六条（节选）　任何单位和个人都有保护蔬菜基地的义务，对侵占、破坏蔬菜基地的行为有权进行举报。
单位及个人监督权核对
-/
def check_94962c93f18d_6 : Rule := ⟨.unit, "任何单位和个人都有保护蔬菜基地的义务，对侵占、破坏蔬菜基地的行为", "进行举报",
    .report, [], none⟩
theorem rule_94962c93f18d_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_94962c93f18d_6 e h a = .listed ↔ covered check_94962c93f18d_6 e h a :=
  covered_iff check_94962c93f18d_6 e h a
example : tests check_94962c93f18d_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第六条（节选）　任何单位和个人都有保护蠡湖景区内自然生态环境、文物保护单位、历史建筑、旅游景观和景区配套设施、设备的义务，有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_1c39d13e45bf_6 : Rule := ⟨.unit, "任何单位和个人都有保护蠡湖景区内自然生态环境、文物保护单位、历史建筑、旅游景观和景区配套设施、设备的义务，", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_1c39d13e45bf_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_1c39d13e45bf_6 e h a = .listed ↔ covered check_1c39d13e45bf_6 e h a :=
  covered_iff check_1c39d13e45bf_6 e h a
example : tests check_1c39d13e45bf_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
