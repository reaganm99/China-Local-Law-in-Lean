import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第九条（节选）　任何单位和个人都有享受良好城镇容貌和环境卫生的权利，负有维护城镇容貌和环境卫生的义务，并有权对影响城镇容貌和环境卫生的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_0321c164980a_9 : Rule := ⟨.unit, "任何单位和个人都有享受良好城镇容貌和环境卫生的权利，负有维护城镇容貌和环境卫生的义务，并", "对影响城镇容貌和环境卫生的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_0321c164980a_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_0321c164980a_9 e h a = .listed ↔ covered check_0321c164980a_9 e h a :=
  covered_iff check_0321c164980a_9 e h a
example : tests check_0321c164980a_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五十三条（节选）　任何单位和个人均有权检举和控告文明乡村工作中的违法行为。
单位及个人监督权核对
-/
def check_5697bfb4a235_53 : Rule := ⟨.unit, "任何单位和个人均", "检举和控告文明乡村工作中的违法行为",
    .denounce, [.accuse], none⟩
theorem rule_5697bfb4a235_53 (e : Evidence) (h : Holder) (a : Act) :
    review check_5697bfb4a235_53 e h a = .listed ↔ covered check_5697bfb4a235_53 e h a :=
  covered_iff check_5697bfb4a235_53 e h a
example : tests check_5697bfb4a235_53 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第七条（节选）　任何单位和个人都有依法保护与传承红色文化的义务，并有权对破坏、损毁红色文化物质资源和歪曲、丑化、亵渎、否定沂蒙精神的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_8f262eb76525_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护与传承红色文化的义务，并", "对破坏、损毁红色文化物质资源和歪曲、丑化、亵渎、否定沂蒙精神的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_8f262eb76525_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8f262eb76525_7 e h a = .listed ↔ covered check_8f262eb76525_7 e h a :=
  covered_iff check_8f262eb76525_7 e h a
example : tests check_8f262eb76525_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
