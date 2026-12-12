import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第八条（节选）　任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_e236ca883642_8 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_e236ca883642_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_e236ca883642_8 e h a = .listed ↔ covered check_e236ca883642_8 e h a :=
  covered_iff check_e236ca883642_8 e h a
example : tests check_e236ca883642_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第六条（节选）　任何单位和个人都有权对破坏草原的行为进行检举和控告。
单位及个人监督权核对
-/
def check_8d22e6f31869_6 : Rule := ⟨.unit, "任何单位和个人都", "对破坏草原的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_8d22e6f31869_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_8d22e6f31869_6 e h a = .listed ↔ covered check_8d22e6f31869_6 e h a :=
  covered_iff check_8d22e6f31869_6 e h a
example : tests check_8d22e6f31869_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三条（节选）　任何单位和个人都有保护防洪工程设施和参加防汛抗洪的义务，有权制止和检举破坏防洪工程设施的行为。
单位及个人监督权核对
-/
def check_ccf0a55f88fc_3 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和参加防汛抗洪的义务，", "制止和检举破坏防洪工程设施的行为",
    .stop, [.denounce], none⟩
theorem rule_ccf0a55f88fc_3 (e : Evidence) (h : Holder) (a : Act) :
    review check_ccf0a55f88fc_3 e h a = .listed ↔ covered check_ccf0a55f88fc_3 e h a :=
  covered_iff check_ccf0a55f88fc_3 e h a
example : tests check_ccf0a55f88fc_3 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第九条（节选）　任何组织和个人都有保护气象设施和气象探测环境的义务，有权举报破坏气象设施和气象探测环境的行为。
组织及个人监督权核对
-/
def check_dab0a617fa17_9 : Rule := ⟨.organization, "任何组织和个人都有保护气象设施和气象探测环境的义务，", "举报破坏气象设施和气象探测环境的行为",
    .report, [], none⟩
theorem rule_dab0a617fa17_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_dab0a617fa17_9 e h a = .listed ↔ covered check_dab0a617fa17_9 e h a :=
  covered_iff check_dab0a617fa17_9 e h a
example : tests check_dab0a617fa17_9 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第九条（节选）　任何单位和个人都有保护水环境的义务，并有权对污染水环境和破坏水生态的行为进行检举。
单位及个人监督权核对
-/
def check_1b3607fc53e0_9 : Rule := ⟨.unit, "任何单位和个人都有保护水环境的义务，并", "对污染水环境和破坏水生态的行为进行检举",
    .denounce, [], none⟩
theorem rule_1b3607fc53e0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_1b3607fc53e0_9 e h a = .listed ↔ covered check_1b3607fc53e0_9 e h a :=
  covered_iff check_1b3607fc53e0_9 e h a
example : tests check_1b3607fc53e0_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第八条（节选）　任何单位和个人都有保护湿地的义务，对破坏湿地的行为有权投诉举报。
单位及个人监督权核对
-/
def check_78fb7a790ec8_8 : Rule := ⟨.unit, "任何单位和个人都有保护湿地的义务，对破坏湿地的行为", "投诉举报",
    .complain, [.report], none⟩
theorem rule_78fb7a790ec8_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_78fb7a790ec8_8 e h a = .listed ↔ covered check_78fb7a790ec8_8 e h a :=
  covered_iff check_78fb7a790ec8_8 e h a
example : tests check_78fb7a790ec8_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第七条（节选）　任何单位和个人都有保护邮电通信设施的义务，有权制止或检举破坏邮电通信设施的行为。
单位及个人监督权核对
-/
def check_c351da1cef2c_7 : Rule := ⟨.unit, "任何单位和个人都有保护邮电通信设施的义务，", "制止或检举破坏邮电通信设施的行为",
    .stop, [.denounce], none⟩
theorem rule_c351da1cef2c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_c351da1cef2c_7 e h a = .listed ↔ covered check_c351da1cef2c_7 e h a :=
  covered_iff check_c351da1cef2c_7 e h a
example : tests check_c351da1cef2c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
