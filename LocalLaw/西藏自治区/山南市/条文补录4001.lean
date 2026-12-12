import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第九条（节选）　任何单位和个人都有维护农牧区人居环境的义务，有权对破坏农牧区人居环境的行为进行劝阻或者举报。
单位及个人监督权核对
-/
def check_f82f8e034892_9 : Rule := ⟨.unit, "任何单位和个人都有维护农牧区人居环境的义务，", "对破坏农牧区人居环境的行为进行劝阻或者举报",
    .dissuade, [.report], none⟩
theorem rule_f82f8e034892_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f82f8e034892_9 e h a = .listed ↔ covered check_f82f8e034892_9 e h a :=
  covered_iff check_f82f8e034892_9 e h a
example : tests check_f82f8e034892_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第七条（节选）　任何单位和个人都有保护沙棘林的义务，对侵占或者破坏沙棘林的行为有权检举和控告。
单位及个人监督权核对
-/
def check_3a5d26d120e7_7 : Rule := ⟨.unit, "任何单位和个人都有保护沙棘林的义务，对侵占或者破坏沙棘林的行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_3a5d26d120e7_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3a5d26d120e7_7 e h a = .listed ↔ covered check_3a5d26d120e7_7 e h a :=
  covered_iff check_3a5d26d120e7_7 e h a
example : tests check_3a5d26d120e7_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十条（节选）　任何单位和个人对破坏雅鲁藏布江生态环境的行为有权投诉、举报。
单位及个人监督权核对
-/
def check_c45053ce1cc2_10 : Rule := ⟨.unit, "任何单位和个人对破坏雅鲁藏布江生态环境的行为", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_c45053ce1cc2_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_c45053ce1cc2_10 e h a = .listed ↔ covered check_c45053ce1cc2_10 e h a :=
  covered_iff check_c45053ce1cc2_10 e h a
example : tests check_c45053ce1cc2_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第八条（节选）　任何单位和个人都有义务保护饮用水水源地，有权对污染损害饮用水水源地的行为制止和检举。
单位及个人监督权核对
-/
def check_aa2f5b14d9e3_8 : Rule := ⟨.unit, "任何单位和个人都有义务保护饮用水水源地，", "对污染损害饮用水水源地的行为制止和检举",
    .stop, [.denounce], none⟩
theorem rule_aa2f5b14d9e3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_aa2f5b14d9e3_8 e h a = .listed ↔ covered check_aa2f5b14d9e3_8 e h a :=
  covered_iff check_aa2f5b14d9e3_8 e h a
example : tests check_aa2f5b14d9e3_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
