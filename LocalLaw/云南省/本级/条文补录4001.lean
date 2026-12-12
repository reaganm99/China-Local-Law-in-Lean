import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第九条（节选）　任何单位和个人都有保护云龙水库的义务，并有权对污染饮用水水源和破坏云龙水库相关设施的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_59a511bca632_9 : Rule := ⟨.unit, "任何单位和个人都有保护云龙水库的义务，并", "对污染饮用水水源和破坏云龙水库相关设施的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_59a511bca632_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_59a511bca632_9 e h a = .listed ↔ covered check_59a511bca632_9 e h a :=
  covered_iff check_59a511bca632_9 e h a
example : tests check_59a511bca632_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十七条（节选）　任何单位和个人都有义务保护农业环境，有权对污染和破坏农业环境的行为进行检举、控告。
单位及个人监督权核对
-/
def check_5daa6db1bd0f_17 : Rule := ⟨.unit, "任何单位和个人都有义务保护农业环境，", "对污染和破坏农业环境的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_5daa6db1bd0f_17 (e : Evidence) (h : Holder) (a : Act) :
    review check_5daa6db1bd0f_17 e h a = .listed ↔ covered check_5daa6db1bd0f_17 e h a :=
  covered_iff check_5daa6db1bd0f_17 e h a
example : tests check_5daa6db1bd0f_17 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第六条（节选）　任何组织和个人对违反劳动和社会保障法律、法规的行为有权检举和控告。
组织及个人监督权核对
-/
def check_3721f41a2614_6 : Rule := ⟨.organization, "任何组织和个人对违反劳动和社会保障法律、法规的行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_3721f41a2614_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_3721f41a2614_6 e h a = .listed ↔ covered check_3721f41a2614_6 e h a :=
  covered_iff check_3721f41a2614_6 e h a
example : tests check_3721f41a2614_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第八条（节选）　任何单位和个人都有保护抗旱水源、抗旱设施和依法参加抗旱救灾的义务，有权对破坏抗旱水源和抗旱设施的行为进行制止、举报。
单位及个人监督权核对
-/
def check_a6530fa5b52f_8 : Rule := ⟨.unit, "任何单位和个人都有保护抗旱水源、抗旱设施和依法参加抗旱救灾的义务，", "对破坏抗旱水源和抗旱设施的行为进行制止、举报",
    .stop, [.report], none⟩
theorem rule_a6530fa5b52f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_a6530fa5b52f_8 e h a = .listed ↔ covered check_a6530fa5b52f_8 e h a :=
  covered_iff check_a6530fa5b52f_8 e h a
example : tests check_a6530fa5b52f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第四条（节选）　任何单位和个人都有保护水库和节约用水的义务，并有权对污染水库水体、破坏水土资源和水库设施等行为进行制止和举报。
单位及个人监督权核对
-/
def check_bd7f344690f6_4 : Rule := ⟨.unit, "任何单位和个人都有保护水库和节约用水的义务，并", "对污染水库水体、破坏水土资源和水库设施等行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_bd7f344690f6_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_bd7f344690f6_4 e h a = .listed ↔ covered check_bd7f344690f6_4 e h a :=
  covered_iff check_bd7f344690f6_4 e h a
example : tests check_bd7f344690f6_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第九条（节选）　任何单位和个人都有保护泸沽湖的义务，有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_73344a18beca_9 : Rule := ⟨.unit, "任何单位和个人都有保护泸沽湖的义务，", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_73344a18beca_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_73344a18beca_9 e h a = .listed ↔ covered check_73344a18beca_9 e h a :=
  covered_iff check_73344a18beca_9 e h a
example : tests check_73344a18beca_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第七条（节选）　任何单位和个人都有节约用水的义务，并有权对浪费水资源或者破坏水环境的行为进行监督、制止和举报。
单位及个人监督权核对
-/
def check_61bb90e5f8bb_7 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，并", "对浪费水资源或者破坏水环境的行为进行监督、制止和举报",
    .oversee, [.stop, .report], none⟩
theorem rule_61bb90e5f8bb_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_61bb90e5f8bb_7 e h a = .listed ↔ covered check_61bb90e5f8bb_7 e h a :=
  covered_iff check_61bb90e5f8bb_7 e h a
example : tests check_61bb90e5f8bb_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
