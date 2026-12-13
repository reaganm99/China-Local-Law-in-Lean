import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十四条（节选）　城市管理部门和相关部门应当将权力事项、执法依据、执法程序、处罚标准、工作流程等信息向社会公开，
公示公开要求
-/
def check_ee8032f9c823_34 : Rule := ⟨"城市管理部门和相关部门", none, "将权力事项、执法依据、执法程序、处罚标准、工作流程等信息", some "向社会", .publish, "公开", ""⟩
theorem rule_ee8032f9c823_34 (e : Evidence) :
    review check_ee8032f9c823_34 e = .missing ↔ gap check_ee8032f9c823_34 e :=
  gap_iff check_ee8032f9c823_34 e
example : tests check_ee8032f9c823_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
