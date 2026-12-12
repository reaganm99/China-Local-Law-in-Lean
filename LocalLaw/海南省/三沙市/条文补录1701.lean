import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十六条（节选）　市人民政府应当加强对重要海洋生态区域、海洋自然景观和海洋自然历史遗迹等区域的保护，
加强工作
-/
def check_461eca087b79_26 : Rule := ⟨"市人民政府", .strengthen, "对重要海洋生态区域、海洋自然景观和海洋自然历史遗迹等区域的保护"⟩
theorem rule_461eca087b79_26 (e : Evidence) :
    review check_461eca087b79_26 e = .missing ↔ gap check_461eca087b79_26 e :=
  gap_iff check_461eca087b79_26 e
example : tests check_461eca087b79_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
