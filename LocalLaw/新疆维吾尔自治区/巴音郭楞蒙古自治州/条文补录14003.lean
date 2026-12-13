import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十八条（节选）　自治州和库尔勒香梨产区县（市）人民政府农业农村、市场监督管理部门应当加强对各类农业投入品的监督管理，
加强工作
-/
def check_4649d597b744_18 : Rule := ⟨"自治州和库尔勒香梨产区县（市）人民政府农业农村、市场监督管理部门", .strengthen, "对各类农业投入品的监督管理"⟩
theorem rule_4649d597b744_18 (e : Evidence) :
    review check_4649d597b744_18 e = .missing ↔ gap check_4649d597b744_18 e :=
  gap_iff check_4649d597b744_18 e
example : tests check_4649d597b744_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
