import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第四条（节选）　任何单位和个人都有义务保护余姚江水环境，有权对污染余姚江水体的行为进行监督和检举。
单位及个人监督权核对
-/
def check_9ffaadf3ac04_4 : Rule := ⟨.unit, "任何单位和个人都有义务保护余姚江水环境，", "对污染余姚江水体的行为进行监督和检举",
    .oversee, [.denounce], none⟩
theorem rule_9ffaadf3ac04_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_9ffaadf3ac04_4 e h a = .listed ↔ covered check_9ffaadf3ac04_4 e h a :=
  covered_iff check_9ffaadf3ac04_4 e h a
example : tests check_9ffaadf3ac04_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第九条（节选）　任何单位和个人都有依法保护历史文化名城、街区、名镇、名村以及历史建筑的义务，有权对破坏、损害历史文化遗产的行为进行劝阻、举报和投诉。
单位及个人监督权核对
-/
def check_584f3ba643b1_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护历史文化名城、街区、名镇、名村以及历史建筑的义务，", "对破坏、损害历史文化遗产的行为进行劝阻、举报和投诉",
    .dissuade, [.report, .complain], none⟩
theorem rule_584f3ba643b1_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_584f3ba643b1_9 e h a = .listed ↔ covered check_584f3ba643b1_9 e h a :=
  covered_iff check_584f3ba643b1_9 e h a
example : tests check_584f3ba643b1_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第六条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_d9814042bbfa_6 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_d9814042bbfa_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d9814042bbfa_6 e h a = .listed ↔ covered check_d9814042bbfa_6 e h a :=
  covered_iff check_d9814042bbfa_6 e h a
example : tests check_d9814042bbfa_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
