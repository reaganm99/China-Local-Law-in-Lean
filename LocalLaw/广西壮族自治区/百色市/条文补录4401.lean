import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十二条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同教育、卫生健康、人力资源社会保障等部门，组织非物质文化遗产代表性项目的代表性传承人参加相关的研修研习培训、技能大赛等活动；
会同办理义务核对
-/
def check_7c6bd195432b_12 : Rule := ⟨"", "市、县（市、区）人民政府文化和旅游主管部门", .duty, .joint, "教育、卫生健康、人力资源社会保障等部门", "组织非物质文化遗产代表性项目的代表性传承人参加相关的研修研习培训、技能大赛等活动"⟩
theorem rule_7c6bd195432b_12 (e : Evidence) :
    review check_7c6bd195432b_12 e = outcome .duty (e check_7c6bd195432b_12).performed ∧
      outcome .duty (e check_7c6bd195432b_12).performed ≠ .pending ↔
    corresponds check_7c6bd195432b_12 e ∧ outcome .duty (e check_7c6bd195432b_12).performed ≠ .pending :=
  review_iff check_7c6bd195432b_12 e
example : tests check_7c6bd195432b_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十六条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同市场监管、新闻出版等部门支持、指导非物质文化遗产代表性项目的保护单位、代表性传承人等，将涉及知识产权的传统技艺、传统美术、生产工具、艺术表现形式等申请专利、注册商标和著作权登记。
会同办理义务核对
-/
def check_7c6bd195432b_26 : Rule := ⟨"", "市、县（市、区）人民政府文化和旅游主管部门", .duty, .joint, "市场监管、新闻出版等部门", "支持、指导非物质文化遗产代表性项目的保护单位、代表性传承人等，将涉及知识产权的传统技艺、传统美术、生产工具、艺术表现形式等申请专利、注册商标和著作权登记"⟩
theorem rule_7c6bd195432b_26 (e : Evidence) :
    review check_7c6bd195432b_26 e = outcome .duty (e check_7c6bd195432b_26).performed ∧
      outcome .duty (e check_7c6bd195432b_26).performed ≠ .pending ↔
    corresponds check_7c6bd195432b_26 e ∧ outcome .duty (e check_7c6bd195432b_26).performed ≠ .pending :=
  review_iff check_7c6bd195432b_26 e
example : tests check_7c6bd195432b_26 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
