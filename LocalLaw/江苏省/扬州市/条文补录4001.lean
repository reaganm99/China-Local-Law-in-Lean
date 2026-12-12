import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第八条（节选）　任何单位和个人都有依法保护扬州古城的义务，对破坏扬州古城的行为有权制止、检举和控告。
单位及个人监督权核对
-/
def check_234192e19514_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护扬州古城的义务，对破坏扬州古城的行为", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_234192e19514_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_234192e19514_8 e h a = .listed ↔ covered check_234192e19514_8 e h a :=
  covered_iff check_234192e19514_8 e h a
example : tests check_234192e19514_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
