import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十二条（节选）　任何组织或者个人对用人单位、人力资源中介服务组织违反劳动保障法律、法规的行为，有权向市、县（市）、区人力资源社会保障行政部门投诉、举报。
组织及个人监督权核对
-/
def check_2dff372d98cb_42 : Rule := ⟨.organization, "任何组织或者个人对用人单位、人力资源中介服务组织违反劳动保障法律、法规的行为，", "向市、县（市）、区人力资源社会保障行政部门投诉、举报",
    .complain, [.report], some "市、县（市）、区人力资源社会保障行政部门"⟩
theorem rule_2dff372d98cb_42 (e : Evidence) (h : Holder) (a : Act) :
    review check_2dff372d98cb_42 e h a = .listed ↔ covered check_2dff372d98cb_42 e h a :=
  covered_iff check_2dff372d98cb_42 e h a
example : tests check_2dff372d98cb_42 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第十条（节选）　任何单位和个人都有依法保护双槐树遗址的义务，有权对破坏遗址的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_999762774db8_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护双槐树遗址的义务，", "对破坏遗址的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_999762774db8_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_999762774db8_10 e h a = .listed ↔ covered check_999762774db8_10 e h a :=
  covered_iff check_999762774db8_10 e h a
example : tests check_999762774db8_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第七条（节选）　任何单位和个人都有保护嵩山历史建筑群的义务，并有权对违反本条例的行为进行制止、举报和控告。
单位及个人监督权核对
-/
def check_77057484193a_7 : Rule := ⟨.unit, "任何单位和个人都有保护嵩山历史建筑群的义务，并", "对违反本条例的行为进行制止、举报和控告",
    .stop, [.report, .accuse], none⟩
theorem rule_77057484193a_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_77057484193a_7 e h a = .listed ↔ covered check_77057484193a_7 e h a :=
  covered_iff check_77057484193a_7 e h a
example : tests check_77057484193a_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第七条（节选）　任何单位和个人都有保护生态林的义务，有权制止、举报损害生态林的行为。
单位及个人监督权核对
-/
def check_ffd240a1b87f_7 : Rule := ⟨.unit, "任何单位和个人都有保护生态林的义务，", "制止、举报损害生态林的行为",
    .stop, [.report], none⟩
theorem rule_ffd240a1b87f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ffd240a1b87f_7 e h a = .listed ↔ covered check_ffd240a1b87f_7 e h a :=
  covered_iff check_ffd240a1b87f_7 e h a
example : tests check_ffd240a1b87f_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
