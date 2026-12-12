import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十条（节选）　永久基本农田以乡镇为单位划区定界，由市、县、自治县自然资源主管部门会同同级农业农村主管部门组织实施。
会同分工核对
-/
def check_64607af8c7d6_10 : Rule := ⟨"永久基本农田以乡镇为单位划区定界，", "市、县、自治县自然资源主管部门", .assignment, .joint, "同级农业农村主管部门", "组织实施"⟩
theorem rule_64607af8c7d6_10 (e : Evidence) :
    review check_64607af8c7d6_10 e = outcome .assignment (e check_64607af8c7d6_10).performed ∧
      outcome .assignment (e check_64607af8c7d6_10).performed ≠ .pending ↔
    corresponds check_64607af8c7d6_10 e ∧ outcome .assignment (e check_64607af8c7d6_10).performed ≠ .pending :=
  review_iff check_64607af8c7d6_10 e
example : tests check_64607af8c7d6_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十四条（节选）　永久基本农田环境保护设施建成后，由环境保护主管部门会同自然资源、农业农村主管部门依法验收。
会同分工核对
-/
def check_64607af8c7d6_24 : Rule := ⟨"永久基本农田环境保护设施建成后，", "环境保护主管部门", .assignment, .joint, "自然资源、农业农村主管部门", "依法验收"⟩
theorem rule_64607af8c7d6_24 (e : Evidence) :
    review check_64607af8c7d6_24 e = outcome .assignment (e check_64607af8c7d6_24).performed ∧
      outcome .assignment (e check_64607af8c7d6_24).performed ≠ .pending ↔
    corresponds check_64607af8c7d6_24 e ∧ outcome .assignment (e check_64607af8c7d6_24).performed ≠ .pending :=
  review_iff check_64607af8c7d6_24 e
example : tests check_64607af8c7d6_24 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第六条（节选）　省联席会议办公室应当会同有关部门，编制全省综合行政执法事项指导目录，提请省人民政府批准后公布实施。
会同办理义务核对
-/
def check_bd65ed9b2f8e_6 : Rule := ⟨"", "省联席会议办公室", .duty, .joint, "有关部门", "编制全省综合行政执法事项指导目录，提请省人民政府批准后公布实施"⟩
theorem rule_bd65ed9b2f8e_6 (e : Evidence) :
    review check_bd65ed9b2f8e_6 e = outcome .duty (e check_bd65ed9b2f8e_6).performed ∧
      outcome .duty (e check_bd65ed9b2f8e_6).performed ≠ .pending ↔
    corresponds check_bd65ed9b2f8e_6 e ∧ outcome .duty (e check_bd65ed9b2f8e_6).performed ≠ .pending :=
  review_iff check_bd65ed9b2f8e_6 e
example : tests check_bd65ed9b2f8e_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
