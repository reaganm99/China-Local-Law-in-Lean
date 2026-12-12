import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十七条（节选）　任何组织和个人均有权投诉、举报农村土地承包经营违法违规行为。
组织及个人监督权核对
-/
def check_80fe59cdfa5f_47 : Rule := ⟨.organization, "任何组织和个人均", "投诉、举报农村土地承包经营违法违规行为",
    .complain, [.report], none⟩
theorem rule_80fe59cdfa5f_47 (e : Evidence) (h : Holder) (a : Act) :
    review check_80fe59cdfa5f_47 e h a = .listed ↔ covered check_80fe59cdfa5f_47 e h a :=
  covered_iff check_80fe59cdfa5f_47 e h a
example : tests check_80fe59cdfa5f_47 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第八条（节选）　任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_6442fbee8fb4_8 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_6442fbee8fb4_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_6442fbee8fb4_8 e h a = .listed ↔ covered check_6442fbee8fb4_8 e h a :=
  covered_iff check_6442fbee8fb4_8 e h a
example : tests check_6442fbee8fb4_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十二条（节选）　任何组织和个人都有保护三星堆遗址的义务，对损坏、危及三星堆遗址及其保护、展示设施的行为，有权劝阻、举报。
组织及个人监督权核对
-/
def check_510d09dfe268_12 : Rule := ⟨.organization, "任何组织和个人都有保护三星堆遗址的义务，对损坏、危及三星堆遗址及其保护、展示设施的行为，", "劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_510d09dfe268_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_510d09dfe268_12 e h a = .listed ↔ covered check_510d09dfe268_12 e h a :=
  covered_iff check_510d09dfe268_12 e h a
example : tests check_510d09dfe268_12 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第八条（节选）　任何单位和个人都有保护世界遗产的义务，并有权劝阻、举报破坏世界遗产的行为。
单位及个人监督权核对
-/
def check_bd567fc22f64_8 : Rule := ⟨.unit, "任何单位和个人都有保护世界遗产的义务，并", "劝阻、举报破坏世界遗产的行为",
    .dissuade, [.report], none⟩
theorem rule_bd567fc22f64_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_bd567fc22f64_8 e h a = .listed ↔ covered check_bd567fc22f64_8 e h a :=
  covered_iff check_bd567fc22f64_8 e h a
example : tests check_bd567fc22f64_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第七十二条（节选）　任何组织和个人发现存在违反本条例规定的行为，都有权向民政部门和其他有关部门投诉、举报。
组织及个人监督权核对
-/
def check_45cf83735c66_72 : Rule := ⟨.organization, "任何组织和个人发现存在违反本条例规定的行为，都", "向民政部门和其他有关部门投诉、举报",
    .complain, [.report], some "民政部门和其他有关部门"⟩
theorem rule_45cf83735c66_72 (e : Evidence) (h : Holder) (a : Act) :
    review check_45cf83735c66_72 e h a = .listed ↔ covered check_45cf83735c66_72 e h a :=
  covered_iff check_45cf83735c66_72 e h a
example : tests check_45cf83735c66_72 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十一条（节选）　任何单位和个人都有爱护农村公路、公路用地及公路附属设施的义务，有权检举和控告破坏、损坏农村公路、公路用地、公路附属设施和影响农村公路安全的行为。
单位及个人监督权核对
-/
def check_a98e25c936a4_11 : Rule := ⟨.unit, "任何单位和个人都有爱护农村公路、公路用地及公路附属设施的义务，", "检举和控告破坏、损坏农村公路、公路用地、公路附属设施和影响农村公路安全的行为",
    .denounce, [.accuse], none⟩
theorem rule_a98e25c936a4_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_a98e25c936a4_11 e h a = .listed ↔ covered check_a98e25c936a4_11 e h a :=
  covered_iff check_a98e25c936a4_11 e h a
example : tests check_a98e25c936a4_11 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第五条（节选）　任何组织和个人对违反劳动和社会保障法律、法规的行为，有权向劳动和社会保障行政部门检举和投诉。
组织及个人监督权核对
-/
def check_30f10677ce82_5 : Rule := ⟨.organization, "任何组织和个人对违反劳动和社会保障法律、法规的行为，", "向劳动和社会保障行政部门检举和投诉",
    .denounce, [.complain], some "劳动和社会保障行政部门"⟩
theorem rule_30f10677ce82_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_30f10677ce82_5 e h a = .listed ↔ covered check_30f10677ce82_5 e h a :=
  covered_iff check_30f10677ce82_5 e h a
example : tests check_30f10677ce82_5 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第七条（节选）　任何单位和个人都有保护地质环境的义务，并有权对破坏地质环境的行为进行检举或控告。
单位及个人监督权核对
-/
def check_875e9e82cd67_7 : Rule := ⟨.unit, "任何单位和个人都有保护地质环境的义务，并", "对破坏地质环境的行为进行检举或控告",
    .denounce, [.accuse], none⟩
theorem rule_875e9e82cd67_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_875e9e82cd67_7 e h a = .listed ↔ covered check_875e9e82cd67_7 e h a :=
  covered_iff check_875e9e82cd67_7 e h a
example : tests check_875e9e82cd67_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第五条（节选）　任何单位和个人都有依法使用和保护城镇排水设施的权利和义务，对违反本条例的行为有权进行制止和举报。
单位及个人监督权核对
-/
def check_54a1352e089c_5 : Rule := ⟨.unit, "任何单位和个人都有依法使用和保护城镇排水设施的权利和义务，对违反本条例的行为", "进行制止和举报",
    .stop, [.report], none⟩
theorem rule_54a1352e089c_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_54a1352e089c_5 e h a = .listed ↔ covered check_54a1352e089c_5 e h a :=
  covered_iff check_54a1352e089c_5 e h a
example : tests check_54a1352e089c_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五十五条（节选）　任何组织和个人对违反本条例规定的行为，有权向县级以上地方人民政府和有关部门举报。
组织及个人监督权核对
-/
def check_95d83ec817d1_55 : Rule := ⟨.organization, "任何组织和个人对违反本条例规定的行为，", "向县级以上地方人民政府和有关部门举报",
    .report, [], some "县级以上地方人民政府和有关部门"⟩
theorem rule_95d83ec817d1_55 (e : Evidence) (h : Holder) (a : Act) :
    review check_95d83ec817d1_55 e h a = .listed ↔ covered check_95d83ec817d1_55 e h a :=
  covered_iff check_95d83ec817d1_55 e h a
example : tests check_95d83ec817d1_55 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第七条（节选）　任何单位和个人都有遵守《村庄和集镇规划建设管理条例》和本条例的义务，并有权对违反村镇建设法律、法规的行为进行检举和控告。
单位及个人监督权核对
-/
def check_2ae89507143a_7 : Rule := ⟨.unit, "任何单位和个人都有遵守《村庄和集镇规划建设管理条例》和本条例的义务，并", "对违反村镇建设法律、法规的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_2ae89507143a_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_2ae89507143a_7 e h a = .listed ↔ covered check_2ae89507143a_7 e h a :=
  covered_iff check_2ae89507143a_7 e h a
example : tests check_2ae89507143a_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第九条（节选）　任何单位和个人有保护水利工程的义务，对侵占、损坏水利工程的行为，有权制止和检举。
单位及个人监督权核对
-/
def check_1ef748246169_9 : Rule := ⟨.unit, "任何单位和个人有保护水利工程的义务，对侵占、损坏水利工程的行为，", "制止和检举",
    .stop, [.denounce], none⟩
theorem rule_1ef748246169_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_1ef748246169_9 e h a = .listed ↔ covered check_1ef748246169_9 e h a :=
  covered_iff check_1ef748246169_9 e h a
example : tests check_1ef748246169_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第四十三条（节选）　任何单位和个人都有保护湿地的义务，有权对破坏湿地的行为进行举报或者控告。
单位及个人监督权核对
-/
def check_885e8e373a45_43 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，", "对破坏湿地的行为进行举报或者控告",
    .report, [.accuse], none⟩
theorem rule_885e8e373a45_43 (e : Evidence) (h : Holder) (a : Act) :
    review check_885e8e373a45_43 e h a = .listed ↔ covered check_885e8e373a45_43 e h a :=
  covered_iff check_885e8e373a45_43 e h a
example : tests check_885e8e373a45_43 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第七条（节选）　任何组织和个人都有依法保护红色资源的义务，有权对破坏、损毁、侵占红色物质资源或者歪曲、丑化、亵渎、否定红色精神资源的行为进行劝阻、投诉、举报。
组织及个人监督权核对
-/
def check_0896c3aaf8a9_7 : Rule := ⟨.organization, "任何组织和个人都有依法保护红色资源的义务，", "对破坏、损毁、侵占红色物质资源或者歪曲、丑化、亵渎、否定红色精神资源的行为进行劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_0896c3aaf8a9_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_0896c3aaf8a9_7 e h a = .listed ↔ covered check_0896c3aaf8a9_7 e h a :=
  covered_iff check_0896c3aaf8a9_7 e h a
example : tests check_0896c3aaf8a9_7 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第六条（节选）　任何单位和个人都有保护邮政设施、维护邮政通信安全和畅通的义务，并有权制止、举报破坏邮政设施和危害邮政通信安全的行为。
单位及个人监督权核对
-/
def check_128215ca4c03_6 : Rule := ⟨.unit, "任何单位和个人都有保护邮政设施、维护邮政通信安全和畅通的义务，并", "制止、举报破坏邮政设施和危害邮政通信安全的行为",
    .stop, [.report], none⟩
theorem rule_128215ca4c03_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_128215ca4c03_6 e h a = .listed ↔ covered check_128215ca4c03_6 e h a :=
  covered_iff check_128215ca4c03_6 e h a
example : tests check_128215ca4c03_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十条（节选）　任何单位和个人都有保护阆中古城的义务，并有权对破坏古城的行为进行劝阻、举报和控告。
单位及个人监督权核对
-/
def check_0ee331bcb530_10 : Rule := ⟨.unit, "任何单位和个人都有保护阆中古城的义务，并", "对破坏古城的行为进行劝阻、举报和控告",
    .dissuade, [.report, .accuse], none⟩
theorem rule_0ee331bcb530_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_0ee331bcb530_10 e h a = .listed ↔ covered check_0ee331bcb530_10 e h a :=
  covered_iff check_0ee331bcb530_10 e h a
example : tests check_0ee331bcb530_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第七条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权劝阻、检举、控告破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_176ca4b79cef_7 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "劝阻、检举、控告破坏风景名胜资源的行为",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_176ca4b79cef_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_176ca4b79cef_7 e h a = .listed ↔ covered check_176ca4b79cef_7 e h a :=
  covered_iff check_176ca4b79cef_7 e h a
example : tests check_176ca4b79cef_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三十四条（节选）　任何单位和个人都有保护高标准农田的义务，并有权举报和投诉侵占、破坏、毁损高标准农田的违法行为。
单位及个人监督权核对
-/
def check_fb28649ae4bb_34 : Rule := ⟨.unit, "任何单位和个人都有保护高标准农田的义务，并", "举报和投诉侵占、破坏、毁损高标准农田的违法行为",
    .report, [.complain], none⟩
theorem rule_fb28649ae4bb_34 (e : Evidence) (h : Holder) (a : Act) :
    review check_fb28649ae4bb_34 e h a = .listed ↔ covered check_fb28649ae4bb_34 e h a :=
  covered_iff check_fb28649ae4bb_34 e h a
example : tests check_fb28649ae4bb_34 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
