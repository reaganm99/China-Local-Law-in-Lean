import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第八条（节选）　任何单位和个人都有保护襄阳古城的义务，并有权劝阻和举报破坏古城的行为。
单位及个人监督权核对
-/
def check_afa446c5bbe6_8 : Rule := ⟨.unit, "任何单位和个人都有保护襄阳古城的义务，并", "劝阻和举报破坏古城的行为",
    .dissuade, [.report], none⟩
theorem rule_afa446c5bbe6_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_afa446c5bbe6_8 e h a = .listed ↔ covered check_afa446c5bbe6_8 e h a :=
  covered_iff check_afa446c5bbe6_8 e h a
example : tests check_afa446c5bbe6_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第八条（节选）　任何组织和个人都有依法保护城墙的义务,有权制止、举报破坏城墙的行为。
组织及个人监督权核对
-/
def check_7613adcc27f1_8 : Rule := ⟨.organization, "任何组织和个人都有依法保护城墙的义务,", "制止、举报破坏城墙的行为",
    .stop, [.report], none⟩
theorem rule_7613adcc27f1_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_7613adcc27f1_8 e h a = .listed ↔ covered check_7613adcc27f1_8 e h a :=
  covered_iff check_7613adcc27f1_8 e h a
example : tests check_7613adcc27f1_8 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十一条（节选）　任何单位和个人都有权对违反本条例的行为进行监督、举报。
单位及个人监督权核对
-/
def check_3b262f58a21a_21 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行监督、举报",
    .oversee, [.report], none⟩
theorem rule_3b262f58a21a_21 (e : Evidence) (h : Holder) (a : Act) :
    review check_3b262f58a21a_21 e h a = .listed ↔ covered check_3b262f58a21a_21 e h a :=
  covered_iff check_3b262f58a21a_21 e h a
example : tests check_3b262f58a21a_21 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十条（节选）　任何单位和个人都有保护古山寨义务，有权对破坏、侵害古山寨的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_16098b8f2cf0_10 : Rule := ⟨.unit, "任何单位和个人都有保护古山寨义务，", "对破坏、侵害古山寨的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_16098b8f2cf0_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_16098b8f2cf0_10 e h a = .listed ↔ covered check_16098b8f2cf0_10 e h a :=
  covered_iff check_16098b8f2cf0_10 e h a
example : tests check_16098b8f2cf0_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第六条（节选）　任何单位和个人都有防治建筑垃圾污染环境的义务，并有权对造成建筑垃圾污染环境的违法行为进行举报和投诉。
单位及个人监督权核对
-/
def check_98cb4917326c_6 : Rule := ⟨.unit, "任何单位和个人都有防治建筑垃圾污染环境的义务，并", "对造成建筑垃圾污染环境的违法行为进行举报和投诉",
    .report, [.complain], none⟩
theorem rule_98cb4917326c_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_98cb4917326c_6 e h a = .listed ↔ covered check_98cb4917326c_6 e h a :=
  covered_iff check_98cb4917326c_6 e h a
example : tests check_98cb4917326c_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
