import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十四条（节选）　省标准化主管部门、省政务数据主管部门应当会同有关部门，推进本省公共数据标准体系建设，推动公共数据国家标准、行业标准、地方标准和团体标准、企业标准的制定和实施。
会同办理义务核对
-/
def check_c60da1b0126d_14 : Rule := ⟨"", "省标准化主管部门、省政务数据主管部门", .duty, .joint, "有关部门", "推进本省公共数据标准体系建设，推动公共数据国家标准、行业标准、地方标准和团体标准、企业标准的制定和实施"⟩
theorem rule_c60da1b0126d_14 (e : Evidence) :
    review check_c60da1b0126d_14 e = outcome .duty (e check_c60da1b0126d_14).performed ∧
      outcome .duty (e check_c60da1b0126d_14).performed ≠ .pending ↔
    corresponds check_c60da1b0126d_14 e ∧ outcome .duty (e check_c60da1b0126d_14).performed ≠ .pending :=
  review_iff check_c60da1b0126d_14 e
example : tests check_c60da1b0126d_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十五条（节选）　历史文化街区保护规划，由所在地城乡规划主管部门会同同级文物主管部门组织编制，报城市、县人民政府审批。
会同分工核对
-/
def check_2f5df1a2147b_15 : Rule := ⟨"历史文化街区保护规划，", "所在地城乡规划主管部门", .assignment, .joint, "同级文物主管部门", "组织编制，报城市、县人民政府审批"⟩
theorem rule_2f5df1a2147b_15 (e : Evidence) :
    review check_2f5df1a2147b_15 e = outcome .assignment (e check_2f5df1a2147b_15).performed ∧
      outcome .assignment (e check_2f5df1a2147b_15).performed ≠ .pending ↔
    corresponds check_2f5df1a2147b_15 e ∧ outcome .assignment (e check_2f5df1a2147b_15).performed ≠ .pending :=
  review_iff check_2f5df1a2147b_15 e
example : tests check_2f5df1a2147b_15 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十四条（节选）　全省、跨市（地）的水中长期供求规划，由省水行政主管部门会同有关部门制订，经省发展和改革部门审查批准后执行。
会同分工核对
-/
def check_abb45b412ec9_14 : Rule := ⟨"全省、跨市（地）的水中长期供求规划，", "省水行政主管部门", .assignment, .joint, "有关部门", "制订，经省发展和改革部门审查批准后执行"⟩
theorem rule_abb45b412ec9_14 (e : Evidence) :
    review check_abb45b412ec9_14 e = outcome .assignment (e check_abb45b412ec9_14).performed ∧
      outcome .assignment (e check_abb45b412ec9_14).performed ≠ .pending ↔
    corresponds check_abb45b412ec9_14 e ∧ outcome .assignment (e check_abb45b412ec9_14).performed ≠ .pending :=
  review_iff check_abb45b412ec9_14 e
example : tests check_abb45b412ec9_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第七条（节选）　省人民政府社会信用主管部门应当会同有关部门，按照有关规定制定本省公共信用信息补充目录、失信约束措施清单、失信惩戒措施补充清单、信用修复制度、政务诚信评价标准和公共信用综合评价办法等管理规范，并经省人民政府同意后向社会公布。
会同办理义务核对
-/
def check_2d20dc786b57_7 : Rule := ⟨"", "省人民政府社会信用主管部门", .duty, .joint, "有关部门", "按照有关规定制定本省公共信用信息补充目录、失信约束措施清单、失信惩戒措施补充清单、信用修复制度、政务诚信评价标准和公共信用综合评价办法等管理规范，并经省人民政府同意后向社会公布"⟩
theorem rule_2d20dc786b57_7 (e : Evidence) :
    review check_2d20dc786b57_7 e = outcome .duty (e check_2d20dc786b57_7).performed ∧
      outcome .duty (e check_2d20dc786b57_7).performed ≠ .pending ↔
    corresponds check_2d20dc786b57_7 e ∧ outcome .duty (e check_2d20dc786b57_7).performed ≠ .pending :=
  review_iff check_2d20dc786b57_7 e
example : tests check_2d20dc786b57_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第五十三条（节选）　省、设区的市级人民政府发展和改革、自然资源、农业农村、粮食和物资储备主管部门应当会同有关部门，按照规定具体实施对市（地）县（市、区）落实耕地保护和粮食安全责任制情况的考核。
会同办理义务核对
-/
def check_7a7488f3677f_53 : Rule := ⟨"", "省、设区的市级人民政府发展和改革、自然资源、农业农村、粮食和物资储备主管部门", .duty, .joint, "有关部门", "按照规定具体实施对市（地）县（市、区）落实耕地保护和粮食安全责任制情况的考核"⟩
theorem rule_7a7488f3677f_53 (e : Evidence) :
    review check_7a7488f3677f_53 e = outcome .duty (e check_7a7488f3677f_53).performed ∧
      outcome .duty (e check_7a7488f3677f_53).performed ≠ .pending ↔
    corresponds check_7a7488f3677f_53 e ∧ outcome .duty (e check_7a7488f3677f_53).performed ≠ .pending :=
  review_iff check_7a7488f3677f_53 e
example : tests check_7a7488f3677f_53 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十二条（节选）　对尚无国家标准或者行业标准的用能产品和节能技术，省标准化行政主管部门可以会同有关部门，组织有关行业或者专业机构、专业标准化技术机构制定地方节能标准，并报国务院标准化行政主管部门备案。
会同办理许可核对
-/
def check_bfb2189f743e_12 : Rule := ⟨"对尚无国家标准或者行业标准的用能产品和节能技术，", "省标准化行政主管部门", .option, .joint, "有关部门", "组织有关行业或者专业机构、专业标准化技术机构制定地方节能标准，并报国务院标准化行政主管部门备案"⟩
theorem rule_bfb2189f743e_12 (e : Evidence) :
    review check_bfb2189f743e_12 e = outcome .option (e check_bfb2189f743e_12).performed ∧
      outcome .option (e check_bfb2189f743e_12).performed ≠ .pending ↔
    corresponds check_bfb2189f743e_12 e ∧ outcome .option (e check_bfb2189f743e_12).performed ≠ .pending :=
  review_iff check_bfb2189f743e_12 e
example : tests check_bfb2189f743e_12 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十八条（节选）　本省地震灾害紧急救援队伍建设和演练标准与实施办法，由省地震工作管理部门会同有关部门依照国家有关规定制定，经省政府批准后实施。
会同分工核对
-/
def check_8120980145dc_38 : Rule := ⟨"本省地震灾害紧急救援队伍建设和演练标准与实施办法，", "省地震工作管理部门", .assignment, .joint, "有关部门", "依照国家有关规定制定，经省政府批准后实施"⟩
theorem rule_8120980145dc_38 (e : Evidence) :
    review check_8120980145dc_38 e = outcome .assignment (e check_8120980145dc_38).performed ∧
      outcome .assignment (e check_8120980145dc_38).performed ≠ .pending ↔
    corresponds check_8120980145dc_38 e ∧ outcome .assignment (e check_8120980145dc_38).performed ≠ .pending :=
  review_iff check_8120980145dc_38 e
example : tests check_8120980145dc_38 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
