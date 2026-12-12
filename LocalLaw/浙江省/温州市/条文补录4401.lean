import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十条（节选）　具体规定由市民政部门会同市财政等部门制定并公布。
会同分工核对
-/
def check_bbae76bc49ab_30 : Rule := ⟨"具体规定", "市民政部门", .assignment, .joint, "市财政等部门", "制定并公布"⟩
theorem rule_bbae76bc49ab_30 (e : Evidence) :
    review check_bbae76bc49ab_30 e = outcome .assignment (e check_bbae76bc49ab_30).performed ∧
      outcome .assignment (e check_bbae76bc49ab_30).performed ≠ .pending ↔
    corresponds check_bbae76bc49ab_30 e ∧ outcome .assignment (e check_bbae76bc49ab_30).performed ≠ .pending :=
  review_iff check_bbae76bc49ab_30 e
example : tests check_bbae76bc49ab_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第九条（节选）　泰顺县人民政府根据泰顺廊桥保护需要，由泰顺县自然资源和规划主管部门会同泰顺县文物主管部门商定泰顺廊桥保护范围、建设控制地带、环境协调区内的空间管控内容和保护措施，并将其纳入国土空间规划。
会同分工核对
-/
def check_b8aa228f2dde_9 : Rule := ⟨"泰顺县人民政府根据泰顺廊桥保护需要，", "泰顺县自然资源和规划主管部门", .assignment, .joint, "泰顺县文物主管部门", "商定泰顺廊桥保护范围、建设控制地带、环境协调区内的空间管控内容和保护措施，并将其纳入国土空间规划"⟩
theorem rule_b8aa228f2dde_9 (e : Evidence) :
    review check_b8aa228f2dde_9 e = outcome .assignment (e check_b8aa228f2dde_9).performed ∧
      outcome .assignment (e check_b8aa228f2dde_9).performed ≠ .pending ↔
    corresponds check_b8aa228f2dde_9 e ∧ outcome .assignment (e check_b8aa228f2dde_9).performed ≠ .pending :=
  review_iff check_b8aa228f2dde_9 e
example : tests check_b8aa228f2dde_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十九条（节选）　市、县（市、区）农业农村主管部门应当会同同级自然资源和规划、林业等主管部门，推动土地利用方式优化，拓展瓯柑可种植区域。
会同办理义务核对
-/
def check_0c1985eb45d7_29 : Rule := ⟨"", "市、县（市、区）农业农村主管部门", .duty, .joint, "同级自然资源和规划、林业等主管部门", "推动土地利用方式优化，拓展瓯柑可种植区域"⟩
theorem rule_0c1985eb45d7_29 (e : Evidence) :
    review check_0c1985eb45d7_29 e = outcome .duty (e check_0c1985eb45d7_29).performed ∧
      outcome .duty (e check_0c1985eb45d7_29).performed ≠ .pending ↔
    corresponds check_0c1985eb45d7_29 e ∧ outcome .duty (e check_0c1985eb45d7_29).performed ≠ .pending :=
  review_iff check_0c1985eb45d7_29 e
example : tests check_0c1985eb45d7_29 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
