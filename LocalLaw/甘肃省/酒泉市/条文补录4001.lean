import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第八条（节选）　任何单位和个人都有义务保护饮用水水源地，有权对破坏和污染饮用水水源地的行为进行检举。
单位及个人监督权核对
-/
def check_0d34ae0a35ec_8 : Rule := ⟨.unit, "任何单位和个人都有义务保护饮用水水源地，", "对破坏和污染饮用水水源地的行为进行检举",
    .denounce, [], none⟩
theorem rule_0d34ae0a35ec_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0d34ae0a35ec_8 e h a = .listed ↔ covered check_0d34ae0a35ec_8 e h a :=
  covered_iff check_0d34ae0a35ec_8 e h a
example : tests check_0d34ae0a35ec_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
