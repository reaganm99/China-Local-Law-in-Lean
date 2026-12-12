import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第十二条（节选）　养犬人应当向城市管理行政执法部门申请办理养犬登记。
登记备案要求
-/
def check_811d9e33df94_12 : Rule := ⟨"养犬人", none, "向城市管理行政执法部门申请办理养犬", none, .register, "登记", ""⟩
theorem rule_811d9e33df94_12 (e : Evidence) :
    review check_811d9e33df94_12 e = .missing ↔ gap check_811d9e33df94_12 e :=
  gap_iff check_811d9e33df94_12 e
example : tests check_811d9e33df94_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第十五条（节选）　期满后继续饲养的，养犬人应当在有效期届满前十五日内到城市管理行政执法部门办理养犬延续登记。
登记备案要求
-/
def check_811d9e33df94_15 : Rule := ⟨"期满后继续饲养的，养犬人", none, "在有效期届满前十五日内到城市管理行政执法部门办理养犬延续", none, .register, "登记", ""⟩
theorem rule_811d9e33df94_15 (e : Evidence) :
    review check_811d9e33df94_15 e = .missing ↔ gap check_811d9e33df94_15 e :=
  gap_iff check_811d9e33df94_15 e
example : tests check_811d9e33df94_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
