import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第五条（节选）　市、县级人民政府交通运输主管部门应当会同有关部门，科学设置公交专用道、港湾式停靠站等，提高城市公共汽车的通行效率。
会同办理义务核对
-/
def check_d18274ccfc10_5 : Rule := ⟨"", "市、县级人民政府交通运输主管部门", .duty, .joint, "有关部门", "科学设置公交专用道、港湾式停靠站等，提高城市公共汽车的通行效率"⟩
theorem rule_d18274ccfc10_5 (e : Evidence) :
    review check_d18274ccfc10_5 e = outcome .duty (e check_d18274ccfc10_5).performed ∧
      outcome .duty (e check_d18274ccfc10_5).performed ≠ .pending ↔
    corresponds check_d18274ccfc10_5 e ∧ outcome .duty (e check_d18274ccfc10_5).performed ≠ .pending :=
  review_iff check_d18274ccfc10_5 e
example : tests check_d18274ccfc10_5 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
