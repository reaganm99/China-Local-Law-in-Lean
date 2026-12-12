import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十一条（节选）　景区内未列入文物保护单位而又具有一定历史、科学、艺术价值或者纪念意义的建（构）筑物、遗迹（址）、苗木、景观等，由星湖风景名胜区管理机构会同有关行政主管部门进行调查鉴定、登记造册，并制定相应的保护措施。
会同分工核对
-/
def check_ee056cda4e03_21 : Rule := ⟨"景区内未列入文物保护单位而又具有一定历史、科学、艺术价值或者纪念意义的建（构）筑物、遗迹（址）、苗木、景观等，", "星湖风景名胜区管理机构", .assignment, .joint, "有关行政主管部门", "进行调查鉴定、登记造册，并制定相应的保护措施"⟩
theorem rule_ee056cda4e03_21 (e : Evidence) :
    review check_ee056cda4e03_21 e = outcome .assignment (e check_ee056cda4e03_21).performed ∧
      outcome .assignment (e check_ee056cda4e03_21).performed ≠ .pending ↔
    corresponds check_ee056cda4e03_21 e ∧ outcome .assignment (e check_ee056cda4e03_21).performed ≠ .pending :=
  review_iff check_ee056cda4e03_21 e
example : tests check_ee056cda4e03_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
