import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第九条（节选）　对违反国家和省有关规定的农村集体经济活动以及增加农民负担的有关事项，任何单位和个人有权向农村审计机构举报。
单位及个人监督权核对
-/
def check_533c0384460f_9 : Rule := ⟨.unit, "对违反国家和省有关规定的农村集体经济活动以及增加农民负担的有关事项，任何单位和个人", "向农村审计机构举报",
    .report, [], some "农村审计机构"⟩
theorem rule_533c0384460f_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_533c0384460f_9 e h a = .listed ↔ covered check_533c0384460f_9 e h a :=
  covered_iff check_533c0384460f_9 e h a
example : tests check_533c0384460f_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十九条（节选）　任何单位和个人有权对违反本条例的行为进行投诉和举报。
单位及个人监督权核对
-/
def check_cb72b751a051_49 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_cb72b751a051_49 (e : Evidence) (h : Holder) (a : Act) :
    review check_cb72b751a051_49 e h a = .listed ↔ covered check_cb72b751a051_49 e h a :=
  covered_iff check_cb72b751a051_49 e h a
example : tests check_cb72b751a051_49 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十条（节选）　任何单位和个人都有享受良好城市市容和环境卫生的权利，有维护城市市容和环境卫生的义务，对损害、破坏城市市容和环境卫生的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_fc175734a1ee_10 : Rule := ⟨.unit, "任何单位和个人都有享受良好城市市容和环境卫生的权利，有维护城市市容和环境卫生的义务，对损害、破坏城市市容和环境卫生的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_fc175734a1ee_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_fc175734a1ee_10 e h a = .listed ↔ covered check_fc175734a1ee_10 e h a :=
  covered_iff check_fc175734a1ee_10 e h a
example : tests check_fc175734a1ee_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第九条（节选）　任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并有权对破坏水土资源、造成水土流失的行为进行制止和举报。
单位及个人监督权核对
-/
def check_090c60e210c8_9 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并", "对破坏水土资源、造成水土流失的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_090c60e210c8_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_090c60e210c8_9 e h a = .listed ↔ covered check_090c60e210c8_9 e h a :=
  covered_iff check_090c60e210c8_9 e h a
example : tests check_090c60e210c8_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，对破坏湿地的行为有权举报或者控告。
单位及个人监督权核对
-/
def check_09d8848d4898_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，对破坏湿地的行为", "举报或者控告",
    .report, [.accuse], none⟩
theorem rule_09d8848d4898_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_09d8848d4898_9 e h a = .listed ↔ covered check_09d8848d4898_9 e h a :=
  covered_iff check_09d8848d4898_9 e h a
example : tests check_09d8848d4898_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第七条（节选）　任何单位和个人都有保护环境的义务，并有权对污染辐射环境的行为检举或者控告。
单位及个人监督权核对
-/
def check_480a04fad682_7 : Rule := ⟨.unit, "任何单位和个人都有保护环境的义务，并", "对污染辐射环境的行为检举或者控告",
    .denounce, [.accuse], none⟩
theorem rule_480a04fad682_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_480a04fad682_7 e h a = .listed ↔ covered check_480a04fad682_7 e h a :=
  covered_iff check_480a04fad682_7 e h a
example : tests check_480a04fad682_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四条（节选）　任何单位和个人都有爱护高速公路、高速公路用地及高速公路附属设施的义务，有权检举和控告破坏、损坏高速公路、高速公路用地、高速公路附属设施和影响高速公路安全的行为。
单位及个人监督权核对
-/
def check_b7611b55c640_4 : Rule := ⟨.unit, "任何单位和个人都有爱护高速公路、高速公路用地及高速公路附属设施的义务，", "检举和控告破坏、损坏高速公路、高速公路用地、高速公路附属设施和影响高速公路安全的行为",
    .denounce, [.accuse], none⟩
theorem rule_b7611b55c640_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_b7611b55c640_4 e h a = .listed ↔ covered check_b7611b55c640_4 e h a :=
  covered_iff check_b7611b55c640_4 e h a
example : tests check_b7611b55c640_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第九条（节选）　任何组织和个人都有权对破坏黑土地的行为进行举报。
组织及个人监督权核对
-/
def check_39b7b0810824_9 : Rule := ⟨.organization, "任何组织和个人都", "对破坏黑土地的行为进行举报",
    .report, [], none⟩
theorem rule_39b7b0810824_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_39b7b0810824_9 e h a = .listed ↔ covered check_39b7b0810824_9 e h a :=
  covered_iff check_39b7b0810824_9 e h a
example : tests check_39b7b0810824_9 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第九条（节选）　任何单位和个人都有对保护区自然环境和自然资源进行保护的义务，有权制止和检举破坏保护区自然环境和自然资源的行为。
单位及个人监督权核对
-/
def check_9c86af92abd7_9 : Rule := ⟨.unit, "任何单位和个人都有对保护区自然环境和自然资源进行保护的义务，", "制止和检举破坏保护区自然环境和自然资源的行为",
    .stop, [.denounce], none⟩
theorem rule_9c86af92abd7_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9c86af92abd7_9 e h a = .listed ↔ covered check_9c86af92abd7_9 e h a :=
  covered_iff check_9c86af92abd7_9 e h a
example : tests check_9c86af92abd7_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
