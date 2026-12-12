import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十条（节选）　经市、县级人民政府确定的重点建设工程项目的工程建设档案验收应当由项目主管部门会同同级档案行政主管部门组织实施。
会同办理义务核对
-/
def check_b19f1ba95a1e_20 : Rule := ⟨"经市、县级人民政府确定的重点建设工程项目的工程建设档案验收", "项目主管部门", .duty, .joint, "同级档案行政主管部门", "组织实施"⟩
theorem rule_b19f1ba95a1e_20 (e : Evidence) :
    review check_b19f1ba95a1e_20 e = outcome .duty (e check_b19f1ba95a1e_20).performed ∧
      outcome .duty (e check_b19f1ba95a1e_20).performed ≠ .pending ↔
    corresponds check_b19f1ba95a1e_20 e ∧ outcome .duty (e check_b19f1ba95a1e_20).performed ≠ .pending :=
  review_iff check_b19f1ba95a1e_20 e
example : tests check_b19f1ba95a1e_20 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十八条（节选）　市、县级科学技术行政主管部门应当会同有关部门建设科学技术信息资源平台，建立现代化科学技术信息网络和科学技术信息数据库，提供科学技术信息的社会共享服务。
会同办理义务核对
-/
def check_86bf61c1e355_18 : Rule := ⟨"", "市、县级科学技术行政主管部门", .duty, .joint, "有关部门", "建设科学技术信息资源平台，建立现代化科学技术信息网络和科学技术信息数据库，提供科学技术信息的社会共享服务"⟩
theorem rule_86bf61c1e355_18 (e : Evidence) :
    review check_86bf61c1e355_18 e = outcome .duty (e check_86bf61c1e355_18).performed ∧
      outcome .duty (e check_86bf61c1e355_18).performed ≠ .pending ↔
    corresponds check_86bf61c1e355_18 e ∧ outcome .duty (e check_86bf61c1e355_18).performed ≠ .pending :=
  review_iff check_86bf61c1e355_18 e
example : tests check_86bf61c1e355_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
