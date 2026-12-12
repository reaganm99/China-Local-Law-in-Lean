import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第八条（节选）　任何单位和个人都有保护红色文化遗存的义务，有权劝阻和举报破坏红色文化遗存的行为。
单位及个人监督权核对
-/
def check_a2f0d393d55a_8 : Rule := ⟨.unit, "任何单位和个人都有保护红色文化遗存的义务，", "劝阻和举报破坏红色文化遗存的行为",
    .dissuade, [.report], none⟩
theorem rule_a2f0d393d55a_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_a2f0d393d55a_8 e h a = .listed ↔ covered check_a2f0d393d55a_8 e h a :=
  covered_iff check_a2f0d393d55a_8 e h a
example : tests check_a2f0d393d55a_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十九条（节选）　任何单位和个人都有权对违反本条例的行为进行投诉举报。
单位及个人监督权核对
-/
def check_124fd57301a6_19 : Rule := ⟨.unit, "任何单位和个人都", "对违反本条例的行为进行投诉举报",
    .complain, [.report], none⟩
theorem rule_124fd57301a6_19 (e : Evidence) (h : Holder) (a : Act) :
    review check_124fd57301a6_19 e h a = .listed ↔ covered check_124fd57301a6_19 e h a :=
  covered_iff check_124fd57301a6_19 e h a
example : tests check_124fd57301a6_19 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第八条（节选）　任何单位和个人都有权举报妨害镜泊湖水域船舶管理、扰乱镜泊湖水域交通运输秩序、破坏镜泊湖水域生态环境的行为。
单位及个人监督权核对
-/
def check_e1e2cd7aaa95_8 : Rule := ⟨.unit, "任何单位和个人都", "举报妨害镜泊湖水域船舶管理、扰乱镜泊湖水域交通运输秩序、破坏镜泊湖水域生态环境的行为",
    .report, [], none⟩
theorem rule_e1e2cd7aaa95_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_e1e2cd7aaa95_8 e h a = .listed ↔ covered check_e1e2cd7aaa95_8 e h a :=
  covered_iff check_e1e2cd7aaa95_8 e h a
example : tests check_e1e2cd7aaa95_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
