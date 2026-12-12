import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第六条（节选）　市、县（市）城市管理行政主管部门应当会同有关部门，根据城市总体规划，组织编制城市市容和环境卫生方面的相关专项规划，按照有关程序报同级人民政府批准后实施。
会同办理义务核对
-/
def check_d944cdefc289_6 : Rule := ⟨"", "市、县（市）城市管理行政主管部门", .duty, .joint, "有关部门", "根据城市总体规划，组织编制城市市容和环境卫生方面的相关专项规划，按照有关程序报同级人民政府批准后实施"⟩
theorem rule_d944cdefc289_6 (e : Evidence) :
    review check_d944cdefc289_6 e = outcome .duty (e check_d944cdefc289_6).performed ∧
      outcome .duty (e check_d944cdefc289_6).performed ≠ .pending ↔
    corresponds check_d944cdefc289_6 e ∧ outcome .duty (e check_d944cdefc289_6).performed ≠ .pending :=
  review_iff check_d944cdefc289_6 e
example : tests check_d944cdefc289_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
