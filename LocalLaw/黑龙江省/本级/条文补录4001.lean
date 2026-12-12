import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第六条（节选）　任何单位和个人都有义务保护农田水利工程，并有权检举侵占、损坏农田水利工程的行为。
单位及个人监督权核对
-/
def check_342de8a767b8_6 : Rule := ⟨.unit, "任何单位和个人都有义务保护农田水利工程，并", "检举侵占、损坏农田水利工程的行为",
    .denounce, [], none⟩
theorem rule_342de8a767b8_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_342de8a767b8_6 e h a = .listed ↔ covered check_342de8a767b8_6 e h a :=
  covered_iff check_342de8a767b8_6 e h a
example : tests check_342de8a767b8_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第七条（节选）　任何组织和个人对违反本条例的行为有权投诉和举报。
组织及个人监督权核对
-/
def check_84da2867285b_7 : Rule := ⟨.organization, "任何组织和个人对违反本条例的行为", "投诉和举报",
    .complain, [.report], none⟩
theorem rule_84da2867285b_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_84da2867285b_7 e h a = .listed ↔ covered check_84da2867285b_7 e h a :=
  covered_iff check_84da2867285b_7 e h a
example : tests check_84da2867285b_7 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第十四条（节选）　任何单位和个人都有保护邮政设施、维护邮政安全和畅通的责任，并有权制止、举报破坏邮政设施和危害邮政安全的行为。
单位及个人监督权核对
-/
def check_1189bf0ba1b8_14 : Rule := ⟨.unit, "任何单位和个人都有保护邮政设施、维护邮政安全和畅通的责任，并", "制止、举报破坏邮政设施和危害邮政安全的行为",
    .stop, [.report], none⟩
theorem rule_1189bf0ba1b8_14 (e : Evidence) (h : Holder) (a : Act) :
    review check_1189bf0ba1b8_14 e h a = .listed ↔ covered check_1189bf0ba1b8_14 e h a :=
  covered_iff check_1189bf0ba1b8_14 e h a
example : tests check_1189bf0ba1b8_14 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第十五条（节选）　任何组织和个人都有保护黑土地的义务，对破坏黑土地的行为有权制止和举报。
组织及个人监督权核对
-/
def check_66727f392d76_15 : Rule := ⟨.organization, "任何组织和个人都有保护黑土地的义务，对破坏黑土地的行为", "制止和举报",
    .stop, [.report], none⟩
theorem rule_66727f392d76_15 (e : Evidence) (h : Holder) (a : Act) :
    review check_66727f392d76_15 e h a = .listed ↔ covered check_66727f392d76_15 e h a :=
  covered_iff check_66727f392d76_15 e h a
example : tests check_66727f392d76_15 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第五条（节选）　任何单位和个人都有义务保护本底站气象设施和气象探测环境，并有权对破坏气象设施和气象探测环境的行为进行举报。
单位及个人监督权核对
-/
def check_baa0f220def7_5 : Rule := ⟨.unit, "任何单位和个人都有义务保护本底站气象设施和气象探测环境，并", "对破坏气象设施和气象探测环境的行为进行举报",
    .report, [], none⟩
theorem rule_baa0f220def7_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_baa0f220def7_5 e h a = .listed ↔ covered check_baa0f220def7_5 e h a :=
  covered_iff check_baa0f220def7_5 e h a
example : tests check_baa0f220def7_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
