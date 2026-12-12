import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第七条（节选）　任何单位和个人都有遵守国土空间规划、土地管理、建筑管理相关法律、法规的义务，并有权对农村住房建设中的违法行为进行检举和控告。
单位及个人监督权核对
-/
def check_714b3f54f059_7 : Rule := ⟨.unit, "任何单位和个人都有遵守国土空间规划、土地管理、建筑管理相关法律、法规的义务，并", "对农村住房建设中的违法行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_714b3f54f059_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_714b3f54f059_7 e h a = .listed ↔ covered check_714b3f54f059_7 e h a :=
  covered_iff check_714b3f54f059_7 e h a
example : tests check_714b3f54f059_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第十条（节选）　任何单位和个人都有保护饮用水水源的义务，有权对污染饮用水水源生态环境、破坏饮用水水源保护设施等行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_a65a7667c67c_10 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源的义务，", "对污染饮用水水源生态环境、破坏饮用水水源保护设施等行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_a65a7667c67c_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a65a7667c67c_10 e h a = .listed ↔ covered check_a65a7667c67c_10 e h a :=
  covered_iff check_a65a7667c67c_10 e h a
example : tests check_a65a7667c67c_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
