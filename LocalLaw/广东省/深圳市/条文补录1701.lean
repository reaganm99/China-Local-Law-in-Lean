import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十五条（节选）　物业服务单位应当加强有关安全管理法律、法规的宣传工作；
加强工作
-/
def check_622b7411ad0a_45 : Rule := ⟨"物业服务单位", .strengthen, "有关安全管理法律、法规的宣传工作"⟩
theorem rule_622b7411ad0a_45 (e : Evidence) :
    review check_622b7411ad0a_45 e = .missing ↔ gap check_622b7411ad0a_45 e :=
  gap_iff check_622b7411ad0a_45 e
example : tests check_622b7411ad0a_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
