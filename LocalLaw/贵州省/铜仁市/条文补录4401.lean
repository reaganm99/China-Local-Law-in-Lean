import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第二十一条（节选）　古城保护机构应当会同相关部门运用铜仁市大数据平台，建立包含保护名录、历史文化、业态项目、旅游活动、消防安全等内容的管理信息系统，提高古城管理工作智能化水平。
会同办理义务核对
-/
def check_4e55d11009e5_21 : Rule := ⟨"", "古城保护机构", .duty, .joint, "相关部门", "运用铜仁市大数据平台，建立包含保护名录、历史文化、业态项目、旅游活动、消防安全等内容的管理信息系统，提高古城管理工作智能化水平"⟩
theorem rule_4e55d11009e5_21 (e : Evidence) :
    review check_4e55d11009e5_21 e = outcome .duty (e check_4e55d11009e5_21).performed ∧
      outcome .duty (e check_4e55d11009e5_21).performed ≠ .pending ↔
    corresponds check_4e55d11009e5_21 e ∧ outcome .duty (e check_4e55d11009e5_21).performed ≠ .pending :=
  review_iff check_4e55d11009e5_21 e
example : tests check_4e55d11009e5_21 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十五条（节选）　有关法规具体问题的询问，由法制委员会会同有关专门委员会进行研究，予以答复；
会同分工核对
-/
def check_dfa8fd5d6c45_55 : Rule := ⟨"有关法规具体问题的询问，", "法制委员会", .assignment, .joint, "有关专门委员会", "进行研究，予以答复"⟩
theorem rule_dfa8fd5d6c45_55 (e : Evidence) :
    review check_dfa8fd5d6c45_55 e = outcome .assignment (e check_dfa8fd5d6c45_55).performed ∧
      outcome .assignment (e check_dfa8fd5d6c45_55).performed ≠ .pending ↔
    corresponds check_dfa8fd5d6c45_55 e ∧ outcome .assignment (e check_dfa8fd5d6c45_55).performed ≠ .pending :=
  review_iff check_dfa8fd5d6c45_55 e
example : tests check_dfa8fd5d6c45_55 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
