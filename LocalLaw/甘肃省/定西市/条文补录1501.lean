import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第八条（节选）　鼓励既有供热系统进行节能和智能化改造。
鼓励事项
-/
def check_f61ebcd47d51_8 : Rule := ⟨.encourage, "", none, "既有供热系统进行节能和智能化改造"⟩
theorem rule_f61ebcd47d51_8 (e : Evidence) (c : Claim) :
    review check_f61ebcd47d51_8 e c = .matchesText ↔ applies check_f61ebcd47d51_8 e c :=
  matches_iff check_f61ebcd47d51_8 e c
example : tests check_f61ebcd47d51_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第十九条（节选）　鼓励公民、法人和其他组织通过购买保险等方式减轻气象灾害造成的损失。
鼓励事项
-/
def check_4ab5d237a6d7_19 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过购买保险等方式减轻气象灾害造成的损失"⟩
theorem rule_4ab5d237a6d7_19 (e : Evidence) (c : Claim) :
    review check_4ab5d237a6d7_19 e c = .matchesText ↔ applies check_4ab5d237a6d7_19 e c :=
  matches_iff check_4ab5d237a6d7_19 e c
example : tests check_4ab5d237a6d7_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第十条（节选）　鼓励单位和个人参与红色资源的保护传承。
鼓励事项
-/
def check_36b7e20ad8e0_10 : Rule := ⟨.encourage, "", none, "单位和个人参与红色资源的保护传承"⟩
theorem rule_36b7e20ad8e0_10 (e : Evidence) (c : Claim) :
    review check_36b7e20ad8e0_10 e c = .matchesText ↔ applies check_36b7e20ad8e0_10 e c :=
  matches_iff check_36b7e20ad8e0_10 e c
example : tests check_36b7e20ad8e0_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第九条（节选）　鼓励马家窑遗址、辛店遗址和寺洼遗址所在地的村民委员会通过民主协商将遗址保护纳入村规民约并组织实施。
鼓励事项
-/
def check_d193f1f3c781_9 : Rule := ⟨.encourage, "", none, "马家窑遗址、辛店遗址和寺洼遗址所在地的村民委员会通过民主协商将遗址保护纳入村规民约并组织实施"⟩
theorem rule_d193f1f3c781_9 (e : Evidence) (c : Claim) :
    review check_d193f1f3c781_9 e c = .matchesText ↔ applies check_d193f1f3c781_9 e c :=
  matches_iff check_d193f1f3c781_9 e c
example : tests check_d193f1f3c781_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
