import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十条（节选）　任何单位和个人都有依法保护地下管线的义务，有权对损毁、侵占、盗窃、破坏地下管线等违法行为进行举报。
单位及个人监督权核对
-/
def check_c7fd25d443ef_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护地下管线的义务，", "对损毁、侵占、盗窃、破坏地下管线等违法行为进行举报",
    .report, [], none⟩
theorem rule_c7fd25d443ef_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_c7fd25d443ef_10 e h a = .listed ↔ covered check_c7fd25d443ef_10 e h a :=
  covered_iff check_c7fd25d443ef_10 e h a
example : tests check_c7fd25d443ef_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第九条（节选）　任何单位和个人都有保护水源地的义务，有权对损害水源地的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_9e3a5f471a41_9 : Rule := ⟨.unit, "任何单位和个人都有保护水源地的义务，", "对损害水源地的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_9e3a5f471a41_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9e3a5f471a41_9 e h a = .listed ↔ covered check_9e3a5f471a41_9 e h a :=
  covered_iff check_9e3a5f471a41_9 e h a
example : tests check_9e3a5f471a41_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第七条（节选）　任何单位和个人都有维护市容和环境卫生的义务，并有权对损害市容和环境卫生的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_a8d377d02356_7 : Rule := ⟨.unit, "任何单位和个人都有维护市容和环境卫生的义务，并", "对损害市容和环境卫生的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_a8d377d02356_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_a8d377d02356_7 e h a = .listed ↔ covered check_a8d377d02356_7 e h a :=
  covered_iff check_a8d377d02356_7 e h a
example : tests check_a8d377d02356_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第六条（节选）　任何单位和个人都有保护林木的义务，对破坏林木的行为有权检举和控告。
单位及个人监督权核对
-/
def check_bba5986f57b5_6 : Rule := ⟨.unit, "任何单位和个人都有保护林木的义务，对破坏林木的行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_bba5986f57b5_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_bba5986f57b5_6 e h a = .listed ↔ covered check_bba5986f57b5_6 e h a :=
  covered_iff check_bba5986f57b5_6 e h a
example : tests check_bba5986f57b5_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第五条（节选）　任何单位和个人都有保护水库及水源水质的义务，有权对破坏水库工程设施、污染水质的行为进行劝阻或者举报。
单位及个人监督权核对
-/
def check_4acb9d271eeb_5 : Rule := ⟨.unit, "任何单位和个人都有保护水库及水源水质的义务，", "对破坏水库工程设施、污染水质的行为进行劝阻或者举报",
    .dissuade, [.report], none⟩
theorem rule_4acb9d271eeb_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_4acb9d271eeb_5 e h a = .listed ↔ covered check_4acb9d271eeb_5 e h a :=
  covered_iff check_4acb9d271eeb_5 e h a
example : tests check_4acb9d271eeb_5 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第七条（节选）　任何单位和个人都有保护水库水源及其附属工程设施的义务，有权对侵占、毁坏水库工程及其附属设施的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_8036a5a74981_7 : Rule := ⟨.unit, "任何单位和个人都有保护水库水源及其附属工程设施的义务，", "对侵占、毁坏水库工程及其附属设施的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_8036a5a74981_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8036a5a74981_7 e h a = .listed ↔ covered check_8036a5a74981_7 e h a :=
  covered_iff check_8036a5a74981_7 e h a
example : tests check_8036a5a74981_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
