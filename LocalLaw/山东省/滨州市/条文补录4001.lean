import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第六条（节选）　任何单位和个人有权对违反本条例及相关法律、法规的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_04e56690c44c_6 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例及相关法律、法规的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_04e56690c44c_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_04e56690c44c_6 e h a = .listed ↔ covered check_04e56690c44c_6 e h a :=
  covered_iff check_04e56690c44c_6 e h a
example : tests check_04e56690c44c_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第八条（节选）　对破坏城市景观风貌的行为，任何单位和个人有权劝阻和举报。
单位及个人监督权核对
-/
def check_6b1adc7dcc75_8 : Rule := ⟨.unit, "对破坏城市景观风貌的行为，任何单位和个人", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_6b1adc7dcc75_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_6b1adc7dcc75_8 e h a = .listed ↔ covered check_6b1adc7dcc75_8 e h a :=
  covered_iff check_6b1adc7dcc75_8 e h a
example : tests check_6b1adc7dcc75_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
