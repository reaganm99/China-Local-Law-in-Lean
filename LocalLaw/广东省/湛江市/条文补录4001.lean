import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第七条（节选）　任何单位和个人都有权对破坏公园环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_ef5102b19337_7 : Rule := ⟨.unit, "任何单位和个人都", "对破坏公园环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_ef5102b19337_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_ef5102b19337_7 e h a = .listed ↔ covered check_ef5102b19337_7 e h a :=
  covered_iff check_ef5102b19337_7 e h a
example : tests check_ef5102b19337_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第七条（节选）　任何单位和个人都有保护湖光岩景区风景名胜资源的义务，并有权制止、检举破坏湖光岩景区风景名胜资源的行为。
单位及个人监督权核对
-/
def check_d16a7ba4c34c_7 : Rule := ⟨.unit, "任何单位和个人都有保护湖光岩景区风景名胜资源的义务，并", "制止、检举破坏湖光岩景区风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_d16a7ba4c34c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_d16a7ba4c34c_7 e h a = .listed ↔ covered check_d16a7ba4c34c_7 e h a :=
  covered_iff check_d16a7ba4c34c_7 e h a
example : tests check_d16a7ba4c34c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第八条（节选）　任何单位和个人都有保护鹤地水库饮用水水源的义务，有权对污染鹤地水库饮用水水源的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_ee0619a55864_8 : Rule := ⟨.unit, "任何单位和个人都有保护鹤地水库饮用水水源的义务，", "对污染鹤地水库饮用水水源的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_ee0619a55864_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_ee0619a55864_8 e h a = .listed ↔ covered check_ee0619a55864_8 e h a :=
  covered_iff check_ee0619a55864_8 e h a
example : tests check_ee0619a55864_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
