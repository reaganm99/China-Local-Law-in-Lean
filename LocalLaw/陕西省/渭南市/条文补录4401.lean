import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十三条（节选）　市、县（市、区）住房和城乡建设部门应当会同人力资源和社会保障部门将传统建筑工匠纳入乡村建设工匠培育范围，为传承和发展传统村落特色建筑文化和传统建筑技术提供可持续的人才支撑。
会同办理义务核对
-/
def check_6bd8705c5241_33 : Rule := ⟨"", "市、县（市、区）住房和城乡建设部门", .duty, .joint, "人力资源和社会保障部门", "将传统建筑工匠纳入乡村建设工匠培育范围，为传承和发展传统村落特色建筑文化和传统建筑技术提供可持续的人才支撑"⟩
theorem rule_6bd8705c5241_33 (e : Evidence) :
    review check_6bd8705c5241_33 e = outcome .duty (e check_6bd8705c5241_33).performed ∧
      outcome .duty (e check_6bd8705c5241_33).performed ≠ .pending ↔
    corresponds check_6bd8705c5241_33 e ∧ outcome .duty (e check_6bd8705c5241_33).performed ≠ .pending :=
  review_iff check_6bd8705c5241_33 e
example : tests check_6bd8705c5241_33 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十九条（节选）　市、县（市、区）体育主管部门应当会同有关部门结合本地传统文化、旅游休闲等资源，培育具有本地特色的群众性体育活动品牌，挖掘、整理、推广民间体育传统项目。
会同办理义务核对
-/
def check_c77e3f17aa62_19 : Rule := ⟨"", "市、县（市、区）体育主管部门", .duty, .joint, "有关部门", "结合本地传统文化、旅游休闲等资源，培育具有本地特色的群众性体育活动品牌，挖掘、整理、推广民间体育传统项目"⟩
theorem rule_c77e3f17aa62_19 (e : Evidence) :
    review check_c77e3f17aa62_19 e = outcome .duty (e check_c77e3f17aa62_19).performed ∧
      outcome .duty (e check_c77e3f17aa62_19).performed ≠ .pending ↔
    corresponds check_c77e3f17aa62_19 e ∧ outcome .duty (e check_c77e3f17aa62_19).performed ≠ .pending :=
  review_iff check_c77e3f17aa62_19 e
example : tests check_c77e3f17aa62_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
