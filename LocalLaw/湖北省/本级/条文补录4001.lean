import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第十七条（节选）　任何单位和个人对交通建设中违反国家法律法规的行为、工程质量事故和质量缺陷，有权投诉、检举、控告。
单位及个人监督权核对
-/
def check_23f9fa0dddb8_17 : Rule := ⟨.unit, "任何单位和个人对交通建设中违反国家法律法规的行为、工程质量事故和质量缺陷，", "投诉、检举、控告",
    .complain, [.denounce, .accuse], none⟩
theorem rule_23f9fa0dddb8_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_23f9fa0dddb8_17 e h a = .listed ↔ covered check_23f9fa0dddb8_17 e h a :=
  covered_iff check_23f9fa0dddb8_17 e h a
example : tests check_23f9fa0dddb8_17 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第五条（节选）　任何单位和个人都有保护公路路产的义务，有权对破坏、损坏、违法占（利）用公路路产和影响公路安全畅通的行为进行举报。
单位及个人监督权核对
-/
def check_90ef4a6a5fc5_5 : Rule := ⟨.unit, "任何单位和个人都有保护公路路产的义务，", "对破坏、损坏、违法占（利）用公路路产和影响公路安全畅通的行为进行举报",
    .report, [], none⟩
theorem rule_90ef4a6a5fc5_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_90ef4a6a5fc5_5 e h a = .listed ↔ covered check_90ef4a6a5fc5_5 e h a :=
  covered_iff check_90ef4a6a5fc5_5 e h a
example : tests check_90ef4a6a5fc5_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第四条（节选）　任何单位和个人都有权对污染和破坏农业生态环境的行为进行检举、控告。
单位及个人监督权核对
-/
def check_aefc36a52986_4 : Rule := ⟨.unit, "任何单位和个人都", "对污染和破坏农业生态环境的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_aefc36a52986_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_aefc36a52986_4 e h a = .listed ↔ covered check_aefc36a52986_4 e h a :=
  covered_iff check_aefc36a52986_4 e h a
example : tests check_aefc36a52986_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第六条（节选）　任何单位和个人都有爱护公路、公路用地及公路附属设施的义务，对破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响公路安全的违法行为，有权制止、检举和控告。
单位及个人监督权核对
-/
def check_d1ff492bedb4_6 : Rule := ⟨.unit, "任何单位和个人都有爱护公路、公路用地及公路附属设施的义务，对破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响公路安全的违法行为，", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_d1ff492bedb4_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d1ff492bedb4_6 e h a = .listed ↔ covered check_d1ff492bedb4_6 e h a :=
  covered_iff check_d1ff492bedb4_6 e h a
example : tests check_d1ff492bedb4_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十六条（节选）　对农村扶贫工作中的违法行为或者不依法履行职责的行为，任何单位和个人有权举报。
单位及个人监督权核对
-/
def check_26c40f5c1c83_46 : Rule := ⟨.unit, "对农村扶贫工作中的违法行为或者不依法履行职责的行为，任何单位和个人", "举报",
    .report, [], none⟩
theorem rule_26c40f5c1c83_46 (e : Evidence) (h : Holder) (a : Act) :
    review check_26c40f5c1c83_46 e h a = .listed ↔ covered check_26c40f5c1c83_46 e h a :=
  covered_iff check_26c40f5c1c83_46 e h a
example : tests check_26c40f5c1c83_46 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十六条（节选）　对违法增加农民负担的行为，任何组织或者个人有权向县级以上农民负担主管部门或者发展改革、财政、价格、监察、工商、审计、信访等部门举报、投诉。
组织及个人监督权核对
-/
def check_b9f8042eab38_26 : Rule := ⟨.organization, "对违法增加农民负担的行为，任何组织或者个人", "向县级以上农民负担主管部门或者发展改革、财政、价格、监察、工商、审计、信访等部门举报、投诉",
    .report, [.complain], some "县级以上农民负担主管部门或者发展改革、财政、价格、监察、工商、审计、信访等部门"⟩
theorem rule_b9f8042eab38_26 (e : Evidence) (h : Holder) (a : Act) :
    review check_b9f8042eab38_26 e h a = .listed ↔ covered check_b9f8042eab38_26 e h a :=
  covered_iff check_b9f8042eab38_26 e h a
example : tests check_b9f8042eab38_26 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第四条（节选）　任何组织和个人对违反劳动和社会保障法律、法规的行为，有权向劳动和社会保障行政部门举报或者投诉。
组织及个人监督权核对
-/
def check_09dc49391441_4 : Rule := ⟨.organization, "任何组织和个人对违反劳动和社会保障法律、法规的行为，", "向劳动和社会保障行政部门举报或者投诉",
    .report, [.complain], some "劳动和社会保障行政部门"⟩
theorem rule_09dc49391441_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_09dc49391441_4 e h a = .listed ↔ covered check_09dc49391441_4 e h a :=
  covered_iff check_09dc49391441_4 e h a
example : tests check_09dc49391441_4 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十四条（节选）　任何单位和个人有权举报违反本条例的行为。
单位及个人监督权核对
-/
def check_9b9720f8ac2b_24 : Rule := ⟨.unit, "任何单位和个人", "举报违反本条例的行为",
    .report, [], none⟩
theorem rule_9b9720f8ac2b_24 (e : Evidence) (h : Holder) (a : Act) :
    review check_9b9720f8ac2b_24 e h a = .listed ↔ covered check_9b9720f8ac2b_24 e h a :=
  covered_iff check_9b9720f8ac2b_24 e h a
example : tests check_9b9720f8ac2b_24 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第八条（节选）　任何单位和个人对危害电力设施的行为，有权制止和举报。
单位及个人监督权核对
-/
def check_1bdfdbe77caf_8 : Rule := ⟨.unit, "任何单位和个人对危害电力设施的行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_1bdfdbe77caf_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_1bdfdbe77caf_8 e h a = .listed ↔ covered check_1bdfdbe77caf_8 e h a :=
  covered_iff check_1bdfdbe77caf_8 e h a
example : tests check_1bdfdbe77caf_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第九条（节选）　任何单位和个人都有保护耕地质量的义务，并有权对破坏耕地质量的行为进行劝阻、检举、控告。
单位及个人监督权核对
-/
def check_bfd734c6c040_9 : Rule := ⟨.unit, "任何单位和个人都有保护耕地质量的义务，并", "对破坏耕地质量的行为进行劝阻、检举、控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_bfd734c6c040_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_bfd734c6c040_9 e h a = .listed ↔ covered check_bfd734c6c040_9 e h a :=
  covered_iff check_bfd734c6c040_9 e h a
example : tests check_bfd734c6c040_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第六条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_bb41621a16cb_6 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_bb41621a16cb_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_bb41621a16cb_6 e h a = .listed ↔ covered check_bb41621a16cb_6 e h a :=
  covered_iff check_bb41621a16cb_6 e h a
example : tests check_bb41621a16cb_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
