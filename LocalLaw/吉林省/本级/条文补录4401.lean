import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十三条（节选）　省人民政府主要承担农村扶贫开发工作任务的部门，根据各自职责拟定财政专项扶贫资金年度分配计划，由省人民政府农村扶贫开发行政主管部门会同财政等部门，根据年度专项扶贫资金数额和分配计划制订分配方案，经省政府农村扶贫开发工作领导小组审定后执行。
会同分工核对
-/
def check_60469e0e59da_33 : Rule := ⟨"省人民政府主要承担农村扶贫开发工作任务的部门，根据各自职责拟定财政专项扶贫资金年度分配计划，", "省人民政府农村扶贫开发行政主管部门", .assignment, .joint, "财政等部门", "根据年度专项扶贫资金数额和分配计划制订分配方案，经省政府农村扶贫开发工作领导小组审定后执行"⟩
theorem rule_60469e0e59da_33 (e : Evidence) :
    review check_60469e0e59da_33 e = outcome .assignment (e check_60469e0e59da_33).performed ∧
      outcome .assignment (e check_60469e0e59da_33).performed ≠ .pending ↔
    corresponds check_60469e0e59da_33 e ∧ outcome .assignment (e check_60469e0e59da_33).performed ≠ .pending :=
  review_iff check_60469e0e59da_33 e
example : tests check_60469e0e59da_33 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第九条（节选）　全省和跨市（州）的水中长期供求规划，由省人民政府水行政主管部门会同有关部门制订，经省人民政府发展改革行政主管部门审查批准后执行。
会同分工核对
-/
def check_417957edae3a_9 : Rule := ⟨"全省和跨市（州）的水中长期供求规划，", "省人民政府水行政主管部门", .assignment, .joint, "有关部门", "制订，经省人民政府发展改革行政主管部门审查批准后执行"⟩
theorem rule_417957edae3a_9 (e : Evidence) :
    review check_417957edae3a_9 e = outcome .assignment (e check_417957edae3a_9).performed ∧
      outcome .assignment (e check_417957edae3a_9).performed ≠ .pending ↔
    corresponds check_417957edae3a_9 e ∧ outcome .assignment (e check_417957edae3a_9).performed ≠ .pending :=
  review_iff check_417957edae3a_9 e
example : tests check_417957edae3a_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第八条（节选）　市、县级文物保护单位的保护范围及建设控制地带由市、县级人民政府文物行政部门会同规划行政部门提出划定方案，报同级人民政府审定公布，并报上一级人民政府文物行政部门备案。
会同分工核对
-/
def check_79b0a8d5c013_8 : Rule := ⟨"市、县级文物保护单位的保护范围及建设控制地带", "市、县级人民政府文物行政部门", .assignment, .joint, "规划行政部门", "提出划定方案，报同级人民政府审定公布，并报上一级人民政府文物行政部门备案"⟩
theorem rule_79b0a8d5c013_8 (e : Evidence) :
    review check_79b0a8d5c013_8 e = outcome .assignment (e check_79b0a8d5c013_8).performed ∧
      outcome .assignment (e check_79b0a8d5c013_8).performed ≠ .pending ↔
    corresponds check_79b0a8d5c013_8 e ∧ outcome .assignment (e check_79b0a8d5c013_8).performed ≠ .pending :=
  review_iff check_79b0a8d5c013_8 e
example : tests check_79b0a8d5c013_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第六十四条（节选）　住宅前期物业服务收费实行政府指导价，由县级以上人民政府价格部门会同物业主管部门制定，并定期公布。
会同分工核对
-/
def check_98bb4f2a7df6_64 : Rule := ⟨"住宅前期物业服务收费实行政府指导价，", "县级以上人民政府价格部门", .assignment, .joint, "物业主管部门", "制定，并定期公布"⟩
theorem rule_98bb4f2a7df6_64 (e : Evidence) :
    review check_98bb4f2a7df6_64 e = outcome .assignment (e check_98bb4f2a7df6_64).performed ∧
      outcome .assignment (e check_98bb4f2a7df6_64).performed ≠ .pending ↔
    corresponds check_98bb4f2a7df6_64 e ∧ outcome .assignment (e check_98bb4f2a7df6_64).performed ≠ .pending :=
  review_iff check_98bb4f2a7df6_64 e
example : tests check_98bb4f2a7df6_64 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第九条（节选）　建立补充耕地验收制度，由县级以上人民政府自然资源主管部门会同农业农村主管部门负责对补充耕地的数量和质量进行验收，并对验收结果承担责任。
会同分工核对
-/
def check_aed8d7f8c4bc_9 : Rule := ⟨"建立补充耕地验收制度，", "县级以上人民政府自然资源主管部门", .assignment, .joint, "农业农村主管部门", "负责对补充耕地的数量和质量进行验收，并对验收结果承担责任"⟩
theorem rule_aed8d7f8c4bc_9 (e : Evidence) :
    review check_aed8d7f8c4bc_9 e = outcome .assignment (e check_aed8d7f8c4bc_9).performed ∧
      outcome .assignment (e check_aed8d7f8c4bc_9).performed ≠ .pending ↔
    corresponds check_aed8d7f8c4bc_9 e ∧ outcome .assignment (e check_aed8d7f8c4bc_9).performed ≠ .pending :=
  review_iff check_aed8d7f8c4bc_9 e
example : tests check_aed8d7f8c4bc_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第三条（节选）　建设控制地带经省人民政府批准，由省人民政府文物行政主管部门会同城乡规划行政主管部门划定并公布。
会同分工核对
-/
def check_37f9f0266aea_3 : Rule := ⟨"建设控制地带经省人民政府批准，", "省人民政府文物行政主管部门", .assignment, .joint, "城乡规划行政主管部门", "划定并公布"⟩
theorem rule_37f9f0266aea_3 (e : Evidence) :
    review check_37f9f0266aea_3 e = outcome .assignment (e check_37f9f0266aea_3).performed ∧
      outcome .assignment (e check_37f9f0266aea_3).performed ≠ .pending ↔
    corresponds check_37f9f0266aea_3 e ∧ outcome .assignment (e check_37f9f0266aea_3).performed ≠ .pending :=
  review_iff check_37f9f0266aea_3 e
example : tests check_37f9f0266aea_3 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
