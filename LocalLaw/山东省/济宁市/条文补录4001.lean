import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第八条（节选）　任何单位和个人都有义务保护农村人居环境，有权对破坏农村人居环境的行为进行劝阻或者举报。
单位及个人监督权核对
-/
def check_83908b107ac3_8 : Rule := ⟨.unit, "任何单位和个人都有义务保护农村人居环境，", "对破坏农村人居环境的行为进行劝阻或者举报",
    .dissuade, [.report], none⟩
theorem rule_83908b107ac3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_83908b107ac3_8 e h a = .listed ↔ covered check_83908b107ac3_8 e h a :=
  covered_iff check_83908b107ac3_8 e h a
example : tests check_83908b107ac3_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第二十七条（节选）　任何单位和个人都有节约用水的义务，并有权劝阻、举报浪费水资源的行为。
单位及个人监督权核对
-/
def check_3cd031aac6db_27 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，并", "劝阻、举报浪费水资源的行为",
    .dissuade, [.report], none⟩
theorem rule_3cd031aac6db_27 (e : Evidence) (h : Holder) (a : Act) :
    review check_3cd031aac6db_27 e h a = .listed ↔ covered check_3cd031aac6db_27 e h a :=
  covered_iff check_3cd031aac6db_27 e h a
example : tests check_3cd031aac6db_27 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
