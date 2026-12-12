import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十条（节选）　任何单位和个人都有保护北京中轴线的责任和义务，并有权制止、举报破坏北京中轴线的行为。
单位及个人监督权核对
-/
def check_b7cac74d8305_10 : Rule := ⟨.unit, "任何单位和个人都有保护北京中轴线的责任和义务，并", "制止、举报破坏北京中轴线的行为",
    .stop, [.report], none⟩
theorem rule_b7cac74d8305_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_b7cac74d8305_10 e h a = .listed ↔ covered check_b7cac74d8305_10 e h a :=
  covered_iff check_b7cac74d8305_10 e h a
example : tests check_b7cac74d8305_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第八条（节选）　任何单位和个人都有保护公园的义务，对违反本条例的行为有权劝阻、举报和控告。
单位及个人监督权核对
-/
def check_ddf273c16e37_8 : Rule := ⟨.unit, "任何单位和个人都有保护公园的义务，对违反本条例的行为", "劝阻、举报和控告",
    .dissuade, [.report, .accuse], none⟩
theorem rule_ddf273c16e37_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ddf273c16e37_8 e h a = .listed ↔ covered check_ddf273c16e37_8 e h a :=
  covered_iff check_ddf273c16e37_8 e h a
example : tests check_ddf273c16e37_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五条（节选）　任何单位和个人都有爱护公路、公路用地及公路附属设施的义务，有权检举损毁或者非法占用公路、公路用地及公路附属设施的行为。
单位及个人监督权核对
-/
def check_45c91a7b44e6_5 : Rule := ⟨.unit, "任何单位和个人都有爱护公路、公路用地及公路附属设施的义务，", "检举损毁或者非法占用公路、公路用地及公路附属设施的行为",
    .denounce, [], none⟩
theorem rule_45c91a7b44e6_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_45c91a7b44e6_5 e h a = .listed ↔ covered check_45c91a7b44e6_5 e h a :=
  covered_iff check_45c91a7b44e6_5 e h a
example : tests check_45c91a7b44e6_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第六条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并有权劝阻和检举破坏防洪工程设施的行为。
单位及个人监督权核对
-/
def check_48a8b1488034_6 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并", "劝阻和检举破坏防洪工程设施的行为",
    .dissuade, [.denounce], none⟩
theorem rule_48a8b1488034_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_48a8b1488034_6 e h a = .listed ↔ covered check_48a8b1488034_6 e h a :=
  covered_iff check_48a8b1488034_6 e h a
example : tests check_48a8b1488034_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第九十条（节选）　任何单位和个人都有权对负有消防工作职责的各级人民政府、有关部门及其工作人员在执法中的违法行为进行检举、控告。
单位及个人监督权核对
-/
def check_e9ae54ac125c_90 : Rule := ⟨.unit, "任何单位和个人都", "对负有消防工作职责的各级人民政府、有关部门及其工作人员在执法中的违法行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_e9ae54ac125c_90 (e : Evidence) (h : Holder) (a : Act) :
    review check_e9ae54ac125c_90 e h a = .listed ↔ covered check_e9ae54ac125c_90 e h a :=
  covered_iff check_e9ae54ac125c_90 e h a
example : tests check_e9ae54ac125c_90 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第五条（节选）　对违反本条例的行为，任何单位和个人都有权检举和控告。
单位及个人监督权核对
-/
def check_9760137ced04_5 : Rule := ⟨.unit, "对违反本条例的行为，任何单位和个人都", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_9760137ced04_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_9760137ced04_5 e h a = .listed ↔ covered check_9760137ced04_5 e h a :=
  covered_iff check_9760137ced04_5 e h a
example : tests check_9760137ced04_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十条（节选）　任何单位和个人都有权制止、投诉和举报损害绿化、破坏生态环境的行为。
单位及个人监督权核对
-/
def check_0073d439641f_10 : Rule := ⟨.unit, "任何单位和个人都", "制止、投诉和举报损害绿化、破坏生态环境的行为",
    .stop, [.complain, .report], none⟩
theorem rule_0073d439641f_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_0073d439641f_10 e h a = .listed ↔ covered check_0073d439641f_10 e h a :=
  covered_iff check_0073d439641f_10 e h a
example : tests check_0073d439641f_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
