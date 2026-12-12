import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十九条（节选）　生态环境主管部门应当会同水行政、城乡建设、城市管理等部门，对信江沿岸排污口定期排查。
会同办理义务核对
-/
def check_b61346a612a5_29 : Rule := ⟨"", "生态环境主管部门", .duty, .joint, "水行政、城乡建设、城市管理等部门", "对信江沿岸排污口定期排查"⟩
theorem rule_b61346a612a5_29 (e : Evidence) :
    review check_b61346a612a5_29 e = outcome .duty (e check_b61346a612a5_29).performed ∧
      outcome .duty (e check_b61346a612a5_29).performed ≠ .pending ↔
    corresponds check_b61346a612a5_29 e ∧ outcome .duty (e check_b61346a612a5_29).performed ≠ .pending :=
  review_iff check_b61346a612a5_29 e
example : tests check_b61346a612a5_29 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第五条（节选）　市、区（市）人民政府农业农村、生态环境主管部门应当会同同级自然资源、水利等部门，根据实际需要，组织开展耕地土壤环境质量状况调查，掌握耕地污染状况。
会同办理义务核对
-/
def check_b9c1d544fdb0_5 : Rule := ⟨"", "市、区（市）人民政府农业农村、生态环境主管部门", .duty, .joint, "同级自然资源、水利等部门", "根据实际需要，组织开展耕地土壤环境质量状况调查，掌握耕地污染状况"⟩
theorem rule_b9c1d544fdb0_5 (e : Evidence) :
    review check_b9c1d544fdb0_5 e = outcome .duty (e check_b9c1d544fdb0_5).performed ∧
      outcome .duty (e check_b9c1d544fdb0_5).performed ≠ .pending ↔
    corresponds check_b9c1d544fdb0_5 e ∧ outcome .duty (e check_b9c1d544fdb0_5).performed ≠ .pending :=
  review_iff check_b9c1d544fdb0_5 e
example : tests check_b9c1d544fdb0_5 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
