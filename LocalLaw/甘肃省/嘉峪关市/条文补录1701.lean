import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第二十六条（节选）　公安机关交通管理部门、市城市管理执法部门应当加强对车辆的停放管理。
加强工作
-/
def check_67478a49b90c_26 : Rule := ⟨"公安机关交通管理部门、市城市管理执法部门", .strengthen, "对车辆的停放管理"⟩
theorem rule_67478a49b90c_26 (e : Evidence) :
    review check_67478a49b90c_26 e = .missing ↔ gap check_67478a49b90c_26 e :=
  gap_iff check_67478a49b90c_26 e
example : tests check_67478a49b90c_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
