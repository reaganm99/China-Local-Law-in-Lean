import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十条（节选）　流域管理机构应当加强水位变化动态监测，
加强工作
-/
def check_a6f8fc744702_10 : Rule := ⟨"流域管理机构", .strengthen, "水位变化动态监测"⟩
theorem rule_a6f8fc744702_10 (e : Evidence) :
    review check_a6f8fc744702_10 e = .missing ↔ gap check_a6f8fc744702_10 e :=
  gap_iff check_a6f8fc744702_10 e
example : tests check_a6f8fc744702_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
