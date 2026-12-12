import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第十二条（节选）　任何组织或者个人对劳动保障监察员的违法违纪行为，有权向人力资源社会保障行政部门或者有关机关检举、控告。
组织及个人监督权核对
-/
def check_65bb8addd3c0_12 : Rule := ⟨.organization, "任何组织或者个人对劳动保障监察员的违法违纪行为，", "向人力资源社会保障行政部门或者有关机关检举、控告",
    .denounce, [.accuse], some "人力资源社会保障行政部门或者有关机关"⟩
theorem rule_65bb8addd3c0_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_65bb8addd3c0_12 e h a = .listed ↔ covered check_65bb8addd3c0_12 e h a :=
  covered_iff check_65bb8addd3c0_12 e h a
example : tests check_65bb8addd3c0_12 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第二十一条（节选）　任何单位和个人都有保护基本农田的义务，并有权检举、控告侵占、破坏基本农田和其他违反本条例的行为。
单位及个人监督权核对
-/
def check_7d307a6cf9f1_21 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，并", "检举、控告侵占、破坏基本农田和其他违反本条例的行为",
    .denounce, [.accuse], none⟩
theorem rule_7d307a6cf9f1_21 (e : Evidence) (h : Holder) (a : Act) :
    review check_7d307a6cf9f1_21 e h a = .listed ↔ covered check_7d307a6cf9f1_21 e h a :=
  covered_iff check_7d307a6cf9f1_21 e h a
example : tests check_7d307a6cf9f1_21 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十条（节选）　任何单位和个人对审批机关违反本办法的行为，有权向其上级主管机关或者监察机关投诉、举报；
单位及个人监督权核对
-/
def check_3af66db4b8d8_40 : Rule := ⟨.unit, "任何单位和个人对审批机关违反本办法的行为，", "向其上级主管机关或者监察机关投诉、举报",
    .complain, [.report], some "其上级主管机关或者监察机关"⟩
theorem rule_3af66db4b8d8_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_3af66db4b8d8_40 e h a = .listed ↔ covered check_3af66db4b8d8_40 e h a :=
  covered_iff check_3af66db4b8d8_40 e h a
example : tests check_3af66db4b8d8_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十四条（节选）　任何单位和个人有权检举和控告违反本条例的行为。
单位及个人监督权核对
-/
def check_9a527fc6e3f4_54 : Rule := ⟨.unit, "任何单位和个人", "检举和控告违反本条例的行为",
    .denounce, [.accuse], none⟩
theorem rule_9a527fc6e3f4_54 (e : Evidence) (h : Holder) (a : Act) :
    review check_9a527fc6e3f4_54 e h a = .listed ↔ covered check_9a527fc6e3f4_54 e h a :=
  covered_iff check_9a527fc6e3f4_54 e h a
example : tests check_9a527fc6e3f4_54 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十三条（节选）　任何单位和个人对建设工程勘察、设计活动中的违法行为有权投诉、检举、控告。
单位及个人监督权核对
-/
def check_7dc95508f848_13 : Rule := ⟨.unit, "任何单位和个人对建设工程勘察、设计活动中的违法行为", "投诉、检举、控告",
    .complain, [.denounce, .accuse], none⟩
theorem rule_7dc95508f848_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_7dc95508f848_13 e h a = .listed ↔ covered check_7dc95508f848_13 e h a :=
  covered_iff check_7dc95508f848_13 e h a
example : tests check_7dc95508f848_13 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第六十三条（节选）　任何单位和个人都有权举报违反本条例规定的行为。
单位及个人监督权核对
-/
def check_27e71cb82a11_63 : Rule := ⟨.unit, "任何单位和个人都", "举报违反本条例规定的行为",
    .report, [], none⟩
theorem rule_27e71cb82a11_63 (e : Evidence) (h : Holder) (a : Act) :
    review check_27e71cb82a11_63 e h a = .listed ↔ covered check_27e71cb82a11_63 e h a :=
  covered_iff check_27e71cb82a11_63 e h a
example : tests check_27e71cb82a11_63 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第九条（节选）　任何单位和个人对违反非物质文化遗产法律、法规和本条例的行为，有权向文化主管部门举报或者投诉。
单位及个人监督权核对
-/
def check_f545c813c3d9_9 : Rule := ⟨.unit, "任何单位和个人对违反非物质文化遗产法律、法规和本条例的行为，", "向文化主管部门举报或者投诉",
    .report, [.complain], some "文化主管部门"⟩
theorem rule_f545c813c3d9_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f545c813c3d9_9 e h a = .listed ↔ covered check_f545c813c3d9_9 e h a :=
  covered_iff check_f545c813c3d9_9 e h a
example : tests check_f545c813c3d9_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
