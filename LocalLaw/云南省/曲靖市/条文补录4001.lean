import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第八条（节选）　任何单位和个人都有保护名城的义务，都有权对破坏名城的行为进行劝阻或者检举。
单位及个人监督权核对
-/
def check_0fee583408cd_8 : Rule := ⟨.unit, "任何单位和个人都有保护名城的义务，都", "对破坏名城的行为进行劝阻或者检举",
    .dissuade, [.denounce], none⟩
theorem rule_0fee583408cd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0fee583408cd_8 e h a = .listed ↔ covered check_0fee583408cd_8 e h a :=
  covered_iff check_0fee583408cd_8 e h a
example : tests check_0fee583408cd_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第十条（节选）　任何单位和个人都有义务保护水环境，并有权对污染和损害饮用水水源地的行为进行劝阻、制止和举报。
单位及个人监督权核对
-/
def check_d30f74bd1776_10 : Rule := ⟨.unit, "任何单位和个人都有义务保护水环境，并", "对污染和损害饮用水水源地的行为进行劝阻、制止和举报",
    .dissuade, [.stop, .report], none⟩
theorem rule_d30f74bd1776_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_d30f74bd1776_10 e h a = .listed ↔ covered check_d30f74bd1776_10 e h a :=
  covered_iff check_d30f74bd1776_10 e h a
example : tests check_d30f74bd1776_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
