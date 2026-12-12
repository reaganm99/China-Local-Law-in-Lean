import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第六条（节选）　任何单位和个人都有保护公园的义务，有权对违反本条例的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_22daefde6d10_6 : Rule := ⟨.unit, "任何单位和个人都有保护公园的义务，", "对违反本条例的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_22daefde6d10_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_22daefde6d10_6 e h a = .listed ↔ covered check_22daefde6d10_6 e h a :=
  covered_iff check_22daefde6d10_6 e h a
example : tests check_22daefde6d10_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第七条（节选）　任何单位和个人都有保护农业资源的义务，对侵占或者破坏农业资源的行为有权报告和检举。
单位及个人监督权核对
-/
def check_6b77e4da44fc_7 : Rule := ⟨.unit, "任何单位和个人都有保护农业资源的义务，对侵占或者破坏农业资源的行为", "报告和检举",
    .notify, [.denounce], none⟩
theorem rule_6b77e4da44fc_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_6b77e4da44fc_7 e h a = .listed ↔ covered check_6b77e4da44fc_7 e h a :=
  covered_iff check_6b77e4da44fc_7 e h a
example : tests check_6b77e4da44fc_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十四条（节选）　任何单位和个人都有保护城市供水设施的义务，对违反本办法规定的行为，有权制止和检举。
单位及个人监督权核对
-/
def check_ab59f7882512_44 : Rule := ⟨.unit, "任何单位和个人都有保护城市供水设施的义务，对违反本办法规定的行为，", "制止和检举",
    .stop, [.denounce], none⟩
theorem rule_ab59f7882512_44 (e : Evidence) (h : Holder) (a : Act) :
    review check_ab59f7882512_44 e h a = .listed ↔ covered check_ab59f7882512_44 e h a :=
  covered_iff check_ab59f7882512_44 e h a
example : tests check_ab59f7882512_44 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十二条（节选）　任何单位和个人有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_95e8e9156565_62 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_95e8e9156565_62 (e : Evidence) (h : Holder) (a : Act) :
    review check_95e8e9156565_62 e h a = .listed ↔ covered check_95e8e9156565_62 e h a :=
  covered_iff check_95e8e9156565_62 e h a
example : tests check_95e8e9156565_62 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第五条（节选）　任何单位和个人都有遵守城市规划的义务，并有权对违反城市规划的行为进行检举和控告。
单位及个人监督权核对
-/
def check_177735afc76c_5 : Rule := ⟨.unit, "任何单位和个人都有遵守城市规划的义务，并", "对违反城市规划的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_177735afc76c_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_177735afc76c_5 e h a = .listed ↔ covered check_177735afc76c_5 e h a :=
  covered_iff check_177735afc76c_5 e h a
example : tests check_177735afc76c_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第七条（节选）　任何单位和个人都有保护晋阳古城遗址的义务，有权制止、检举和控告破坏晋阳古城遗址、盗掘文物及其他有损于晋阳古城遗址的行为。
单位及个人监督权核对
-/
def check_ce1786100d58_7 : Rule := ⟨.unit, "任何单位和个人都有保护晋阳古城遗址的义务，", "制止、检举和控告破坏晋阳古城遗址、盗掘文物及其他有损于晋阳古城遗址的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_ce1786100d58_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ce1786100d58_7 e h a = .listed ↔ covered check_ce1786100d58_7 e h a :=
  covered_iff check_ce1786100d58_7 e h a
example : tests check_ce1786100d58_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四十条（节选）　对违反生活垃圾分类规定的行为，任何单位和个人有权向市容环境卫生管理机构、有关部门投诉举报。
单位及个人监督权核对
-/
def check_785c70d9d9af_40 : Rule := ⟨.unit, "对违反生活垃圾分类规定的行为，任何单位和个人", "向市容环境卫生管理机构、有关部门投诉举报",
    .complain, [.report], some "市容环境卫生管理机构、有关部门"⟩
theorem rule_785c70d9d9af_40 (e : Evidence) (h : Holder) (a : Act) :
    review check_785c70d9d9af_40 e h a = .listed ↔ covered check_785c70d9d9af_40 e h a :=
  covered_iff check_785c70d9d9af_40 e h a
example : tests check_785c70d9d9af_40 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
