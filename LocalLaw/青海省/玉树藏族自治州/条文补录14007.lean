import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十五条（节选）　城镇管理主管部门应当将职责范围、管理规范、执法依据、执法程序、处罚标准、运行流程以及城镇管理动态信息及时向社会公开，
公示公开要求
-/
def check_925c3ed63582_55 : Rule := ⟨"城镇管理主管部门", none, "将职责范围、管理规范、执法依据、执法程序、处罚标准、运行流程以及城镇管理动态信息及时", some "向社会", .publish, "公开", ""⟩
theorem rule_925c3ed63582_55 (e : Evidence) :
    review check_925c3ed63582_55 e = .missing ↔ gap check_925c3ed63582_55 e :=
  gap_iff check_925c3ed63582_55 e
example : tests check_925c3ed63582_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
