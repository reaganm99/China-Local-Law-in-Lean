import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第七条（节选）　任何单位和个人都有保护历史文化名城的义务，并有权检举、控告和制止破坏历史文化名城的行为。
单位及个人监督权核对
-/
def check_8cd18d6a2722_7 : Rule := ⟨.unit, "任何单位和个人都有保护历史文化名城的义务，并", "检举、控告和制止破坏历史文化名城的行为",
    .denounce, [.accuse, .stop], none⟩
theorem rule_8cd18d6a2722_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8cd18d6a2722_7 e h a = .listed ↔ covered check_8cd18d6a2722_7 e h a :=
  covered_iff check_8cd18d6a2722_7 e h a
example : tests check_8cd18d6a2722_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第十条（节选）　任何单位和个人都有保护大围山区域生态和人文资源的义务，并有权劝阻、举报破坏大围山区域生态和人文资源的行为。
单位及个人监督权核对
-/
def check_23dc8af0ed94_10 : Rule := ⟨.unit, "任何单位和个人都有保护大围山区域生态和人文资源的义务，并", "劝阻、举报破坏大围山区域生态和人文资源的行为",
    .dissuade, [.report], none⟩
theorem rule_23dc8af0ed94_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_23dc8af0ed94_10 e h a = .listed ↔ covered check_23dc8af0ed94_10 e h a :=
  covered_iff check_23dc8af0ed94_10 e h a
example : tests check_23dc8af0ed94_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第六条（节选）　任何单位和个人都有保护株树桥水库饮用水水源的义务,有权对污染和破坏株树桥水库饮用水水源的行为进行劝阻、检举和控告。
单位及个人监督权核对
-/
def check_d35091af297d_6 : Rule := ⟨.unit, "任何单位和个人都有保护株树桥水库饮用水水源的义务,", "对污染和破坏株树桥水库饮用水水源的行为进行劝阻、检举和控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_d35091af297d_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d35091af297d_6 e h a = .listed ↔ covered check_d35091af297d_6 e h a :=
  covered_iff check_d35091af297d_6 e h a
example : tests check_d35091af297d_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第九条（节选）　任何单位和个人都有保护风景名胜资源的义务，并有权劝阻、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_169b04385274_9 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，并", "劝阻、检举破坏风景名胜资源的行为",
    .dissuade, [.denounce], none⟩
theorem rule_169b04385274_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_169b04385274_9 e h a = .listed ↔ covered check_169b04385274_9 e h a :=
  covered_iff check_169b04385274_9 e h a
example : tests check_169b04385274_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
