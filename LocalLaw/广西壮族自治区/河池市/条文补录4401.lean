import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十一条（节选）　市、县（区）文化、民族宗教部门应当会同教育部门将具有本地特色的少数民族语言、民间文学和传统音乐、舞蹈、戏剧、曲艺、美术、手工技艺、体育和游艺等非物质文化遗产知识融入中小学教学内容，支持学校开展适合在校学生特点的教育活动。
会同办理义务核对
-/
def check_7554250bfca3_21 : Rule := ⟨"", "市、县（区）文化、民族宗教部门", .duty, .joint, "教育部门", "将具有本地特色的少数民族语言、民间文学和传统音乐、舞蹈、戏剧、曲艺、美术、手工技艺、体育和游艺等非物质文化遗产知识融入中小学教学内容，支持学校开展适合在校学生特点的教育活动"⟩
theorem rule_7554250bfca3_21 (e : Evidence) :
    review check_7554250bfca3_21 e = outcome .duty (e check_7554250bfca3_21).performed ∧
      outcome .duty (e check_7554250bfca3_21).performed ≠ .pending ↔
    corresponds check_7554250bfca3_21 e ∧ outcome .duty (e check_7554250bfca3_21).performed ≠ .pending :=
  review_iff check_7554250bfca3_21 e
example : tests check_7554250bfca3_21 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
