import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第十二条（节选）　任何单位和个人对损害古树后备资源及擅自移动、损毁古树后备资源保护标志和保护设施的行为有权制止或者举报。
单位及个人监督权核对
-/
def check_a93356ec1a65_12 : Rule := ⟨.unit, "任何单位和个人对损害古树后备资源及擅自移动、损毁古树后备资源保护标志和保护设施的行为", "制止或者举报",
    .stop, [.report], none⟩
theorem rule_a93356ec1a65_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_a93356ec1a65_12 e h a = .listed ↔ covered check_a93356ec1a65_12 e h a :=
  covered_iff check_a93356ec1a65_12 e h a
example : tests check_a93356ec1a65_12 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十二条（节选）　任何单位和个人都有遵守海岸带保护法律、法规的义务，并有权对违反海岸带保护法律、法规的行为检举、控告。
单位及个人监督权核对
-/
def check_52b38420a9d9_12 : Rule := ⟨.unit, "任何单位和个人都有遵守海岸带保护法律、法规的义务，并", "对违反海岸带保护法律、法规的行为检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_52b38420a9d9_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_52b38420a9d9_12 e h a = .listed ↔ covered check_52b38420a9d9_12 e h a :=
  covered_iff check_52b38420a9d9_12 e h a
example : tests check_52b38420a9d9_12 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
