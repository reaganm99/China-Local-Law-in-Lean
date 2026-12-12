import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第九条（节选）　任何单位和个人有保护城墙的义务，有权制止、举报损害或者破坏城墙的行为。
单位及个人监督权核对
-/
def check_36ace71d0dac_9 : Rule := ⟨.unit, "任何单位和个人有保护城墙的义务，", "制止、举报损害或者破坏城墙的行为",
    .stop, [.report], none⟩
theorem rule_36ace71d0dac_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_36ace71d0dac_9 e h a = .listed ↔ covered check_36ace71d0dac_9 e h a :=
  covered_iff check_36ace71d0dac_9 e h a
example : tests check_36ace71d0dac_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十四条（节选）　任何单位和个人都有权对违反本条例的行为进行举报。
单位及个人监督权核对
-/
def check_7d869faea8dd_24 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行举报",
    .report, [], none⟩
theorem rule_7d869faea8dd_24 (e : Evidence) (h : Holder) (a : Act) :
    review check_7d869faea8dd_24 e h a = .listed ↔ covered check_7d869faea8dd_24 e h a :=
  covered_iff check_7d869faea8dd_24 e h a
example : tests check_7d869faea8dd_24 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十九条（节选）　任何单位和个人都有权对破坏、损毁南朝陵墓石刻的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_d871679cdd1c_19 : Rule := ⟨.unit, "任何单位和个人都", "对破坏、损毁南朝陵墓石刻的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_d871679cdd1c_19 (e : Evidence) (h : Holder) (a : Act) :
    review check_d871679cdd1c_19 e h a = .listed ↔ covered check_d871679cdd1c_19 e h a :=
  covered_iff check_d871679cdd1c_19 e h a
example : tests check_d871679cdd1c_19 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十八条（节选）　任何单位和个人都有权对造成固体废物污染环境的单位和个人进行举报。
单位及个人监督权核对
-/
def check_121b064c85d5_18 : Rule := ⟨.unit, "任何单位和个人都", "对造成固体废物污染环境的单位和个人进行举报",
    .report, [], none⟩
theorem rule_121b064c85d5_18 (e : Evidence) (h : Holder) (a : Act) :
    review check_121b064c85d5_18 e h a = .listed ↔ covered check_121b064c85d5_18 e h a :=
  covered_iff check_121b064c85d5_18 e h a
example : tests check_121b064c85d5_18 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第五条（节选）　任何单位和个人都有保护城市道路设施的义务，并有权对违反本条例的行为进行检举控告。
单位及个人监督权核对
-/
def check_bb4c8abab332_5 : Rule := ⟨.unit, "任何单位和个人都有保护城市道路设施的义务，并", "对违反本条例的行为进行检举控告",
    .denounce, [.accuse], none⟩
theorem rule_bb4c8abab332_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_bb4c8abab332_5 e h a = .listed ↔ covered check_bb4c8abab332_5 e h a :=
  covered_iff check_bb4c8abab332_5 e h a
example : tests check_bb4c8abab332_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第八条（节选）　任何单位和个人有依法保护风景名胜资源、设施和环境的义务，有权制止、举报风景名胜区内的违法、违规行为。
单位及个人监督权核对
-/
def check_76c6519fcf02_8 : Rule := ⟨.unit, "任何单位和个人有依法保护风景名胜资源、设施和环境的义务，", "制止、举报风景名胜区内的违法、违规行为",
    .stop, [.report], none⟩
theorem rule_76c6519fcf02_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_76c6519fcf02_8 e h a = .listed ↔ covered check_76c6519fcf02_8 e h a :=
  covered_iff check_76c6519fcf02_8 e h a
example : tests check_76c6519fcf02_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第八条（节选）　任何单位和个人都有保护汤山旅游资源、设施和环境的义务，并有权检举破坏旅游资源、设施和环境的行为。
单位及个人监督权核对
-/
def check_4e05b612cca1_8 : Rule := ⟨.unit, "任何单位和个人都有保护汤山旅游资源、设施和环境的义务，并", "检举破坏旅游资源、设施和环境的行为",
    .denounce, [], none⟩
theorem rule_4e05b612cca1_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_4e05b612cca1_8 e h a = .listed ↔ covered check_4e05b612cca1_8 e h a :=
  covered_iff check_4e05b612cca1_8 e h a
example : tests check_4e05b612cca1_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第五条（节选）　任何单位和个人都有保护渔业资源的义务，有权制止、检举和控告破坏渔业资源的行为。
单位及个人监督权核对
-/
def check_1e05d82c6c55_5 : Rule := ⟨.unit, "任何单位和个人都有保护渔业资源的义务，", "制止、检举和控告破坏渔业资源的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_1e05d82c6c55_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_1e05d82c6c55_5 e h a = .listed ↔ covered check_1e05d82c6c55_5 e h a :=
  covered_iff check_1e05d82c6c55_5 e h a
example : tests check_1e05d82c6c55_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，对破坏湿地的行为有权举报或者控告。
单位及个人监督权核对
-/
def check_917950f65257_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，对破坏湿地的行为", "举报或者控告",
    .report, [.accuse], none⟩
theorem rule_917950f65257_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_917950f65257_9 e h a = .listed ↔ covered check_917950f65257_9 e h a :=
  covered_iff check_917950f65257_9 e h a
example : tests check_917950f65257_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第六条（节选）　任何单位和个人都有保护景区资源、环境和设施的义务，有权举报、制止破坏景区环境、资源和设施的行为。
单位及个人监督权核对
-/
def check_9cf3b30dee67_6 : Rule := ⟨.unit, "任何单位和个人都有保护景区资源、环境和设施的义务，", "举报、制止破坏景区环境、资源和设施的行为",
    .report, [.stop], none⟩
theorem rule_9cf3b30dee67_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_9cf3b30dee67_6 e h a = .listed ↔ covered check_9cf3b30dee67_6 e h a :=
  covered_iff check_9cf3b30dee67_6 e h a
example : tests check_9cf3b30dee67_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第九条（节选）　任何单位和个人有保护红色文化资源的义务，有权对破坏、损毁或者歪曲、丑化、亵渎红色文化资源的行为进行劝阻、制止、检举或者控告。
单位及个人监督权核对
-/
def check_95c5d8b0a110_9 : Rule := ⟨.unit, "任何单位和个人有保护红色文化资源的义务，", "对破坏、损毁或者歪曲、丑化、亵渎红色文化资源的行为进行劝阻、制止、检举或者控告",
    .dissuade, [.stop, .denounce, .accuse], none⟩
theorem rule_95c5d8b0a110_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_95c5d8b0a110_9 e h a = .listed ↔ covered check_95c5d8b0a110_9 e h a :=
  covered_iff check_95c5d8b0a110_9 e h a
example : tests check_95c5d8b0a110_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第七条（节选）　任何单位和个人都有保护景区资源、设施和环境的义务，并有权制止、检举破坏景区资源、设施和环境的行为。
单位及个人监督权核对
-/
def check_f727755933b9_7 : Rule := ⟨.unit, "任何单位和个人都有保护景区资源、设施和环境的义务，并", "制止、检举破坏景区资源、设施和环境的行为",
    .stop, [.denounce], none⟩
theorem rule_f727755933b9_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f727755933b9_7 e h a = .listed ↔ covered check_f727755933b9_7 e h a :=
  covered_iff check_f727755933b9_7 e h a
example : tests check_f727755933b9_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
