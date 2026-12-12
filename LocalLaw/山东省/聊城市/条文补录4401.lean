import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第七条（节选）　教育和体育部门应当会同发展改革、自然资源和规划、住房城乡建设、卫生健康、文化和旅游等有关部门，定期对全民健身实施计划执行情况进行评估，评估结果向本级人民政府报告后向社会公布。
会同办理义务核对
-/
def check_b5d95046d618_7 : Rule := ⟨"", "教育和体育部门", .duty, .joint, "发展改革、自然资源和规划、住房城乡建设、卫生健康、文化和旅游等有关部门", "定期对全民健身实施计划执行情况进行评估，评估结果向本级人民政府报告后向社会公布"⟩
theorem rule_b5d95046d618_7 (e : Evidence) :
    review check_b5d95046d618_7 e = outcome .duty (e check_b5d95046d618_7).performed ∧
      outcome .duty (e check_b5d95046d618_7).performed ≠ .pending ↔
    corresponds check_b5d95046d618_7 e ∧ outcome .duty (e check_b5d95046d618_7).performed ≠ .pending :=
  review_iff check_b5d95046d618_7 e
example : tests check_b5d95046d618_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十三条（节选）　市、县（市、区）文物主管部门应当会同同级自然资源和规划、住房城乡建设、水行政等部门，在埋藏文物丰富的区域依法划定地下（含水下）文物保护区，报本级人民政府核定公布，参照市级、县级文物保护单位进行管理。
会同办理义务核对
-/
def check_306def16cd77_13 : Rule := ⟨"", "市、县（市、区）文物主管部门", .duty, .joint, "同级自然资源和规划、住房城乡建设、水行政等部门", "在埋藏文物丰富的区域依法划定地下（含水下）文物保护区，报本级人民政府核定公布，参照市级、县级文物保护单位进行管理"⟩
theorem rule_306def16cd77_13 (e : Evidence) :
    review check_306def16cd77_13 e = outcome .duty (e check_306def16cd77_13).performed ∧
      outcome .duty (e check_306def16cd77_13).performed ≠ .pending ↔
    corresponds check_306def16cd77_13 e ∧ outcome .duty (e check_306def16cd77_13).performed ≠ .pending :=
  review_iff check_306def16cd77_13 e
example : tests check_306def16cd77_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
