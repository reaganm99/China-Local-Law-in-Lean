import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第七条（节选）　任何单位和个人都有保护西安城墙的义务，有权检举、控告、制止损毁西安城墙的行为。
单位及个人监督权核对
-/
def check_277ff1d04d15_7 : Rule := ⟨.unit, "任何单位和个人都有保护西安城墙的义务，", "检举、控告、制止损毁西安城墙的行为",
    .denounce, [.accuse, .stop], none⟩
theorem rule_277ff1d04d15_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_277ff1d04d15_7 e h a = .listed ↔ covered check_277ff1d04d15_7 e h a :=
  covered_iff check_277ff1d04d15_7 e h a
example : tests check_277ff1d04d15_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第八条（节选）　任何单位和个人都有权制止和举报破坏城市污水处理和再生水利用设施的行为。
单位及个人监督权核对
-/
def check_c71cad8116bb_8 : Rule := ⟨.unit, "任何单位和个人都", "制止和举报破坏城市污水处理和再生水利用设施的行为",
    .stop, [.report], none⟩
theorem rule_c71cad8116bb_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c71cad8116bb_8 e h a = .listed ↔ covered check_c71cad8116bb_8 e h a :=
  covered_iff check_c71cad8116bb_8 e h a
example : tests check_c71cad8116bb_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十条（节选）　任何单位和个人都有保护大气环境的义务，并有权对污染大气环境的单位和个人进行举报；
单位及个人监督权核对
-/
def check_cb6296618fdc_10 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，并", "对污染大气环境的单位和个人进行举报",
    .report, [], none⟩
theorem rule_cb6296618fdc_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_cb6296618fdc_10 e h a = .listed ↔ covered check_cb6296618fdc_10 e h a :=
  covered_iff check_cb6296618fdc_10 e h a
example : tests check_cb6296618fdc_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六条（节选）　任何单位和个人都有权对违法处置建筑垃圾的行为进行制止和举报。
单位及个人监督权核对
-/
def check_d115a318d2bd_6 : Rule := ⟨.unit, "任何单位和个人都", "对违法处置建筑垃圾的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_d115a318d2bd_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_d115a318d2bd_6 e h a = .listed ↔ covered check_d115a318d2bd_6 e h a :=
  covered_iff check_d115a318d2bd_6 e h a
example : tests check_d115a318d2bd_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第六条（节选）　任何单位和个人对建设工程勘察、设计活动中的违法行为都有权检举、控告、投诉。
单位及个人监督权核对
-/
def check_09679902a487_6 : Rule := ⟨.unit, "任何单位和个人对建设工程勘察、设计活动中的违法行为都", "检举、控告、投诉",
    .denounce, [.accuse, .complain], none⟩
theorem rule_09679902a487_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_09679902a487_6 e h a = .listed ↔ covered check_09679902a487_6 e h a :=
  covered_iff check_09679902a487_6 e h a
example : tests check_09679902a487_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第六条（节选）　任何单位和个人都有保护黑河引水系统的义务，并有权对破坏引水、蓄水设施和污染水源的行为进行检举、控告。
单位及个人监督权核对
-/
def check_f1c3fa3435d7_6 : Rule := ⟨.unit, "任何单位和个人都有保护黑河引水系统的义务，并", "对破坏引水、蓄水设施和污染水源的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_f1c3fa3435d7_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_f1c3fa3435d7_6 e h a = .listed ↔ covered check_f1c3fa3435d7_6 e h a :=
  covered_iff check_f1c3fa3435d7_6 e h a
example : tests check_f1c3fa3435d7_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
