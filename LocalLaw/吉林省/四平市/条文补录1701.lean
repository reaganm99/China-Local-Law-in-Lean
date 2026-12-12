import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十六条（节选）　市、县（市）区精神文明建设办事机构应当加强文明行为促进工作的规划指导、组织协调、统筹推进、督促检查，
加强工作
-/
def check_46b432d5a4a8_16 : Rule := ⟨"市、县（市）区精神文明建设办事机构", .strengthen, "文明行为促进工作的规划指导、组织协调、统筹推进、督促检查"⟩
theorem rule_46b432d5a4a8_16 (e : Evidence) :
    review check_46b432d5a4a8_16 e = .missing ↔ gap check_46b432d5a4a8_16 e :=
  gap_iff check_46b432d5a4a8_16 e
example : tests check_46b432d5a4a8_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第九条（节选）　网络信息内容多渠道分发服务机构、网络表演、网络视听经纪机构应当加强对网络主播的管理和约束，
加强工作
-/
def check_2241d44201ff_9 : Rule := ⟨"网络信息内容多渠道分发服务机构、网络表演、网络视听经纪机构", .strengthen, "对网络主播的管理和约束"⟩
theorem rule_2241d44201ff_9 (e : Evidence) :
    review check_2241d44201ff_9 e = .missing ↔ gap check_2241d44201ff_9 e :=
  gap_iff check_2241d44201ff_9 e
example : tests check_2241d44201ff_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
