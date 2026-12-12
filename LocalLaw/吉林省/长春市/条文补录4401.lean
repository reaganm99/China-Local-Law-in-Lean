import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十三条（节选）　市、县（市）、双阳区、九台区建设主管部门应当会同有关部门，加强对地震安全性评价工作的监督检查。
会同办理义务核对
-/
def check_2a6b89065aaa_13 : Rule := ⟨"", "市、县（市）、双阳区、九台区建设主管部门", .duty, .joint, "有关部门", "加强对地震安全性评价工作的监督检查"⟩
theorem rule_2a6b89065aaa_13 (e : Evidence) :
    review check_2a6b89065aaa_13 e = outcome .duty (e check_2a6b89065aaa_13).performed ∧
      outcome .duty (e check_2a6b89065aaa_13).performed ≠ .pending ↔
    corresponds check_2a6b89065aaa_13 e ∧ outcome .duty (e check_2a6b89065aaa_13).performed ≠ .pending :=
  review_iff check_2a6b89065aaa_13 e
example : tests check_2a6b89065aaa_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十二条（节选）　特殊城市桥梁的保护范围可以由市政设施主管部门会同规划和自然资源部门根据实际情况划定。
会同办理许可核对
-/
def check_232aed0c9b24_32 : Rule := ⟨"特殊城市桥梁的保护范围", "市政设施主管部门", .option, .joint, "规划和自然资源部门", "根据实际情况划定"⟩
theorem rule_232aed0c9b24_32 (e : Evidence) :
    review check_232aed0c9b24_32 e = outcome .option (e check_232aed0c9b24_32).performed ∧
      outcome .option (e check_232aed0c9b24_32).performed ≠ .pending ↔
    corresponds check_232aed0c9b24_32 e ∧ outcome .option (e check_232aed0c9b24_32).performed ≠ .pending :=
  review_iff check_232aed0c9b24_32 e
example : tests check_232aed0c9b24_32 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十条（节选）　市、县（市）和双阳区、九台区发展和改革主管部门应当会同同级水行政主管部门，根据用水定额、经济技术条件以及上级人民政府下达的用水总量控制指标，制定本辖区年度用水计划，对本辖区的年度用水实行总量控制。
会同办理义务核对
-/
def check_3cc866b87cd9_10 : Rule := ⟨"", "市、县（市）和双阳区、九台区发展和改革主管部门", .duty, .joint, "同级水行政主管部门", "根据用水定额、经济技术条件以及上级人民政府下达的用水总量控制指标，制定本辖区年度用水计划，对本辖区的年度用水实行总量控制"⟩
theorem rule_3cc866b87cd9_10 (e : Evidence) :
    review check_3cc866b87cd9_10 e = outcome .duty (e check_3cc866b87cd9_10).performed ∧
      outcome .duty (e check_3cc866b87cd9_10).performed ≠ .pending ↔
    corresponds check_3cc866b87cd9_10 e ∧ outcome .duty (e check_3cc866b87cd9_10).performed ≠ .pending :=
  review_iff check_3cc866b87cd9_10 e
example : tests check_3cc866b87cd9_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十四条（节选）　市节能行政主管部门应当会同有关部门，定期对单位产品能耗进行检查。
会同办理义务核对
-/
def check_a3affde58831_14 : Rule := ⟨"", "市节能行政主管部门", .duty, .joint, "有关部门", "定期对单位产品能耗进行检查"⟩
theorem rule_a3affde58831_14 (e : Evidence) :
    review check_a3affde58831_14 e = outcome .duty (e check_a3affde58831_14).performed ∧
      outcome .duty (e check_a3affde58831_14).performed ≠ .pending ↔
    corresponds check_a3affde58831_14 e ∧ outcome .duty (e check_a3affde58831_14).performed ≠ .pending :=
  review_iff check_a3affde58831_14 e
example : tests check_a3affde58831_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
