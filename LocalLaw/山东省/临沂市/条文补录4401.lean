import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第三十九条（节选）　市、县（区）人民政府市场监督管理部门应当会同商务等部门，建立健全临沂商城知识产权公共服务体系，整合咨询、维权、孵化等功能，依法保护市场主体合法权益。
会同办理义务核对
-/
def check_83876447cc30_39 : Rule := ⟨"", "市、县（区）人民政府市场监督管理部门", .duty, .joint, "商务等部门", "建立健全临沂商城知识产权公共服务体系，整合咨询、维权、孵化等功能，依法保护市场主体合法权益"⟩
theorem rule_83876447cc30_39 (e : Evidence) :
    review check_83876447cc30_39 e = outcome .duty (e check_83876447cc30_39).performed ∧
      outcome .duty (e check_83876447cc30_39).performed ≠ .pending ↔
    corresponds check_83876447cc30_39 e ∧ outcome .duty (e check_83876447cc30_39).performed ≠ .pending :=
  review_iff check_83876447cc30_39 e
example : tests check_83876447cc30_39 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十六条（节选）　市、县人民政府住房城乡建设主管部门应当会同民政、自然资源和规划、行政审批服务等部门，在房地产开发项目建设条件意见书中明确配套社区养老服务设施的建设规模、建设标准、投资来源、产权归属、完成时限、移交方式以及违约责任等内容。
会同办理义务核对
-/
def check_dfa819ccc36d_16 : Rule := ⟨"", "市、县人民政府住房城乡建设主管部门", .duty, .joint, "民政、自然资源和规划、行政审批服务等部门", "在房地产开发项目建设条件意见书中明确配套社区养老服务设施的建设规模、建设标准、投资来源、产权归属、完成时限、移交方式以及违约责任等内容"⟩
theorem rule_dfa819ccc36d_16 (e : Evidence) :
    review check_dfa819ccc36d_16 e = outcome .duty (e check_dfa819ccc36d_16).performed ∧
      outcome .duty (e check_dfa819ccc36d_16).performed ≠ .pending ↔
    corresponds check_dfa819ccc36d_16 e ∧ outcome .duty (e check_dfa819ccc36d_16).performed ≠ .pending :=
  review_iff check_dfa819ccc36d_16 e
example : tests check_dfa819ccc36d_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第八条（节选）　市、县（区）人民政府水行政主管部门应当会同生态环境、住房城乡建设、自然资源和规划、卫生健康等部门，对当地水资源条件、用水需求和污染风险等进行科学论证，提出饮用水水源地名录方案，报本级人民政府核准后向社会公布。
会同办理义务核对
-/
def check_24b216551924_8 : Rule := ⟨"", "市、县（区）人民政府水行政主管部门", .duty, .joint, "生态环境、住房城乡建设、自然资源和规划、卫生健康等部门", "对当地水资源条件、用水需求和污染风险等进行科学论证，提出饮用水水源地名录方案，报本级人民政府核准后向社会公布"⟩
theorem rule_24b216551924_8 (e : Evidence) :
    review check_24b216551924_8 e = outcome .duty (e check_24b216551924_8).performed ∧
      outcome .duty (e check_24b216551924_8).performed ≠ .pending ↔
    corresponds check_24b216551924_8 e ∧ outcome .duty (e check_24b216551924_8).performed ≠ .pending :=
  review_iff check_24b216551924_8 e
example : tests check_24b216551924_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
