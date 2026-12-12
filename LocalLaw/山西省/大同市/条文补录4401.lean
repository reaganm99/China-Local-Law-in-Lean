import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第六条（节选）　城市供热规划和近期建设计划由市供热主管部门和市规划和自然资源主管部门会同有关部门共同编制，经市人民政府批准后组织实施。
会同分工核对
-/
def check_972a537b5bc5_6 : Rule := ⟨"城市供热规划和近期建设计划", "市供热主管部门和市规划和自然资源主管部门", .assignment, .joint, "有关部门", "共同编制，经市人民政府批准后组织实施"⟩
theorem rule_972a537b5bc5_6 (e : Evidence) :
    review check_972a537b5bc5_6 e = outcome .assignment (e check_972a537b5bc5_6).performed ∧
      outcome .assignment (e check_972a537b5bc5_6).performed ≠ .pending ↔
    corresponds check_972a537b5bc5_6 e ∧ outcome .assignment (e check_972a537b5bc5_6).performed ≠ .pending :=
  review_iff check_972a537b5bc5_6 e
example : tests check_972a537b5bc5_6 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十六条（节选）　市、县（区）人民政府水行政主管部门应当会同规划和自然资源、生态环境、住房和城乡建设、卫生健康等有关部门，开展地下水动态观测和水质监测工作，建立健全水文水资源、水环境监测预警体系。
会同办理义务核对
-/
def check_479b0ee48358_16 : Rule := ⟨"", "市、县（区）人民政府水行政主管部门", .duty, .joint, "规划和自然资源、生态环境、住房和城乡建设、卫生健康等有关部门", "开展地下水动态观测和水质监测工作，建立健全水文水资源、水环境监测预警体系"⟩
theorem rule_479b0ee48358_16 (e : Evidence) :
    review check_479b0ee48358_16 e = outcome .duty (e check_479b0ee48358_16).performed ∧
      outcome .duty (e check_479b0ee48358_16).performed ≠ .pending ↔
    corresponds check_479b0ee48358_16 e ∧ outcome .duty (e check_479b0ee48358_16).performed ≠ .pending :=
  review_iff check_479b0ee48358_16 e
example : tests check_479b0ee48358_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
