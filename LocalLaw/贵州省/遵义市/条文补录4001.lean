import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第七条（节选）　任何单位和个人都有爱护农村公路、公路用地和公路附属设施的义务，有权对损毁农村公路、侵占公路用地、破坏公路附属设施或者影响农村公路安全的行为进行举报。
单位及个人监督权核对
-/
def check_be816bd445be_7 : Rule := ⟨.unit, "任何单位和个人都有爱护农村公路、公路用地和公路附属设施的义务，", "对损毁农村公路、侵占公路用地、破坏公路附属设施或者影响农村公路安全的行为进行举报",
    .report, [], none⟩
theorem rule_be816bd445be_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_be816bd445be_7 e h a = .listed ↔ covered check_be816bd445be_7 e h a :=
  covered_iff check_be816bd445be_7 e h a
example : tests check_be816bd445be_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第七条（节选）　任何单位和个人都有依法保护海龙屯的义务，并有权制止、检举破坏海龙屯的行为。
单位及个人监督权核对
-/
def check_8fba0bbacc4f_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护海龙屯的义务，并", "制止、检举破坏海龙屯的行为",
    .stop, [.denounce], none⟩
theorem rule_8fba0bbacc4f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8fba0bbacc4f_7 e h a = .listed ↔ covered check_8fba0bbacc4f_7 e h a :=
  covered_iff check_8fba0bbacc4f_7 e h a
example : tests check_8fba0bbacc4f_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第十三条（节选）　任何单位和个人都有保护湘江的义务，有权制止、检举破坏湘江水资源和水生态环境的行为。
单位及个人监督权核对
-/
def check_1c72648fcff6_13 : Rule := ⟨.unit, "任何单位和个人都有保护湘江的义务，", "制止、检举破坏湘江水资源和水生态环境的行为",
    .stop, [.denounce], none⟩
theorem rule_1c72648fcff6_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_1c72648fcff6_13 e h a = .listed ↔ covered check_1c72648fcff6_13 e h a :=
  covered_iff check_1c72648fcff6_13 e h a
example : tests check_1c72648fcff6_13 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
