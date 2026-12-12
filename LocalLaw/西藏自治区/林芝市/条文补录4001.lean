import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十六条（节选）　任何组织和个人都有依法保护传承红色文化资源的义务，并有权对损毁、侵占、破坏、污损和歪曲、丑化、亵渎、否定红色文化资源的行为进行劝阻、投诉、举报。
组织及个人监督权核对
-/
def check_baf2b0814e43_26 : Rule := ⟨.organization, "任何组织和个人都有依法保护传承红色文化资源的义务，并", "对损毁、侵占、破坏、污损和歪曲、丑化、亵渎、否定红色文化资源的行为进行劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_baf2b0814e43_26 (e : Evidence) (h : Holder) (a : Act) :
    review check_baf2b0814e43_26 e h a = .listed ↔ covered check_baf2b0814e43_26 e h a :=
  covered_iff check_baf2b0814e43_26 e h a
example : tests check_baf2b0814e43_26 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十一条（节选）　任何单位和个人对破坏雅鲁藏布江流域生态环境的行为有权依法投诉、举报。
单位及个人监督权核对
-/
def check_bca12989c8dc_11 : Rule := ⟨.unit, "任何单位和个人对破坏雅鲁藏布江流域生态环境的行为", "依法投诉、举报",
    .complain, [.report], none⟩
theorem rule_bca12989c8dc_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_bca12989c8dc_11 e h a = .listed ↔ covered check_bca12989c8dc_11 e h a :=
  covered_iff check_bca12989c8dc_11 e h a
example : tests check_bca12989c8dc_11 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
