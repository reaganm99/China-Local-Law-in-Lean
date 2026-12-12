import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第八条（节选）　对违反本条例的行为，任何单位和个人有权进行监督和检举。
单位及个人监督权核对
-/
def check_c566d4a0ec6d_8 : Rule := ⟨.unit, "对违反本条例的行为，任何单位和个人", "进行监督和检举",
    .oversee, [.denounce], none⟩
theorem rule_c566d4a0ec6d_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c566d4a0ec6d_8 e h a = .listed ↔ covered check_c566d4a0ec6d_8 e h a :=
  covered_iff check_c566d4a0ec6d_8 e h a
example : tests check_c566d4a0ec6d_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第八条（节选）　任何单位和个人都有合理利用和保护城市排水设施的权利和义务，并有权对违反本条例的行为进行制止、检举和控告。
单位及个人监督权核对
-/
def check_50a753d7c8bd_8 : Rule := ⟨.unit, "任何单位和个人都有合理利用和保护城市排水设施的权利和义务，并", "对违反本条例的行为进行制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_50a753d7c8bd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_50a753d7c8bd_8 e h a = .listed ↔ covered check_50a753d7c8bd_8 e h a :=
  covered_iff check_50a753d7c8bd_8 e h a
example : tests check_50a753d7c8bd_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第五条（节选）　任何单位和个人都有保护城市道路照明设施的义务，有权对损害城市道路照明设施的行为进行监督和举报。
单位及个人监督权核对
-/
def check_8486c41c8afe_5 : Rule := ⟨.unit, "任何单位和个人都有保护城市道路照明设施的义务，", "对损害城市道路照明设施的行为进行监督和举报",
    .oversee, [.report], none⟩
theorem rule_8486c41c8afe_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_8486c41c8afe_5 e h a = .listed ↔ covered check_8486c41c8afe_5 e h a :=
  covered_iff check_8486c41c8afe_5 e h a
example : tests check_8486c41c8afe_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第六条（节选）　任何单位和个人都有节约用水的义务，有权对违反本条例规定的行为进行举报。
单位及个人监督权核对
-/
def check_6ecc7719b904_6 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，", "对违反本条例规定的行为进行举报",
    .report, [], none⟩
theorem rule_6ecc7719b904_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_6ecc7719b904_6 e h a = .listed ↔ covered check_6ecc7719b904_6 e h a :=
  covered_iff check_6ecc7719b904_6 e h a
example : tests check_6ecc7719b904_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
