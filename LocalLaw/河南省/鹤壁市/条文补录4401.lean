import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十条（节选）　市、县（区）市容环境卫生行政主管部门应当会同城乡规划、住房和城乡建设、市场监管等部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施。
会同办理义务核对
-/
def check_c9df224107f8_10 : Rule := ⟨"", "市、县（区）市容环境卫生行政主管部门", .duty, .joint, "城乡规划、住房和城乡建设、市场监管等部门", "根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施"⟩
theorem rule_c9df224107f8_10 (e : Evidence) :
    review check_c9df224107f8_10 e = outcome .duty (e check_c9df224107f8_10).performed ∧
      outcome .duty (e check_c9df224107f8_10).performed ≠ .pending ↔
    corresponds check_c9df224107f8_10 e ∧ outcome .duty (e check_c9df224107f8_10).performed ≠ .pending :=
  review_iff check_c9df224107f8_10 e
example : tests check_c9df224107f8_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
