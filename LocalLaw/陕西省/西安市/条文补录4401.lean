import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十七条（节选）　根据文物保护的实际需要，可以由文物行政部门会同资源规划主管部门在文物保护单位保护范围外，划定文物保护单位的建设控制地带，并按照法定程序报批。
会同办理许可核对
-/
def check_01dfc3440344_17 : Rule := ⟨"根据文物保护的实际需要，", "文物行政部门", .option, .joint, "资源规划主管部门", "在文物保护单位保护范围外，划定文物保护单位的建设控制地带，并按照法定程序报批"⟩
theorem rule_01dfc3440344_17 (e : Evidence) :
    review check_01dfc3440344_17 e = outcome .option (e check_01dfc3440344_17).performed ∧
      outcome .option (e check_01dfc3440344_17).performed ≠ .pending ↔
    corresponds check_01dfc3440344_17 e ∧ outcome .option (e check_01dfc3440344_17).performed ≠ .pending :=
  review_iff check_01dfc3440344_17 e
example : tests check_01dfc3440344_17 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第九条（节选）　城市轨道交通线网规划由市规划行政管理部门会同城市轨道交通管理机构组织编制。
会同分工核对
-/
def check_8b2372de0ece_9 : Rule := ⟨"城市轨道交通线网规划", "市规划行政管理部门", .assignment, .joint, "城市轨道交通管理机构", "组织编制"⟩
theorem rule_8b2372de0ece_9 (e : Evidence) :
    review check_8b2372de0ece_9 e = outcome .assignment (e check_8b2372de0ece_9).performed ∧
      outcome .assignment (e check_8b2372de0ece_9).performed ≠ .pending ↔
    corresponds check_8b2372de0ece_9 e ∧ outcome .assignment (e check_8b2372de0ece_9).performed ≠ .pending :=
  review_iff check_8b2372de0ece_9 e
example : tests check_8b2372de0ece_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十三条（节选）　涉税信息目录由财政部门会同同级税务机关制定，并根据经济和社会发展情况进行调整。
会同分工核对
-/
def check_a364d2d0eba5_13 : Rule := ⟨"涉税信息目录", "财政部门", .assignment, .joint, "同级税务机关", "制定，并根据经济和社会发展情况进行调整"⟩
theorem rule_a364d2d0eba5_13 (e : Evidence) :
    review check_a364d2d0eba5_13 e = outcome .assignment (e check_a364d2d0eba5_13).performed ∧
      outcome .assignment (e check_a364d2d0eba5_13).performed ≠ .pending ↔
    corresponds check_a364d2d0eba5_13 e ∧ outcome .assignment (e check_a364d2d0eba5_13).performed ≠ .pending :=
  review_iff check_a364d2d0eba5_13 e
example : tests check_a364d2d0eba5_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第十八条（节选）　市发展和改革部门应当会同市水行政主管部门，合理确定分档水量和加价标准。
会同办理义务核对
-/
def check_4cd559c5f47e_18 : Rule := ⟨"", "市发展和改革部门", .duty, .joint, "市水行政主管部门", "合理确定分档水量和加价标准"⟩
theorem rule_4cd559c5f47e_18 (e : Evidence) :
    review check_4cd559c5f47e_18 e = outcome .duty (e check_4cd559c5f47e_18).performed ∧
      outcome .duty (e check_4cd559c5f47e_18).performed ≠ .pending ↔
    corresponds check_4cd559c5f47e_18 e ∧ outcome .duty (e check_4cd559c5f47e_18).performed ≠ .pending :=
  review_iff check_4cd559c5f47e_18 e
example : tests check_4cd559c5f47e_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
