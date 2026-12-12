import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第七条（节选）　任何单位和个人都有保护农业生态环境的义务，并有权对污染和破坏农业生态环境的行为进行检举、控告。
单位及个人监督权核对
-/
def check_65d92ce3a959_7 : Rule := ⟨.unit, "任何单位和个人都有保护农业生态环境的义务，并", "对污染和破坏农业生态环境的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_65d92ce3a959_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_65d92ce3a959_7 e h a = .listed ↔ covered check_65d92ce3a959_7 e h a :=
  covered_iff check_65d92ce3a959_7 e h a
example : tests check_65d92ce3a959_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十条（节选）　任何单位和个人都有权举报破坏、损坏农村公路、非法占用农村公路、农村公路用地和影响农村公路安全的行为。
单位及个人监督权核对
-/
def check_d1053381eeca_10 : Rule := ⟨.unit, "任何单位和个人都", "举报破坏、损坏农村公路、非法占用农村公路、农村公路用地和影响农村公路安全的行为",
    .report, [], none⟩
theorem rule_d1053381eeca_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_d1053381eeca_10 e h a = .listed ↔ covered check_d1053381eeca_10 e h a :=
  covered_iff check_d1053381eeca_10 e h a
example : tests check_d1053381eeca_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第三十一条（节选）　任何单位和个人对违反本条例的行为，有权向农村扶贫开发工作机构和有关部门举报、投诉。
单位及个人监督权核对
-/
def check_bd0e0ea9d2b9_31 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，", "向农村扶贫开发工作机构和有关部门举报、投诉",
    .report, [.complain], some "农村扶贫开发工作机构和有关部门"⟩
theorem rule_bd0e0ea9d2b9_31 (e : Evidence) (h : Holder) (a : Act) :
    review check_bd0e0ea9d2b9_31 e h a = .listed ↔ covered check_bd0e0ea9d2b9_31 e h a :=
  covered_iff check_bd0e0ea9d2b9_31 e h a
example : tests check_bd0e0ea9d2b9_31 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第七条（节选）　任何单位和个人都有依法保护历史文化名城、名镇和历史文化保护区的义务，并有权检举、控告和制止破坏、损害历史文化名城、名镇和历史文化保护区的行为。
单位及个人监督权核对
-/
def check_2890a8c09f0c_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护历史文化名城、名镇和历史文化保护区的义务，并", "检举、控告和制止破坏、损害历史文化名城、名镇和历史文化保护区的行为",
    .denounce, [.accuse, .stop], none⟩
theorem rule_2890a8c09f0c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_2890a8c09f0c_7 e h a = .listed ↔ covered check_2890a8c09f0c_7 e h a :=
  covered_iff check_2890a8c09f0c_7 e h a
example : tests check_2890a8c09f0c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七条（节选）　任何单位和个人都有遵守土地管理法律、法规的义务，并有权对违反土地管理法律、法规的行为提出检举和控告。
单位及个人监督权核对
-/
def check_9ab3ca9b6267_7 : Rule := ⟨.unit, "任何单位和个人都有遵守土地管理法律、法规的义务，并", "对违反土地管理法律、法规的行为提出检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_9ab3ca9b6267_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9ab3ca9b6267_7 e h a = .listed ↔ covered check_9ab3ca9b6267_7 e h a :=
  covered_iff check_9ab3ca9b6267_7 e h a
example : tests check_9ab3ca9b6267_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第六条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_7cb34833cf75_6 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_7cb34833cf75_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_7cb34833cf75_6 e h a = .listed ↔ covered check_7cb34833cf75_6 e h a :=
  covered_iff check_7cb34833cf75_6 e h a
example : tests check_7cb34833cf75_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
