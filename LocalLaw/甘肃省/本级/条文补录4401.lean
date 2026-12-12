import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十条（节选）　新增建设用地的土地有偿使用费地方留成部分，省、市（州）、县（市、区）的分成比例，由省人民政府财政部门会同自然资源部门确定，并报省人民政府批准。
会同分工核对
-/
def check_b31370d62281_30 : Rule := ⟨"新增建设用地的土地有偿使用费地方留成部分，省、市（州）、县（市、区）的分成比例，", "省人民政府财政部门", .assignment, .joint, "自然资源部门", "确定，并报省人民政府批准"⟩
theorem rule_b31370d62281_30 (e : Evidence) :
    review check_b31370d62281_30 e = outcome .assignment (e check_b31370d62281_30).performed ∧
      outcome .assignment (e check_b31370d62281_30).performed ≠ .pending ↔
    corresponds check_b31370d62281_30 e ∧ outcome .assignment (e check_b31370d62281_30).performed ≠ .pending :=
  review_iff check_b31370d62281_30 e
example : tests check_b31370d62281_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十一条（节选）　省、市（州）商务主管部门应当会同有关部门，制定再生资源回收体系建设规划，建立规范的再生资源回收利用体系，促进再生资源回收利用。
会同办理义务核对
-/
def check_4a43c0af6082_51 : Rule := ⟨"", "省、市（州）商务主管部门", .duty, .joint, "有关部门", "制定再生资源回收体系建设规划，建立规范的再生资源回收利用体系，促进再生资源回收利用"⟩
theorem rule_4a43c0af6082_51 (e : Evidence) :
    review check_4a43c0af6082_51 e = outcome .duty (e check_4a43c0af6082_51).performed ∧
      outcome .duty (e check_4a43c0af6082_51).performed ≠ .pending ↔
    corresponds check_4a43c0af6082_51 e ∧ outcome .duty (e check_4a43c0af6082_51).performed ≠ .pending :=
  review_iff check_4a43c0af6082_51 e
example : tests check_4a43c0af6082_51 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十五条（节选）　地方标准实施中需要解释的，由发布该标准的标准化行政主管部门会同有关行政主管部门负责解释。
会同分工核对
-/
def check_b3cc62ac21d0_25 : Rule := ⟨"地方标准实施中需要解释的，", "发布该标准的标准化行政主管部门", .assignment, .joint, "有关行政主管部门", "负责解释"⟩
theorem rule_b3cc62ac21d0_25 (e : Evidence) :
    review check_b3cc62ac21d0_25 e = outcome .assignment (e check_b3cc62ac21d0_25).performed ∧
      outcome .assignment (e check_b3cc62ac21d0_25).performed ≠ .pending ↔
    corresponds check_b3cc62ac21d0_25 e ∧ outcome .assignment (e check_b3cc62ac21d0_25).performed ≠ .pending :=
  review_iff check_b3cc62ac21d0_25 e
example : tests check_b3cc62ac21d0_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十二条（节选）　申请法律援助的经济困难标准，由省人民政府司法行政部门会同财政、民政、人社部门，根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报省人民政府确定后公布实施。
会同分工核对
-/
def check_a6b504e9dcdb_12 : Rule := ⟨"申请法律援助的经济困难标准，", "省人民政府司法行政部门", .assignment, .joint, "财政、民政、人社部门", "根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报省人民政府确定后公布实施"⟩
theorem rule_a6b504e9dcdb_12 (e : Evidence) :
    review check_a6b504e9dcdb_12 e = outcome .assignment (e check_a6b504e9dcdb_12).performed ∧
      outcome .assignment (e check_a6b504e9dcdb_12).performed ≠ .pending ↔
    corresponds check_a6b504e9dcdb_12 e ∧ outcome .assignment (e check_a6b504e9dcdb_12).performed ≠ .pending :=
  review_iff check_a6b504e9dcdb_12 e
example : tests check_a6b504e9dcdb_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五十六条（节选）　对燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，由市（州）、县（市、区）自然资源管理部门会同燃气主管部门依照有关城乡规划的法律、行政法规进行查处。
会同分工核对
-/
def check_35cd305b4b5f_56 : Rule := ⟨"对燃气设施保护范围内建设占压地下燃气管线的建筑物、构筑物或者其他设施的，", "市（州）、县（市、区）自然资源管理部门", .assignment, .joint, "燃气主管部门", "依照有关城乡规划的法律、行政法规进行查处"⟩
theorem rule_35cd305b4b5f_56 (e : Evidence) :
    review check_35cd305b4b5f_56 e = outcome .assignment (e check_35cd305b4b5f_56).performed ∧
      outcome .assignment (e check_35cd305b4b5f_56).performed ≠ .pending ↔
    corresponds check_35cd305b4b5f_56 e ∧ outcome .assignment (e check_35cd305b4b5f_56).performed ≠ .pending :=
  review_iff check_35cd305b4b5f_56 e
example : tests check_35cd305b4b5f_56 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
