import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十三条（节选）　确因特殊情况需要调整和变更的，由常委会法制工作机构会同有关专门委员会研究后提交主任会议决定。
会同分工核对
-/
def check_e4ca6d605263_13 : Rule := ⟨"确因特殊情况需要调整和变更的，", "常委会法制工作机构", .assignment, .joint, "有关专门委员会", "研究后提交主任会议决定"⟩
theorem rule_e4ca6d605263_13 (e : Evidence) :
    review check_e4ca6d605263_13 e = outcome .assignment (e check_e4ca6d605263_13).performed ∧
      outcome .assignment (e check_e4ca6d605263_13).performed ≠ .pending ↔
    corresponds check_e4ca6d605263_13 e ∧ outcome .assignment (e check_e4ca6d605263_13).performed ≠ .pending :=
  review_iff check_e4ca6d605263_13 e
example : tests check_e4ca6d605263_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十七条（节选）　自然资源主管部门应当会同生态环境、水行政等主管部门，优化祖厉河入河口生态空间布局，加强祖厉河入河口生态空间管控。
会同办理义务核对
-/
def check_0dfddc58cb18_17 : Rule := ⟨"", "自然资源主管部门", .duty, .joint, "生态环境、水行政等主管部门", "优化祖厉河入河口生态空间布局，加强祖厉河入河口生态空间管控"⟩
theorem rule_0dfddc58cb18_17 (e : Evidence) :
    review check_0dfddc58cb18_17 e = outcome .duty (e check_0dfddc58cb18_17).performed ∧
      outcome .duty (e check_0dfddc58cb18_17).performed ≠ .pending ↔
    corresponds check_0dfddc58cb18_17 e ∧ outcome .duty (e check_0dfddc58cb18_17).performed ≠ .pending :=
  review_iff check_0dfddc58cb18_17 e
example : tests check_0dfddc58cb18_17 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
