import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十六条（节选）　住房公积金管理中心的管理费用标准，由省建设行政主管部门会同省财政部门按照略高于国家规定的事业单位费用标准制定。
会同分工核对
-/
def check_df76a975640b_36 : Rule := ⟨"住房公积金管理中心的管理费用标准，", "省建设行政主管部门", .assignment, .joint, "省财政部门", "按照略高于国家规定的事业单位费用标准制定"⟩
theorem rule_df76a975640b_36 (e : Evidence) :
    review check_df76a975640b_36 e = outcome .assignment (e check_df76a975640b_36).performed ∧
      outcome .assignment (e check_df76a975640b_36).performed ≠ .pending ↔
    corresponds check_df76a975640b_36 e ∧ outcome .assignment (e check_df76a975640b_36).performed ≠ .pending :=
  review_iff check_df76a975640b_36 e
example : tests check_df76a975640b_36 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十八条（节选）　全省的和跨省辖市的水中长期供求规划，由省人民政府水行政主管部门会同有关部门制定，经省人民政府发展改革主管部门审查批准后执行。
会同分工核对
-/
def check_3241d34b8d9a_28 : Rule := ⟨"全省的和跨省辖市的水中长期供求规划，", "省人民政府水行政主管部门", .assignment, .joint, "有关部门", "制定，经省人民政府发展改革主管部门审查批准后执行"⟩
theorem rule_3241d34b8d9a_28 (e : Evidence) :
    review check_3241d34b8d9a_28 e = outcome .assignment (e check_3241d34b8d9a_28).performed ∧
      outcome .assignment (e check_3241d34b8d9a_28).performed ≠ .pending ↔
    corresponds check_3241d34b8d9a_28 e ∧ outcome .assignment (e check_3241d34b8d9a_28).performed ≠ .pending :=
  review_iff check_3241d34b8d9a_28 e
example : tests check_3241d34b8d9a_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十六条（节选）　省人民政府发展改革、自然资源、农业农村、粮食和储备等主管部门应当会同有关部门，按照规定具体实施对设区的市落实耕地保护和粮食安全责任制情况的考核。
会同办理义务核对
-/
def check_0ff8642d12ef_56 : Rule := ⟨"", "省人民政府发展改革、自然资源、农业农村、粮食和储备等主管部门", .duty, .joint, "有关部门", "按照规定具体实施对设区的市落实耕地保护和粮食安全责任制情况的考核"⟩
theorem rule_0ff8642d12ef_56 (e : Evidence) :
    review check_0ff8642d12ef_56 e = outcome .duty (e check_0ff8642d12ef_56).performed ∧
      outcome .duty (e check_0ff8642d12ef_56).performed ≠ .pending ↔
    corresponds check_0ff8642d12ef_56 e ∧ outcome .duty (e check_0ff8642d12ef_56).performed ≠ .pending :=
  review_iff check_0ff8642d12ef_56 e
example : tests check_0ff8642d12ef_56 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第三十六条（节选）　对自身没有能力开展职工培训以及未开展高技能人才培训的企业，县级以上人民政府可依法对其职工教育经费实行统筹，由人力资源社会保障部门会同有关部门统一组织培训服务。
会同分工核对
-/
def check_04015588d653_36 : Rule := ⟨"对自身没有能力开展职工培训以及未开展高技能人才培训的企业，县级以上人民政府可依法对其职工教育经费实行统筹，", "人力资源社会保障部门", .assignment, .joint, "有关部门", "统一组织培训服务"⟩
theorem rule_04015588d653_36 (e : Evidence) :
    review check_04015588d653_36 e = outcome .assignment (e check_04015588d653_36).performed ∧
      outcome .assignment (e check_04015588d653_36).performed ≠ .pending ↔
    corresponds check_04015588d653_36 e ∧ outcome .assignment (e check_04015588d653_36).performed ≠ .pending :=
  review_iff check_04015588d653_36 e
example : tests check_04015588d653_36 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十二条（节选）　对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，县级以上人民政府文化主管部门可以会同有关部门制定专项保护规划，申请设立文化生态保护区，经本级人民政府批准后实行区域性整体保护。
会同办理许可核对
-/
def check_29e69fa4323d_42 : Rule := ⟨"对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，", "县级以上人民政府文化主管部门", .option, .joint, "有关部门", "制定专项保护规划，申请设立文化生态保护区，经本级人民政府批准后实行区域性整体保护"⟩
theorem rule_29e69fa4323d_42 (e : Evidence) :
    review check_29e69fa4323d_42 e = outcome .option (e check_29e69fa4323d_42).performed ∧
      outcome .option (e check_29e69fa4323d_42).performed ≠ .pending ↔
    corresponds check_29e69fa4323d_42 e ∧ outcome .option (e check_29e69fa4323d_42).performed ≠ .pending :=
  review_iff check_29e69fa4323d_42 e
example : tests check_29e69fa4323d_42 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
