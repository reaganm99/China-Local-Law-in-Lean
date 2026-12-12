import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第六十六条（节选）　任何组织和个人对违反本条例规定的行为，有权向民政部门和其他有关部门投诉、举报。
组织及个人监督权核对
-/
def check_d1e863f783fb_66 : Rule := ⟨.organization, "任何组织和个人对违反本条例规定的行为，", "向民政部门和其他有关部门投诉、举报",
    .complain, [.report], some "民政部门和其他有关部门"⟩
theorem rule_d1e863f783fb_66 (e : Evidence) (h : Holder) (a : Act) :
    review check_d1e863f783fb_66 e h a = .listed ↔ covered check_d1e863f783fb_66 e h a :=
  covered_iff check_d1e863f783fb_66 e h a
example : tests check_d1e863f783fb_66 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十四条（节选）　任何组织或者个人对劳动保障监察员的违法违纪行为，有权向人力资源社会保障主管部门或者有关机关检举、控告。
组织及个人监督权核对
-/
def check_4a656ddb1a62_14 : Rule := ⟨.organization, "任何组织或者个人对劳动保障监察员的违法违纪行为，", "向人力资源社会保障主管部门或者有关机关检举、控告",
    .denounce, [.accuse], some "人力资源社会保障主管部门或者有关机关"⟩
theorem rule_4a656ddb1a62_14 (e : Evidence) (h : Holder) (a : Act) :
    review check_4a656ddb1a62_14 e h a = .listed ↔ covered check_4a656ddb1a62_14 e h a :=
  covered_iff check_4a656ddb1a62_14 e h a
example : tests check_4a656ddb1a62_14 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第八条（节选）　任何单位和个人都有享受良好城市园林绿化环境的权利，有保护城市园林绿化及设施的义务，对破坏城市园林绿化及设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_11d468cecb90_8 : Rule := ⟨.unit, "任何单位和个人都有享受良好城市园林绿化环境的权利，有保护城市园林绿化及设施的义务，对破坏城市园林绿化及设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_11d468cecb90_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_11d468cecb90_8 e h a = .listed ↔ covered check_11d468cecb90_8 e h a :=
  covered_iff check_11d468cecb90_8 e h a
example : tests check_11d468cecb90_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第五条（节选）　任何单位和个人都有依法保护文物的义务，并有权检举、制止破坏文物的行为。
单位及个人监督权核对
-/
def check_03ddb6e88d9a_5 : Rule := ⟨.unit, "任何单位和个人都有依法保护文物的义务，并", "检举、制止破坏文物的行为",
    .denounce, [.stop], none⟩
theorem rule_03ddb6e88d9a_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_03ddb6e88d9a_5 e h a = .listed ↔ covered check_03ddb6e88d9a_5 e h a :=
  covered_iff check_03ddb6e88d9a_5 e h a
example : tests check_03ddb6e88d9a_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第八条（节选）　任何单位和个人都有享受整洁优美市容环境的权利，同时负有爱护市容环境卫生的义务，对破坏市容环境卫生的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_2d3be3925d68_8 : Rule := ⟨.unit, "任何单位和个人都有享受整洁优美市容环境的权利，同时负有爱护市容环境卫生的义务，对破坏市容环境卫生的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_2d3be3925d68_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_2d3be3925d68_8 e h a = .listed ↔ covered check_2d3be3925d68_8 e h a :=
  covered_iff check_2d3be3925d68_8 e h a
example : tests check_2d3be3925d68_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十四条（节选）　任何单位和个人都有权劝阻、投诉、举报不文明行为。
单位及个人监督权核对
-/
def check_5d1e7e210deb_34 : Rule := ⟨.unit, "任何单位和个人都", "劝阻、投诉、举报不文明行为",
    .dissuade, [.complain, .report], none⟩
theorem rule_5d1e7e210deb_34 (e : Evidence) (h : Holder) (a : Act) :
    review check_5d1e7e210deb_34 e h a = .listed ↔ covered check_5d1e7e210deb_34 e h a :=
  covered_iff check_5d1e7e210deb_34 e h a
example : tests check_5d1e7e210deb_34 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十条（节选）　任何单位和个人都有义务保护水生态环境，并有权对污染损害水生态环境的行为进行检举。
单位及个人监督权核对
-/
def check_a2ce1adef102_10 : Rule := ⟨.unit, "任何单位和个人都有义务保护水生态环境，并", "对污染损害水生态环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_a2ce1adef102_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a2ce1adef102_10 e h a = .listed ↔ covered check_a2ce1adef102_10 e h a :=
  covered_iff check_a2ce1adef102_10 e h a
example : tests check_a2ce1adef102_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第七条（节选）　任何单位和个人都应爱护树竹花草，珍惜和保护绿化成果，对违反本条例的行为有权制止、检举和控告。
单位及个人监督权核对
-/
def check_6a51f6bb66ea_7 : Rule := ⟨.unit, "任何单位和个人都应爱护树竹花草，珍惜和保护绿化成果，对违反本条例的行为", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_6a51f6bb66ea_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_6a51f6bb66ea_7 e h a = .listed ↔ covered check_6a51f6bb66ea_7 e h a :=
  covered_iff check_6a51f6bb66ea_7 e h a
example : tests check_6a51f6bb66ea_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第七条（节选）　任何单位和个人都有依法参加防震减灾活动的义务，有权对违反防震减灾法律法规、造成公共安全隐患的行为进行举报或者投诉。
单位及个人监督权核对
-/
def check_552d0ab6a9d8_7 : Rule := ⟨.unit, "任何单位和个人都有依法参加防震减灾活动的义务，", "对违反防震减灾法律法规、造成公共安全隐患的行为进行举报或者投诉",
    .report, [.complain], none⟩
theorem rule_552d0ab6a9d8_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_552d0ab6a9d8_7 e h a = .listed ↔ covered check_552d0ab6a9d8_7 e h a :=
  covered_iff check_552d0ab6a9d8_7 e h a
example : tests check_552d0ab6a9d8_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
