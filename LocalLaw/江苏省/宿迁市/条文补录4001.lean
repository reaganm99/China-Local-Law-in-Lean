import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第七条（节选）　任何单位和个人都有保护古黄河、马陵河、西民便河水环境的义务，有权对污染和侵害水环境的行为进行制止、举报。
单位及个人监督权核对
-/
def check_5dc8c9ed18b2_7 : Rule := ⟨.unit, "任何单位和个人都有保护古黄河、马陵河、西民便河水环境的义务，", "对污染和侵害水环境的行为进行制止、举报",
    .stop, [.report], none⟩
theorem rule_5dc8c9ed18b2_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_5dc8c9ed18b2_7 e h a = .listed ↔ covered check_5dc8c9ed18b2_7 e h a :=
  covered_iff check_5dc8c9ed18b2_7 e h a
example : tests check_5dc8c9ed18b2_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第六条（节选）　任何单位和个人都有依法保护城市绿地的义务，有权制止、投诉和举报损毁城市绿地的行为。
单位及个人监督权核对
-/
def check_bd5ad874cf01_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护城市绿地的义务，", "制止、投诉和举报损毁城市绿地的行为",
    .stop, [.complain, .report], none⟩
theorem rule_bd5ad874cf01_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_bd5ad874cf01_6 e h a = .listed ↔ covered check_bd5ad874cf01_6 e h a :=
  covered_iff check_bd5ad874cf01_6 e h a
example : tests check_bd5ad874cf01_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第七条（节选）　任何单位和个人都有保护大运河文化遗产的义务，对破坏大运河文化遗产的行为有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_d5a0f0e57234_7 : Rule := ⟨.unit, "任何单位和个人都有保护大运河文化遗产的义务，对破坏大运河文化遗产的行为", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_d5a0f0e57234_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_d5a0f0e57234_7 e h a = .listed ↔ covered check_d5a0f0e57234_7 e h a :=
  covered_iff check_d5a0f0e57234_7 e h a
example : tests check_d5a0f0e57234_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第七条（节选）　任何单位和个人都有权对造成工业固体废物污染环境的单位和个人进行举报。
单位及个人监督权核对
-/
def check_ba91a7143633_7 : Rule := ⟨.unit, "任何单位和个人都", "对造成工业固体废物污染环境的单位和个人进行举报",
    .report, [], none⟩
theorem rule_ba91a7143633_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ba91a7143633_7 e h a = .listed ↔ covered check_ba91a7143633_7 e h a :=
  covered_iff check_ba91a7143633_7 e h a
example : tests check_ba91a7143633_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第八条（节选）　任何单位和个人都有依法保护地下水资源的义务，有权对违法开发、破坏和污染酒产区地下水的行为进行投诉、举报。
单位及个人监督权核对
-/
def check_ec398fad8ef5_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护地下水资源的义务，", "对违法开发、破坏和污染酒产区地下水的行为进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_ec398fad8ef5_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ec398fad8ef5_8 e h a = .listed ↔ covered check_ec398fad8ef5_8 e h a :=
  covered_iff check_ec398fad8ef5_8 e h a
example : tests check_ec398fad8ef5_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第九条（节选）　任何单位和个人都有保护湿地的义务，对破坏湿地的行为有权进行举报或者控告。
单位及个人监督权核对
-/
def check_9c2b30aeec61_9 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，对破坏湿地的行为", "进行举报或者控告",
    .report, [.accuse], none⟩
theorem rule_9c2b30aeec61_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9c2b30aeec61_9 e h a = .listed ↔ covered check_9c2b30aeec61_9 e h a :=
  covered_iff check_9c2b30aeec61_9 e h a
example : tests check_9c2b30aeec61_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第九条（节选）　任何单位和个人都有义务保护骆马湖水环境，有权对污染、损害骆马湖区域水环境的行为进行举报。
单位及个人监督权核对
-/
def check_2c8c98e524ed_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护骆马湖水环境，", "对污染、损害骆马湖区域水环境的行为进行举报",
    .report, [], none⟩
theorem rule_2c8c98e524ed_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_2c8c98e524ed_9 e h a = .listed ↔ covered check_2c8c98e524ed_9 e h a :=
  covered_iff check_2c8c98e524ed_9 e h a
example : tests check_2c8c98e524ed_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
