import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第十一条（节选）　饮用水水源保护名录拟定、调整由市、旗县级人民政府水行政主管部门会同生态环境、自然资源等相关部门提出，经本级人民政府确定后向社会公布。
会同分工核对
-/
def check_93acefba464f_11 : Rule := ⟨"饮用水水源保护名录拟定、调整", "市、旗县级人民政府水行政主管部门", .assignment, .joint, "生态环境、自然资源等相关部门", "提出，经本级人民政府确定后向社会公布"⟩
theorem rule_93acefba464f_11 (e : Evidence) :
    review check_93acefba464f_11 e = outcome .assignment (e check_93acefba464f_11).performed ∧
      outcome .assignment (e check_93acefba464f_11).performed ≠ .pending ↔
    corresponds check_93acefba464f_11 e ∧ outcome .assignment (e check_93acefba464f_11).performed ≠ .pending :=
  review_iff check_93acefba464f_11 e
example : tests check_93acefba464f_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
