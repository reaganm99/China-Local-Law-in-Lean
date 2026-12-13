import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十五条（节选）　县（市）人民政府应当加强河流生态系统修复，
加强工作
-/
def check_eb6ce32262eb_35 : Rule := ⟨"县（市）人民政府", .strengthen, "河流生态系统修复"⟩
theorem rule_eb6ce32262eb_35 (e : Evidence) :
    review check_eb6ce32262eb_35 e = .missing ↔ gap check_eb6ce32262eb_35 e :=
  gap_iff check_eb6ce32262eb_35 e
example : tests check_eb6ce32262eb_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
