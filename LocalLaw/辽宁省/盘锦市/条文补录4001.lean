import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第九条（节选）　任何单位和个人都享有整洁、优美城乡容貌和环境卫生的权利，负有保持城乡容貌和环境卫生整洁的义务，并有权对破坏城乡容貌和环境卫生的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_7431e7d7edf4_9 : Rule := ⟨.unit, "任何单位和个人都享有整洁、优美城乡容貌和环境卫生的权利，负有保持城乡容貌和环境卫生整洁的义务，并", "对破坏城乡容貌和环境卫生的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_7431e7d7edf4_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_7431e7d7edf4_9 e h a = .listed ↔ covered check_7431e7d7edf4_9 e h a :=
  covered_iff check_7431e7d7edf4_9 e h a
example : tests check_7431e7d7edf4_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十五条（节选）　任何单位和个人都有保护大气环境的义务，有权对污染大气环境的单位和个人进行检举和控告；
单位及个人监督权核对
-/
def check_cd7a6bbd4b11_45 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，", "对污染大气环境的单位和个人进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_cd7a6bbd4b11_45 (e : Evidence) (h : Holder) (a : Act) :
    review check_cd7a6bbd4b11_45 e h a = .listed ↔ covered check_cd7a6bbd4b11_45 e h a :=
  covered_iff check_cd7a6bbd4b11_45 e h a
example : tests check_cd7a6bbd4b11_45 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
