import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第七条（节选）　任何组织或者个人对违反劳动保障法律、法规的行为有权向劳动保障主管部门举报、投诉。
组织及个人监督权核对
-/
def check_5978dd261ea6_7 : Rule := ⟨.organization, "任何组织或者个人对违反劳动保障法律、法规的行为", "向劳动保障主管部门举报、投诉",
    .report, [.complain], some "劳动保障主管部门"⟩
theorem rule_5978dd261ea6_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_5978dd261ea6_7 e h a = .listed ↔ covered check_5978dd261ea6_7 e h a :=
  covered_iff check_5978dd261ea6_7 e h a
example : tests check_5978dd261ea6_7 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第六条（节选）　任何单位和个人都有保护湿地公园生态环境、人文历史、自然风貌、环境卫生和公共设施的义务，有权举报、制止损害和破坏湿地公园的行为。
单位及个人监督权核对
-/
def check_c73f9a51d1e1_6 : Rule := ⟨.unit, "任何单位和个人都有保护湿地公园生态环境、人文历史、自然风貌、环境卫生和公共设施的义务，", "举报、制止损害和破坏湿地公园的行为",
    .report, [.stop], none⟩
theorem rule_c73f9a51d1e1_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_c73f9a51d1e1_6 e h a = .listed ↔ covered check_c73f9a51d1e1_6 e h a :=
  covered_iff check_c73f9a51d1e1_6 e h a
example : tests check_c73f9a51d1e1_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第九条（节选）　任何单位和个人都有保护阿哈水库水资源环境的义务，有权举报、劝阻损害水资源环境的行为。
单位及个人监督权核对
-/
def check_97601d8be6a2_9 : Rule := ⟨.unit, "任何单位和个人都有保护阿哈水库水资源环境的义务，", "举报、劝阻损害水资源环境的行为",
    .report, [.dissuade], none⟩
theorem rule_97601d8be6a2_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_97601d8be6a2_9 e h a = .listed ↔ covered check_97601d8be6a2_9 e h a :=
  covered_iff check_97601d8be6a2_9 e h a
example : tests check_97601d8be6a2_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第十条（节选）　任何单位和个人都有权投诉、举报违反青岩古镇保护、利用和管理规范的行为。
单位及个人监督权核对
-/
def check_d95d3177fdf7_10 : Rule := ⟨.unit, "任何单位和个人都", "投诉、举报违反青岩古镇保护、利用和管理规范的行为",
    .complain, [.report], none⟩
theorem rule_d95d3177fdf7_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_d95d3177fdf7_10 e h a = .listed ↔ covered check_d95d3177fdf7_10 e h a :=
  covered_iff check_d95d3177fdf7_10 e h a
example : tests check_d95d3177fdf7_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
