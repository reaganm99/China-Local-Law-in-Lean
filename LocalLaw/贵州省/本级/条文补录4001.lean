import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第六条（节选）　任何单位和个人都有保护夜郎湖水资源环境的义务，并有权对污染、损害水资源环境的行为进行监督和举报。
单位及个人监督权核对
-/
def check_af61c35e1ea6_6 : Rule := ⟨.unit, "任何单位和个人都有保护夜郎湖水资源环境的义务，并", "对污染、损害水资源环境的行为进行监督和举报",
    .oversee, [.report], none⟩
theorem rule_af61c35e1ea6_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_af61c35e1ea6_6 e h a = .listed ↔ covered check_af61c35e1ea6_6 e h a :=
  covered_iff check_af61c35e1ea6_6 e h a
example : tests check_af61c35e1ea6_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十条（节选）　对危害大数据安全或者利用大数据从事违法犯罪活动的行为，任何单位和个人都有权劝阻、制止、投诉、举报。
单位及个人监督权核对
-/
def check_a29264758ec6_10 : Rule := ⟨.unit, "对危害大数据安全或者利用大数据从事违法犯罪活动的行为，任何单位和个人都", "劝阻、制止、投诉、举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_a29264758ec6_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a29264758ec6_10 e h a = .listed ↔ covered check_a29264758ec6_10 e h a :=
  covered_iff check_a29264758ec6_10 e h a
example : tests check_a29264758ec6_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第五条（节选）　任何单位和个人发现侵占、损坏水利工程的行为，有权进行制止、检举和控告。
单位及个人监督权核对
-/
def check_7a1225cc6167_5 : Rule := ⟨.unit, "任何单位和个人发现侵占、损坏水利工程的行为，", "进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_7a1225cc6167_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_7a1225cc6167_5 e h a = .listed ↔ covered check_7a1225cc6167_5 e h a :=
  covered_iff check_7a1225cc6167_5 e h a
example : tests check_7a1225cc6167_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第六条（节选）　任何单位和个人都有节约和保护水资源的义务，有权举报污染和破坏水资源的行为。
单位及个人监督权核对
-/
def check_1f2bc661ef49_6 : Rule := ⟨.unit, "任何单位和个人都有节约和保护水资源的义务，", "举报污染和破坏水资源的行为",
    .report, [], none⟩
theorem rule_1f2bc661ef49_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_1f2bc661ef49_6 e h a = .listed ↔ covered check_1f2bc661ef49_6 e h a :=
  covered_iff check_1f2bc661ef49_6 e h a
example : tests check_1f2bc661ef49_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第七条（节选）　任何单位和个人都有爱护高速公路、高速公路用地和高速公路附属设施的义务，有权检举和控告破坏、损坏、非法占（利）用高速公路、高速公路用地、高速公路附属设施和影响高速公路安全的行为。
单位及个人监督权核对
-/
def check_286b61528f3a_7 : Rule := ⟨.unit, "任何单位和个人都有爱护高速公路、高速公路用地和高速公路附属设施的义务，", "检举和控告破坏、损坏、非法占（利）用高速公路、高速公路用地、高速公路附属设施和影响高速公路安全的行为",
    .denounce, [.accuse], none⟩
theorem rule_286b61528f3a_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_286b61528f3a_7 e h a = .listed ↔ covered check_286b61528f3a_7 e h a :=
  covered_iff check_286b61528f3a_7 e h a
example : tests check_286b61528f3a_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
