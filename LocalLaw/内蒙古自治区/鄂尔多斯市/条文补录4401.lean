import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十六条（节选）　市、旗区人民政府教育主管部门应当会同发展改革、财政等有关部门，提出中小学校、幼儿园年度建设计划，报请本级人民政府列入政府投资年度计划。
会同办理义务核对
-/
def check_b76a7efce8a9_16 : Rule := ⟨"", "市、旗区人民政府教育主管部门", .duty, .joint, "发展改革、财政等有关部门", "提出中小学校、幼儿园年度建设计划，报请本级人民政府列入政府投资年度计划"⟩
theorem rule_b76a7efce8a9_16 (e : Evidence) :
    review check_b76a7efce8a9_16 e = outcome .duty (e check_b76a7efce8a9_16).performed ∧
      outcome .duty (e check_b76a7efce8a9_16).performed ≠ .pending ↔
    corresponds check_b76a7efce8a9_16 e ∧ outcome .duty (e check_b76a7efce8a9_16).performed ≠ .pending :=
  review_iff check_b76a7efce8a9_16 e
example : tests check_b76a7efce8a9_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十一条（节选）　实行告知承诺的具体事项清单，由政务服务管理部门会同有关政务服务部门依法确定，并向社会公布。
会同分工核对
-/
def check_6e673c210492_21 : Rule := ⟨"实行告知承诺的具体事项清单，", "政务服务管理部门", .assignment, .joint, "有关政务服务部门", "依法确定，并向社会公布"⟩
theorem rule_6e673c210492_21 (e : Evidence) :
    review check_6e673c210492_21 e = outcome .assignment (e check_6e673c210492_21).performed ∧
      outcome .assignment (e check_6e673c210492_21).performed ≠ .pending ↔
    corresponds check_6e673c210492_21 e ∧ outcome .assignment (e check_6e673c210492_21).performed ≠ .pending :=
  review_iff check_6e673c210492_21 e
example : tests check_6e673c210492_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第八条（节选）　市、旗区人民政府水行政主管部门应当会同有关部门，对本行政区域内水资源数量、质量、生态环境等进行调查评估，为科学确定集中式饮用水水源提供依据。
会同办理义务核对
-/
def check_97982fe04933_8 : Rule := ⟨"", "市、旗区人民政府水行政主管部门", .duty, .joint, "有关部门", "对本行政区域内水资源数量、质量、生态环境等进行调查评估，为科学确定集中式饮用水水源提供依据"⟩
theorem rule_97982fe04933_8 (e : Evidence) :
    review check_97982fe04933_8 e = outcome .duty (e check_97982fe04933_8).performed ∧
      outcome .duty (e check_97982fe04933_8).performed ≠ .pending ↔
    corresponds check_97982fe04933_8 e ∧ outcome .duty (e check_97982fe04933_8).performed ≠ .pending :=
  review_iff check_97982fe04933_8 e
example : tests check_97982fe04933_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
