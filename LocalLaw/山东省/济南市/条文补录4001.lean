import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第八条（节选）　任何单位和个人都有爱护农村公路的义务，有权举报和制止破坏、损坏农村公路和影响农村公路安全的行为。
单位及个人监督权核对
-/
def check_52e8080f99df_8 : Rule := ⟨.unit, "任何单位和个人都有爱护农村公路的义务，", "举报和制止破坏、损坏农村公路和影响农村公路安全的行为",
    .report, [.stop], none⟩
theorem rule_52e8080f99df_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_52e8080f99df_8 e h a = .listed ↔ covered check_52e8080f99df_8 e h a :=
  covered_iff check_52e8080f99df_8 e h a
example : tests check_52e8080f99df_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第八条（节选）　任何单位和个人有使用市政设施的权利和爱护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_1d68ba7b3e30_8 : Rule := ⟨.unit, "任何单位和个人有使用市政设施的权利和爱护市政设施的义务，对损坏市政设施或者影响市政设施正常使用的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_1d68ba7b3e30_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_1d68ba7b3e30_8 e h a = .listed ↔ covered check_1d68ba7b3e30_8 e h a :=
  covered_iff check_1d68ba7b3e30_8 e h a
example : tests check_1d68ba7b3e30_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第八条（节选）　任何单位和个人都有保护水土资源的义务，并有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_3c9b7394c1ce_8 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源的义务，并", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_3c9b7394c1ce_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_3c9b7394c1ce_8 e h a = .listed ↔ covered check_3c9b7394c1ce_8 e h a :=
  covered_iff check_3c9b7394c1ce_8 e h a
example : tests check_3c9b7394c1ce_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第六条（节选）　任何单位和个人都有保护水土资源、防治水土流失的义务，有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_6dd2040e348e_6 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、防治水土流失的义务，", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_6dd2040e348e_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_6dd2040e348e_6 e h a = .listed ↔ covered check_6dd2040e348e_6 e h a :=
  covered_iff check_6dd2040e348e_6 e h a
example : tests check_6dd2040e348e_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第八条（节选）　任何单位和个人对违反生活垃圾源头减量与分类管理的行为有权进行制止、投诉和举报。
单位及个人监督权核对
-/
def check_5792722dfe78_8 : Rule := ⟨.unit, "任何单位和个人对违反生活垃圾源头减量与分类管理的行为", "进行制止、投诉和举报",
    .stop, [.complain, .report], none⟩
theorem rule_5792722dfe78_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_5792722dfe78_8 e h a = .listed ↔ covered check_5792722dfe78_8 e h a :=
  covered_iff check_5792722dfe78_8 e h a
example : tests check_5792722dfe78_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第九条（节选）　任何单位和个人有依法用电的权利，有权举报和制止违反电力管理法律、法规的行为。
单位及个人监督权核对
-/
def check_65a54c721f6f_9 : Rule := ⟨.unit, "任何单位和个人有依法用电的权利，", "举报和制止违反电力管理法律、法规的行为",
    .report, [.stop], none⟩
theorem rule_65a54c721f6f_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_65a54c721f6f_9 e h a = .listed ↔ covered check_65a54c721f6f_9 e h a :=
  covered_iff check_65a54c721f6f_9 e h a
example : tests check_65a54c721f6f_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第六条（节选）　任何单位和个人都有节约用水的义务，对违反本条例的行为有权予以劝阻、制止、投诉和举报。
单位及个人监督权核对
-/
def check_284707f7a9b2_6 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，对违反本条例的行为", "予以劝阻、制止、投诉和举报",
    .dissuade, [.stop, .complain, .report], none⟩
theorem rule_284707f7a9b2_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_284707f7a9b2_6 e h a = .listed ↔ covered check_284707f7a9b2_6 e h a :=
  covered_iff check_284707f7a9b2_6 e h a
example : tests check_284707f7a9b2_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
