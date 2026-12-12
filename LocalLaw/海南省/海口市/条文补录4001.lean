import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第八条（节选）　任何单位和个人都有保护公园的义务，对违反本条例的行为有权劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_91a3e2e534f7_8 : Rule := ⟨.unit, "任何单位和个人都有保护公园的义务，对违反本条例的行为", "劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_91a3e2e534f7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_91a3e2e534f7_8 e h a = .listed ↔ covered check_91a3e2e534f7_8 e h a :=
  covered_iff check_91a3e2e534f7_8 e h a
example : tests check_91a3e2e534f7_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十条（节选）　任何单位和个人都有保护古树名木及古树后续资源的义务，有权制止或者举报损害古树名木及古树后续资源的行为。
单位及个人监督权核对
-/
def check_d1ddec3364b8_10 : Rule := ⟨.unit, "任何单位和个人都有保护古树名木及古树后续资源的义务，", "制止或者举报损害古树名木及古树后续资源的行为",
    .stop, [.report], none⟩
theorem rule_d1ddec3364b8_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_d1ddec3364b8_10 e h a = .listed ↔ covered check_d1ddec3364b8_10 e h a :=
  covered_iff check_d1ddec3364b8_10 e h a
example : tests check_d1ddec3364b8_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第五条（节选）　任何单位和个人都有保护城市基础设施用地、服从城市黄线管理的义务，对违反城市黄线管理的行为，有权进行劝阻、制止和举报。
单位及个人监督权核对
-/
def check_4d59b310d134_5 : Rule := ⟨.unit, "任何单位和个人都有保护城市基础设施用地、服从城市黄线管理的义务，对违反城市黄线管理的行为，", "进行劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_4d59b310d134_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_4d59b310d134_5 e h a = .listed ↔ covered check_4d59b310d134_5 e h a :=
  covered_iff check_4d59b310d134_5 e h a
example : tests check_4d59b310d134_5 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第八条（节选）　任何单位和个人都有保护湿地的义务，对破坏、侵占湿地的行为有权劝阻、制止和举报。
单位及个人监督权核对
-/
def check_0ce9a4b9a5e4_8 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，对破坏、侵占湿地的行为", "劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_0ce9a4b9a5e4_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0ce9a4b9a5e4_8 e h a = .listed ↔ covered check_0ce9a4b9a5e4_8 e h a :=
  covered_iff check_0ce9a4b9a5e4_8 e h a
example : tests check_0ce9a4b9a5e4_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第八条（节选）　任何单位和个人都有保护和协助管理美舍河的义务，对违反美舍河保护管理的行为有权劝阻、制止和举报。
单位及个人监督权核对
-/
def check_c31ffc7ce71c_8 : Rule := ⟨.unit, "任何单位和个人都有保护和协助管理美舍河的义务，对违反美舍河保护管理的行为", "劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_c31ffc7ce71c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c31ffc7ce71c_8 e h a = .listed ↔ covered check_c31ffc7ce71c_8 e h a :=
  covered_iff check_c31ffc7ce71c_8 e h a
example : tests check_c31ffc7ce71c_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
