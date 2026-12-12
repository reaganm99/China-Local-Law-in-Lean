import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第九条（节选）　任何单位和个人都有依法保护武当山古建筑群的义务，有权对违反本条例的行为进行劝阻、检举和控告。
单位及个人监督权核对
-/
def check_9e6c0abf6ecb_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护武当山古建筑群的义务，", "对违反本条例的行为进行劝阻、检举和控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_9e6c0abf6ecb_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9e6c0abf6ecb_9 e h a = .listed ↔ covered check_9e6c0abf6ecb_9 e h a :=
  covered_iff check_9e6c0abf6ecb_9 e h a
example : tests check_9e6c0abf6ecb_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
